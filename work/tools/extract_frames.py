#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Извлечение всех байтовых кадров (new int[]{...}) из декомпилированных исходников."""
import os, re, csv, sys

ROOT = r'E:\i-bus\work\src2\com\e39\ak\e39ibus\app'
OUT  = r'E:\i-bus\work\docs'

sig_re = re.compile(r'^\s{2,}(?:(?:public|private|protected|static|final|abstract|synchronized|native)\s+)*[\w<>\[\],\.\s]+\s+(\w+)\s*\([^;]*\)\s*(?:throws [\w,\s\.]+)?\{\s*$')
arr_re = re.compile(r'new int\[\]\s*\{([^}]*)\}')
str_re = re.compile(r'"((?:[^"\\]|\\.)*)"')

def split_methods(lines):
    """Yield (method_name, start_line, end_line, depth)."""
    depth = 0
    stack = []   # (name, depth_at_open, start_line)
    methods = []
    for i, line in enumerate(lines):
        m = sig_re.match(line)
        if m and depth >= 1:
            stack.append((m.group(1), depth, i+1))
        for ch in line:
            if ch == '{':
                depth += 1
            elif ch == '}':
                depth -= 1
                if stack and depth == stack[-1][1]:
                    name, d0, ln = stack.pop()
                    methods.append((name, ln, i+1, d0))
    return methods

def owner(methods, line):
    best = None
    for name, s, e, d in methods:
        if s <= line <= e:
            if best is None or (d, -s) > (best[3], -best[1]):
                best = (name, s, e, d)
    return best

rows = []
for dirpath, _, files in os.walk(ROOT):
    for fn in files:
        if not fn.endswith('.java'):
            continue
        path = os.path.join(dirpath, fn)
        rel = os.path.relpath(path, ROOT)
        lines = open(path, encoding='utf-8').read().splitlines()
        methods = split_methods(lines)
        for i, line in enumerate(lines):
            for m in arr_re.finditer(line):
                raw = m.group(1)
                items = [x.strip() for x in raw.split(',') if x.strip()]
                vals = []
                ok = True
                for it in items:
                    it = it.rstrip('L')
                    try:
                        vals.append(int(it, 0))
                    except ValueError:
                        if it == '0':
                            vals.append(0)
                        else:
                            ok = False
                            vals.append(None)
                # метод-владелец
                om = owner(methods, i+1)
                mname = om[0] if om else '?'
                # контекст вызова
                before = line[:m.start()]
                kind = 'SEND' if 'UsbService.w(' in before else ('RET' if 'return' in before else 'INIT')
                if 'UsbService.w(' in line:
                    kind = 'SEND'
                hexs = ''
                if ok:
                    hexs = ' '.join('%02X' % (v & 0xFF) for v in vals)
                decs = ','.join('' if v is None else str(v) for v in vals)
                # строки в пределах метода (для смысла)
                strs = []
                if om:
                    for ln in range(om[1]-1, min(om[2], om[1]+120)):
                        for sm in str_re.finditer(lines[ln]):
                            s = sm.group(1)
                            if 2 < len(s) < 40 and s not in strs:
                                strs.append(s)
                rows.append(dict(file=rel, line=i+1, method=mname, kind=kind,
                                 n=len(vals), hexs=hexs, decs=decs,
                                 strs=' | '.join(strs[:8])))

os.makedirs(OUT, exist_ok=True)
with open(os.path.join(OUT, 'frames.csv'), 'w', encoding='utf-8', newline='') as f:
    w = csv.DictWriter(f, fieldnames=['file','line','method','kind','n','hexs','decs','strs'])
    w.writeheader()
    for r in rows:
        w.writerow(r)

# печать сводки по файлам
from collections import Counter
c = Counter(r['file'] for r in rows)
print('total frames:', len(rows))
for k, v in c.most_common():
    print('%4d  %s' % (v, k))
