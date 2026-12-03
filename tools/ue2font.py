# -*- coding: utf-8 -*-
# Шрифты UE2 (KF1, пакет 128/29): чтение таблицы символов и правка на месте.
# Блок UFont: None (нет свойств), Characters[] (StartU, StartV, USize, VSize: int32; TextureIndex: byte = 17 байт),
# Textures[] (compact-ссылки на страницы), Kerning int32, CharRemap (compact n, пары WORD код -> WORD индекс), IsRemapped int32.
import struct

from ue2tex import compact


class Font:
    def __init__(self, pkg, export):
        self.pkg, self.e = pkg, export
        d, i = pkg.data, export['off']
        n, i = compact(d, i)
        assert pkg.names[n] == 'None', 'у шрифта есть свойства: ' + pkg.names[n]
        n, i = compact(d, i)
        self.chars_off = i
        self.chars = []
        for _ in range(n):
            u, v, w, h = struct.unpack_from('<iiii', d, i)
            self.chars.append([u, v, w, h, d[i + 16]])
            i += 17
        n, i = compact(d, i)
        self.pages = []
        for _ in range(n):
            r, i = compact(d, i)
            self.pages.append(pkg.exports[r - 1])
        self.kerning = struct.unpack_from('<i', d, i)[0]; i += 4
        n, i = compact(d, i)
        self.remap = {}
        for _ in range(n):
            a, b = struct.unpack_from('<HH', d, i)
            self.remap[a] = b
            i += 4
        self.is_remapped = struct.unpack_from('<i', d, i)[0]; i += 4
        assert i == export['off'] + export['size'], 'размер блока шрифта не сошёлся'

    def codes(self):
        """{индекс символа: код Unicode}"""
        return {b: a for a, b in self.remap.items()} if self.is_remapped else {k: k for k in range(len(self.chars))}

    def write_chars(self):
        """Записать таблицу символов на место (число символов то же)."""
        i = self.chars_off
        for u, v, w, h, t in self.chars:
            struct.pack_into('<iiii', self.pkg.data, i, u, v, w, h)
            self.pkg.data[i + 16] = t
            i += 17
