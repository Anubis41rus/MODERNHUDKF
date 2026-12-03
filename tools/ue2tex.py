# -*- coding: utf-8 -*-
# Чтение и патч текстур в пакетах UE2 (KF1): .utx и кэш .uxx.
# Патч только "на месте": тот же формат, те же размеры мипов -> размер файла и GUID не меняются.
import os
from pathlib import Path
import shutil
import struct
import subprocess
import tempfile

from PIL import Image

TEXCONV = (os.environ.get('MODERNHUD_TEXCONV') or shutil.which('texconv')
           or Path(__file__).resolve().parents[2] / 'Sunrise/work/texconv.exe')
FMT_BC = {3: 'BC1_UNORM', 7: 'BC2_UNORM', 8: 'BC3_UNORM'}
FMT_PIL = {3: 1, 7: 2, 8: 3}
FMT_NAME = {3: 'DXT1', 5: 'RGBA8', 7: 'DXT3', 8: 'DXT5'}


def compact(b, i):
    x = b[i]; i += 1
    sign = x & 0x80
    val = x & 0x3F
    if x & 0x40:
        shift = 6
        while True:
            x = b[i]; i += 1
            val |= (x & 0x7F) << shift
            shift += 7
            if not (x & 0x80):
                break
    return (-val if sign else val), i


class Package:
    def __init__(self, path):
        self.path = path
        self.data = bytearray(open(path, 'rb').read())
        d = self.data
        magic = struct.unpack_from('<I', d, 0)[0]
        if magic not in (0x9E2A83C1, 0x9E2A83C2):
            raise ValueError('не UE2 пакет: %s' % path)
        (self.ver, self.lic, self.flags, nc, no, ec, eo, ic, io) = struct.unpack_from('<HHIiiiiii', d, 4)
        self.guid = bytes(d[36:52])
        self.names = []
        i = no
        for _ in range(nc):
            ln, i = compact(d, i)
            self.names.append(d[i:i + ln - 1].decode('latin-1')); i += ln + 4
        self.imports = []
        i = io
        for _ in range(ic):
            p, i = compact(d, i); c, i = compact(d, i)
            outer = struct.unpack_from('<i', d, i)[0]; i += 4
            n, i = compact(d, i)
            self.imports.append((self.names[c], outer, self.names[n]))
        self.exports = []
        i = eo
        for _ in range(ec):
            ci, i = compact(d, i); si, i = compact(d, i)
            outer = struct.unpack_from('<i', d, i)[0]; i += 4
            n, i = compact(d, i)
            i += 4
            size, i = compact(d, i)
            off = 0
            if size > 0:
                off, i = compact(d, i)
            self.exports.append({'ci': ci, 'outer': outer, 'name': self.names[n], 'size': size, 'off': off})

    def cls(self, e):
        ci = e['ci']
        if ci < 0:
            return self.imports[-ci - 1][2]
        if ci > 0:
            return self.exports[ci - 1]['name']
        return None

    def group(self, e):
        o = e['outer']
        return self.exports[o - 1]['name'] if o > 0 else None

    def textures(self):
        return [e for e in self.exports if self.cls(e) == 'Texture']

    def find(self, group, name):
        for e in self.textures():
            if e['name'].lower() == name.lower() and (group is None or (self.group(e) or '').lower() == group.lower()):
                return e
        raise KeyError('%s.%s' % (group, name))

    def tex_info(self, e):
        """Свойства + список мипов (абс. смещение данных, длина, w, h)."""
        d = self.data
        i = e['off']; end = e['off'] + e['size']
        props = {}
        while True:
            idx, i = compact(d, i)
            nm = self.names[idx]
            if nm.lower() == 'none':
                break
            info = d[i]; i += 1
            typ = info & 15; code = (info >> 4) & 7; arr = info & 0x80
            if typ == 10:
                _, i = compact(d, i)
            if code <= 4:
                size = (1, 2, 4, 12, 16)[code]
            elif code == 5:
                size = d[i]; i += 1
            elif code == 6:
                size = struct.unpack_from('<H', d, i)[0]; i += 2
            else:
                size = struct.unpack_from('<I', d, i)[0]; i += 4
            if typ == 3:
                props[nm] = bool(arr); continue
            if arr:
                b0 = d[i]; i += 1 if b0 < 128 else (2 if b0 < 192 else 4)
            v = bytes(d[i:i + size]); i += size
            props[nm] = v[0] if size == 1 else (struct.unpack('<i', v)[0] if size == 4 else v)
        n, i = compact(d, i)
        mips = []
        for _ in range(n):
            i += 4
            sz, i = compact(d, i)
            mips.append([i, sz, 0, 0]); i += sz
            w, h = struct.unpack_from('<ii', d, i); i += 10
            mips[-1][2:] = [w, h]
        assert i <= end
        props.setdefault('Format', 0)
        return props, mips

    def image(self, e, level=0):
        props, mips = self.tex_info(e)
        off, sz, w, h = mips[level]
        raw = bytes(self.data[off:off + sz])
        f = props['Format']
        if f in FMT_PIL:
            return Image.frombytes('RGBA', (w, h), raw, 'bcn', FMT_PIL[f])
        if f == 5:
            return Image.frombytes('RGBA', (w, h), raw, 'raw', 'BGRA')
        raise ValueError('формат %s не поддержан' % f)

    def replace(self, e, img):
        """Заменить картинку: кодируем в исходный формат со всеми мипами, пишем на место."""
        props, mips = self.tex_info(e)
        f = props['Format']
        w, h = mips[0][2], mips[0][3]
        img = img.convert('RGBA')
        if img.size != (w, h):
            raise ValueError('%s: размер %s, а нужен %dx%d' % (e['name'], img.size, w, h))
        blobs = encode(img, f, len(mips))
        for (off, sz, _, _), b in zip(mips, blobs):
            if len(b) != sz:
                raise ValueError('%s: мип %d байт, нужно %d' % (e['name'], len(b), sz))
            self.data[off:off + sz] = b

    def save(self, path):
        with open(path, 'wb') as fh:
            fh.write(self.data)


def mip_chain(img, n):
    out = [img]
    for _ in range(n - 1):
        w, h = out[-1].size
        out.append(out[-1].resize((max(1, w // 2), max(1, h // 2)), Image.LANCZOS))
    return out


def encode(img, fmt, nmips):
    if fmt == 5:
        return [m.tobytes('raw', 'BGRA') for m in mip_chain(img, nmips)]
    if fmt not in FMT_BC:
        raise ValueError('формат %s не поддержан' % fmt)
    with tempfile.TemporaryDirectory() as td:
        src = os.path.join(td, 'in.png')
        img.save(src)
        subprocess.run([TEXCONV, '-nologo', '-y', '-f', FMT_BC[fmt], '-m', str(nmips),
                        '-sepalpha', '-o', td, src], check=True, capture_output=True)
        dds = open(os.path.join(td, 'in.dds'), 'rb').read()
    i = 128
    if dds[84:88] == b'DX10':
        i += 20
    bs = 8 if fmt == 3 else 16
    w, h = img.size
    out = []
    for _ in range(nmips):
        n = max(1, (w + 3) // 4) * max(1, (h + 3) // 4) * bs
        out.append(dds[i:i + n]); i += n
        w, h = max(1, w // 2), max(1, h // 2)
    return out
