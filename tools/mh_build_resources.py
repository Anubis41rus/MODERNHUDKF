"""Build the editable ModernHUD resource replacements against local game packages."""

import argparse
from collections import defaultdict
import json
from pathlib import Path
import re
from struct import pack, unpack_from
import tempfile

from PIL import Image

import ue2tex
from ue2font import Font


ROOT = Path(__file__).resolve().parents[1]
FOURCC = {3: b'DXT1', 7: b'DXT3', 8: b'DXT5'}
DXGI = {3: {71, 72}, 7: {74, 75}, 8: {77, 78}}
SECTION = re.compile(r'^\s*\[([^\]]+)\]\s*$')
BOMS = ((b'\xff\xfe', 'utf-16-le'), (b'\xfe\xff', 'utf-16-be'), (b'\xef\xbb\xbf', 'utf-8'))


def make_dds(fmt, mips, data):
    _, size, width, height = mips[0]
    count = len(mips)
    flags = 0x81007 | (0x20000 if count > 1 else 0)
    caps = 0x1000 | (0x400008 if count > 1 else 0)
    header = pack('<31I', 124, flags, height, width, size, 0, count, *([0] * 11),
                  32, 4, int.from_bytes(FOURCC[fmt], 'little'), 0, 0, 0, 0, 0,
                  caps, 0, 0, 0, 0)
    return b'DDS ' + header + b''.join(data[off:off+length] for off, length, _, _ in mips)


def dds_payload(path, fmt, mips):
    raw = path.read_bytes()
    if len(raw) < 128 or raw[:8] != b'DDS |\x00\x00\x00':
        raise ValueError(f'Invalid DDS header in {path.name}.')
    height, width = unpack_from('<2I', raw, 12)
    count, = unpack_from('<I', raw, 28)
    if (width, height) != tuple(mips[0][2:]) or max(count, 1) != len(mips):
        raise ValueError(f'DDS dimensions or mip count differs for {path.name}.')
    fourcc = raw[84:88]
    if fourcc == b'DX10' and len(raw) >= 148:
        dxgi, dimension, _, array_size, _ = unpack_from('<5I', raw, 128)
        valid = dxgi in DXGI[fmt] and dimension == 3 and array_size == 1
        data = raw[148:]
    else:
        valid = fourcc == FOURCC[fmt]
        data = raw[128:]
    if not valid or len(data) != sum(mip[1] for mip in mips):
        raise ValueError(f'DDS compression or payload size differs for {path.name}.')
    return data


def object_key(package, entry):
    return package.cls(entry), package.group(entry), entry['name']


def rebuild_package(source, rule, root):
    package = ue2tex.Package(source)
    exports = defaultdict(list)
    for entry in package.exports:
        exports[object_key(package, entry)].append(entry)

    def find(record):
        matches = exports[tuple(record['object'])]
        if len(matches) != 1 or matches[0]['size'] != record['size']:
            raise ValueError(f"Object layout differs in {source.name}: {record['object']}")
        return matches[0]

    for record in rule.get('textures', []):
        entry = find(record)
        props, mips = package.tex_info(entry)
        if props['Format'] != record['format'] or [m[1:] for m in mips] != record['mips']:
            raise ValueError(f"Texture layout differs in {source.name}: {record['object']}")
        dds = root / record['asset']
        png = dds.with_suffix('.png')
        if png.is_file():
            with Image.open(png) as image:
                package.replace(entry, image)
            continue
        payload = dds_payload(dds, props['Format'], mips)
        cursor = 0
        for offset, size, _, _ in mips:
            package.data[offset:offset+size] = payload[cursor:cursor+size]
            cursor += size
    for record in rule.get('fonts', []):
        font = Font(package, find(record))
        if len(record['glyphs']) != len(font.chars):
            raise ValueError(f"Glyph count differs in {source.name}: {record['object']}")
        font.chars = record['glyphs']
        font.write_chars()
    for record in rule.get('edits', []):
        entry = find(record)
        for change in record['changes']:
            before, after = bytes.fromhex(change['before']), bytes.fromhex(change['after'])
            index = change['offset']
            if not (0 <= index <= index + len(before) <= entry['size']) or len(before) != len(after):
                raise ValueError(f"Invalid edit range: {record['object']}")
            start = entry['off'] + index
            if package.data[start:start+len(before)] != before:
                raise ValueError(f"Original bytes differ in {source.name}: {record['object']} + {index}")
            package.data[start:start+len(before)] = after
    return package.data


def unpack_text(raw):
    bom, enc = next(((bom, enc) for bom, enc in BOMS if raw.startswith(bom)), (b'', 'latin1'))
    return bom, enc, raw[len(bom):].decode(enc)


def rebuild_localization(source, rule):
    bom, encoding, content = unpack_text(source.read_bytes())
    edits = {(e['section'], e['key']): (e['before'], e['after']) for e in rule['strings']}
    result = []
    section = None
    for line in content.splitlines(keepends=True):
        body = line.rstrip('\r\n')
        match = SECTION.fullmatch(body)
        if match:
            section = match[1]
        key, sep, before = body.partition('=')
        edit = edits.pop((section, key), None) if sep else None
        if edit:
            if before != edit[0]:
                raise ValueError(f'Original string differs in {source.name}: [{section}] {key}')
            line = key + '=' + edit[1] + line[len(body):]
        result.append(line)
    if edits:
        raise ValueError(f'Missing original strings in {source.name}: {list(edits)}')
    return bom + ''.join(result).encode(encoding)


def build(game, out, cache=None, sunrise_packages=None):
    out = out.resolve()
    sources = {'game': game.resolve()}
    if cache:
        sources['cache'] = cache.resolve()
    if sunrise_packages:
        sources['sunrise'] = sunrise_packages.resolve()
    if out.exists() or any(out.is_relative_to(path) for path in sources.values()):
        raise ValueError('Specify a new output directory outside the input folders.')
    root = ROOT / 'resources'
    catalog = json.loads((root / 'index.json').read_text(encoding='utf-8'))
    out.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='mh-assets-', dir=out.parent) as temp:
        stage = Path(temp) / 'client'
        stage.mkdir()
        for rule in catalog:
            base = sources.get(rule['source'])
            if base is None:
                continue
            source = base / rule['file']
            if 'strings' in rule:
                built = rebuild_localization(source, rule)
            else:
                built = rebuild_package(source, rule, root)
            path = stage / rule['output']
            path.parent.mkdir(parents=True, exist_ok=True)
            with path.open('xb') as file:
                file.write(built)
            print(rule['output'])
        stage.rename(out)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--game', required=True, type=Path, help='Local game folder with the original packages')
    parser.add_argument('--out', required=True, type=Path, help='New directory for the built resources')
    parser.add_argument('--sunrise-cache', type=Path, help='Matching original local Sunrise cache')
    parser.add_argument('--sunrise-packages', type=Path, help='Folder with the original named Sunrise packages')
    parser.add_argument('--texconv', type=Path, help='Path to texconv.exe for edited PNG overrides')
    args = parser.parse_args()
    if args.texconv:
        ue2tex.TEXCONV = args.texconv.resolve()
    build(args.game, args.out, args.sunrise_cache, args.sunrise_packages)


if __name__ == '__main__':
    main()
