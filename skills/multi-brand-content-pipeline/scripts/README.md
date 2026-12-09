# Helper scripts

| Script | What it does |
|---|---|
| `render.py config.json outdir` | Renders 2–10 square 1080×1080 JPEG carousel slides (layouts `hero`, `card`, `cta`; themes `violet`, `emerald`, `sunset`). Needs Python 3, Pillow and Chrome/Chromium (`CHROME=chromium` to override). |
| `check_lines.py [--strict] *.txt` | RTL line-start check: no line may begin with a Latin word, digit, URL, hashtag or mention. A trailing hashtag-only line (the appended `hashtags.txt`) is allowed unless `--strict`. |
| `check_post.py --template T post.txt [--hashtags hashtags.txt] [--hook-log state/hook-log.md]` | Personal LinkedIn check: domain label on line 1, template line range (`experience` 8–15, `tool_intro` 6–12, `news` 5–10, `how_to` 7–15), no links in the body, 3–5 hashtags, and prints the last 3 hook shapes to avoid. |

Portrait LinkedIn images (1200×1500) are code-rendered HTML/CSS cards or real screenshots; see `../references/image-system.md`. Screenshot an HTML card with headless Chrome at `--window-size=1200,1500`, then save a 400×500 preview for the thumb test.

Fonts: put `.woff2` files named `Vazirmatn-{Regular,Bold,ExtraBold,Black}.woff2` in `scripts/fonts/` (or set `font_dir` in the config). Vazirmatn is free under the SIL OFL: https://github.com/rastikerdar/vazirmatn. Swap in any font you like by renaming.
