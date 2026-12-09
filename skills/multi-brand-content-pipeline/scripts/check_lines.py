#!/usr/bin/env python3
"""RTL line-start check: no line may begin with a Latin word, digit, URL, hashtag
or mention, because that flips the paragraph direction on most platforms.
A trailing block of hashtag-only lines (the appended hashtags.txt line) is allowed
unless --strict is given.
Usage: check_lines.py [--strict] file1.txt [file2.txt ...]"""
import re, sys
args = sys.argv[1:]
strict = "--strict" in args
paths = [a for a in args if a != "--strict"]
bad = re.compile(r"^[A-Za-z0-9#@]")
tag_line = re.compile(r"^(#\S+)(\s+#\S+)*$")
fails = 0
for path in paths:
    lines = [l.strip() for l in open(path, encoding="utf-8")]
    footer = set()
    if not strict:
        i = len(lines) - 1
        while i >= 0 and not lines[i]:
            i -= 1
        while i >= 0 and lines[i] and tag_line.match(lines[i]):
            footer.add(i)
            i -= 1
    for n, s in enumerate(lines):
        if s and n not in footer and bad.match(s):
            fails += 1
            print(f"{path}:{n + 1}: {s[:60]}")
print(f"{fails} failure(s)")
sys.exit(1 if fails else 0)
