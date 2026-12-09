#!/usr/bin/env python3
"""Personal LinkedIn post check.
Usage: check_post.py --template experience|tool_intro|news|how_to POST.txt
                     [--hashtags hashtags.txt] [--hook-log state/hook-log.md]
Checks:
  - line 1 is a short domain label (1-4 words, no emoji/hashtag/link/period)
  - non-empty lines after the label (excluding a trailing hashtag line) are in the template's range
  - no URLs in the body (links go in first-comment.txt)
  - hashtags.txt holds 3-5 tags
  - prints the shapes of the last 3 published hooks (forbidden for this post)
Exit 1 on any failure."""
import argparse, re, sys
RANGES = {"experience": (8, 15), "tool_intro": (6, 12), "news": (5, 10), "how_to": (7, 15)}
p = argparse.ArgumentParser()
p.add_argument("post")
p.add_argument("--template", required=True, choices=RANGES)
p.add_argument("--hashtags")
p.add_argument("--hook-log")
a = p.parse_args()
fails = []
lines = [l.rstrip("\n") for l in open(a.post, encoding="utf-8")]
while lines and not lines[-1].strip():
    lines.pop()
tag_line = re.compile(r"^(#\S+)(\s+#\S+)*$")
if lines and tag_line.match(lines[-1].strip()):
    lines.pop()
nonempty = [l.strip() for l in lines if l.strip()]
if not nonempty:
    sys.exit("empty post")
label = nonempty[0]
if not (1 <= len(label.split()) <= 4) or re.search(r"[#@:.]|https?://", label) or re.search(r"[\U0001F300-\U0001FAFF\u2600-\u27BF]", label):
    fails.append(f"line 1 is not a short domain label: {label!r}")
body = nonempty[1:]
lo, hi = RANGES[a.template]
if not lo <= len(body) <= hi:
    fails.append(f"{a.template} needs {lo}-{hi} lines after the label, found {len(body)}")
for l in body:
    if re.search(r"https?://|www\.", l):
        fails.append(f"link in body (move it to first-comment.txt): {l[:60]}")
if a.hashtags:
    tags = re.findall(r"#\S+", open(a.hashtags, encoding="utf-8").read())
    if not 3 <= len(tags) <= 5:
        fails.append(f"hashtags.txt needs 3-5 tags, found {len(tags)}")
if a.hook_log:
    entries = [l for l in open(a.hook_log, encoding="utf-8") if l.lstrip().startswith("- ") and "|" in l]
    shapes = [e.split("|")[4].strip() for e in entries if len(e.split("|")) >= 6]
    print("last 3 hook shapes (avoid):", ", ".join(shapes[-3:]) or "none logged")
for f in fails:
    print("FAIL:", f)
print(f"{len(fails)} failure(s)")
sys.exit(1 if fails else 0)
