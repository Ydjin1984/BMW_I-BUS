# -*- coding: utf-8 -*-
"""Dekodirovshchik strok StringFog-podobnoy obfuskacii d.a.a (a.a(long))."""
import re, sys, os, json

BASE = r"E:\i-bus\work\src2"

src = open(os.path.join(BASE, r"d\a\a\a.java"), encoding="utf-8").read()
m = re.search(r"f7249a\s*=\s*\{(.*?)\};", src, re.S)
body = m.group(1)
lits = re.findall(r'"(?:[^"\\]|\\.)*"', body)

def unj(s):
    out = []
    i = 0
    mp = {'n': '\n', 't': '\t', 'r': '\r', '"': '"', "'": "'", '\\': '\\', 'b': '\b', 'f': '\f'}
    while i < len(s):
        c = s[i]
        if c == '\\':
            n = s[i + 1]
            if n == 'u':
                out.append(chr(int(s[i + 2:i + 6], 16)))
                i += 6
                continue
            if n in mp:
                out.append(mp[n])
                i += 2
                continue
            out.append(n)
            i += 2
            continue
        out.append(c)
        i += 1
    return ''.join(out)

ARR = [unj(l[1:-1]) for l in lits]

M64 = (1 << 64) - 1
M32 = (1 << 32) - 1

def s16(v):
    v &= 0xFFFF
    return v - 0x10000 if v & 0x8000 else v

def s32(v):
    v &= M32
    return v - (1 << 32) if v & 0x80000000 else v

def rot_left(s, i):
    # Java: private static short b(short s, int i2)
    #   return (short)((s >>> (32 - i2)) | (s << i2));
    s32v = s & M32            # sign-extended to int, then unsigned view
    r = ((s32v >> (32 - i)) | (s32v << i)) & M32
    return s16(r)

def c_a(j):
    # public static long a(long j)
    j &= M64
    s = s16(j)
    s2 = s16(j >> 16)
    sB = s16(rot_left(s16(s + s2), 9) + s)
    s3 = s16(s2 ^ s)
    part1 = (rot_left(s3, 10) & M64) | ((sB & M64) << 16)
    part1 &= M64
    part2 = s16(rot_left(s, 13) ^ s3 ^ (s3 << 5))
    return (((part1 << 16) & M64) | (part2 & M64)) & M64

def c_c(j):
    # public static long c(long j)
    j &= M64
    j2 = ((j ^ (j >> 33)) * 7109453100751455733) & M64
    v = ((j2 ^ (j2 >> 28)) * (-3808689974395783757)) & M64
    return v >> 32   # >>> 32 -> znachenie 0..2^32-1

def b_a(idx, j):
    ch = ord(ARR[idx // 8191][idx % 8191]) & 0xFFFF
    return ((ch << 32) & M64) ^ (c_a(j) & M64)

def decode(j):
    jA = c_a(c_c(j & M32) & M64)
    j2 = (jA >> 32) & 65535
    jA2 = c_a(jA)
    i2 = (((j >> 32) ^ j2) ^ ((jA2 >> 16) & 0xFFFF0000)) & M32
    jA3 = b_a(i2, jA2)
    n = (jA3 >> 32) & 65535
    chars = []
    for k in range(n):
        jA3 = b_a((i2 + k + 1) & M32, jA3)
        chars.append(chr((jA3 >> 32) & 0xFFFF))
    return ''.join(chars)

def jesc(s):
    out = []
    for ch in s:
        o = ord(ch)
        if ch == '"':
            out.append('\\"')
        elif ch == '\\':
            out.append('\\\\')
        elif 32 <= o < 127:
            out.append(ch)
        elif ch == '\n':
            out.append('\\n')
        elif ch == '\t':
            out.append('\\t')
        elif ch == '\r':
            out.append('\\r')
        else:
            out.append('\\u%04x' % o)
    return ''.join(out)

CALL = re.compile(r'a\.a\((\d{6,})L\)')

def main():
    files = sys.argv[1:]
    for f in files:
        inp = os.path.join(BASE, f)
        outd = os.path.join(r"E:\i-bus\work\dec", os.path.dirname(f))
        os.makedirs(outd, exist_ok=True)
        txt = open(inp, encoding="utf-8", errors="replace").read()
        cache = {}
        def rep(mo):
            v = int(mo.group(1))
            if v not in cache:
                try:
                    cache[v] = jesc(decode(v))
                except Exception as e:
                    cache[v] = "?ERR?"
            return '"' + cache[v] + '"'
        new = CALL.sub(rep, txt)
        outp = os.path.join(outd, os.path.basename(f))
        open(outp, "w", encoding="utf-8").write(new)
        print("wrote", outp, len(cache), "strings")

if __name__ == "__main__":
    main()
