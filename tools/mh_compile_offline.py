"""Build the four ModernHUD packages using a temporary Killing Floor compiler tree."""

import argparse
from pathlib import Path
import shutil
import subprocess
import tempfile


ROOT = Path(__file__).resolve().parents[1]
PACKAGES = (
    ('ModernHUD', 'ModernHUD'),
    ('SunriseHUD', 'SunriseHUDStub'),
    ('ModernHUDSR', 'ModernHUDSR'),
    ('SunriseBase', 'SunriseBaseStub'),
    ('ModernHUDSB', 'ModernHUDSB'),
    ('Mswp', 'MswpStub'),
    ('Masters', 'MastersStub'),
    ('ModernHUDM', 'ModernHUDM'),
)


def build(game, source, out):
    game, source, out = (path.resolve() for path in (game, source, out))
    if out.exists() or out.is_relative_to(game):
        raise ValueError('Specify a new output directory outside the KF installation.')
    game_system = game / 'System'
    ini = (game_system / 'Default.ini').read_bytes()
    encoding = 'utf-16' if ini.startswith((b'\xff\xfe', b'\xfe\xff')) else 'latin1'
    lines = ini.decode(encoding).splitlines()
    names = {package.casefold() for package, _ in PACKAGES}
    lines = [line for line in lines if not (
        line.strip().lower().startswith('editpackages=')
        and line.split('=', 1)[1].strip().casefold() in names
    )]
    last = max(i for i, line in enumerate(lines) if line.strip().lower().startswith('editpackages='))
    lines[last + 1:last + 1] = ['EditPackages=' + package for package, _ in PACKAGES]

    # The temporary System is first in the package search order. Read art dependencies
    # from the original directory, omitting any cache or user configuration.
    for i, line in enumerate(lines):
        if line.startswith('Paths=../') and line.casefold() != 'paths=../system/*.u':
            lines[i] = 'Paths=' + game.as_posix() + '/' + line.removeprefix('Paths=../')

    out.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix='mh-compiler-', dir=out.parent) as temp:
        temp = Path(temp)
        system = temp / 'System'
        system.mkdir()
        for file in game_system.iterdir():
            if file.is_file() and (file.name.lower() in {'ucc.exe', 'defuser.ini'}
                                   or file.suffix.lower() in {'.dll', '.int'}
                                   or (file.suffix.lower() == '.u' and file.stem.lower() not in names)):
                shutil.copy2(file, system / file.name)
        for package, folder in PACKAGES:
            src = source / folder
            classes = sorted((src / 'Classes').glob('*.uc'))
            if not classes:
                raise ValueError(f'No UnrealScript sources in {src / "Classes"}')
            stage = temp / package / 'Classes'
            stage.mkdir(parents=True)
            for file in classes:
                (stage / file.name).write_text(file.read_text(encoding='utf-8-sig'),
                                               encoding='utf-16', newline='\r\n')
            if (src / 'Textures').is_dir():
                shutil.copytree(src / 'Textures', stage.parent / 'Textures')
        (system / 'MHBuild.ini').write_bytes(('\r\n'.join(lines) + '\r\n').encode(encoding))
        result = subprocess.run([str(system / 'ucc.exe'), 'make', '-ini=MHBuild.ini', '-silentbuild'],
                                cwd=system, capture_output=True, timeout=600)
        log_file = system / 'ucc.log'
        log = log_file.read_text(encoding='utf-8', errors='replace') if log_file.exists() else ''
        out.mkdir()
        (out / 'ucc_make.log').write_text(log, encoding='utf-8')
        (out / 'ucc_stdout.log').write_bytes(result.stdout + result.stderr)
        built = [system / (package + '.u') for package, _ in PACKAGES]
        if result.returncode or log.count('Success: Compiled ') != len(PACKAGES) or not all(p.is_file() for p in built):
            raise RuntimeError(f'UCC build failed. See {out / "ucc_make.log"} and ucc_stdout.log.')
        for file in built:
            if file.stem.startswith('ModernHUD'):
                shutil.copy2(file, out / file.name)
                print(file.name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--game', required=True, type=Path, help='Killing Floor directory with System/UCC.exe')
    parser.add_argument('--source', default=ROOT, type=Path)
    parser.add_argument('--out', required=True, type=Path, help='New directory for the four packages and UCC logs')
    args = parser.parse_args()
    build(args.game, args.source, args.out)


if __name__ == '__main__':
    main()
