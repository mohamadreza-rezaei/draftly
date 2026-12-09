# Personal LinkedIn image system

One image per personal post, designed so the image alone stops the scroll in the first second.

## Hard rules
- Portrait **4:5, 1200×1500** by default (1080×1350 also fine), PNG or JPEG under 5 MB. Landscape only when the content truly needs it; 4:5 takes the most feed space.
- Real screenshots, or code-rendered HTML/CSS cards with a proper font for the language. If AI art is used as a background, it never carries text and never fakes a real product's UI.
- Every number and claim on the image comes from `facts.txt`, the owner, or an official source. Don't draw a design judgment as if it were a measured bar.
- No employer, company or client mentions on personal images. Warm tone; the header is never harsher than the post.
- RTL: every line in the post's language starts with a word in that language. Tool names may sit on their own LTR line.

## Header (three parts)

| Part | Job | Copy | Type on a 1200px canvas |
|---|---|---|---|
| Chip | Series tag that matches the line-1 domain label, in the post's language | 2–4 words | 26–32px, low contrast, may sit in the top band |
| Title | Name of the trick or topic | ≤5 words, not a sentence, not the hook | ≥96px, extra-bold, high contrast |
| Subline (optional) | Warm one-line echo of the hook | ≤12 words | ≥52px |

The header doesn't replace the picture: if the spark is only in the subline and the body is a generic list, the image has no picture.

## Image brief (write `image-brief.md` before any pixels)
1. **Spark:** the one surprising thing the eye should catch in about one second, from the post's core.
2. **Focal element:** the single object that carries the spark (a big number, a circled area of a real screenshot, a highlighted step, two contrasted panels).
3. **Pattern:** exactly one from the menu below; don't repeat the previous post's pattern if another fits.
4. **Components:** every visual element, including the header. Cut anything that doesn't help the spark or the takeaway.
5. **Relationships:** how components connect, in words (contrast, grouping, sequence with a highlighted failure, a callout). "Stacked" is not a relationship.
6. **Hierarchy:** read 1st (spark), 2nd (title), 3rd (saveable takeaway).
7. **Saveable takeaway:** one strip, a few named steps, a small grid or a single rule, readable at 400px wide.
8. **Header copy:** chip, title, subline.
9. **Facts used, with sources.**
10. **Accent:** one accent plus neutrals; a second colour only when the spark is a contrast.
11. **Word budget:** count must-read words; cut copy instead of shrinking type.

## Pattern menu
1. Broken vs fixed (split: wrong vs right, before vs after).
2. Annotated real screenshot (1–3 numbered callouts).
3. Timeline / sequence with one step visually louder (the failure, the trick).
4. Big-number card (one verified number, huge, with one line of meaning).
5. Decision map (≤6 nodes, one highlighted path, the rest greyed).
6. Cheat-sheet grid (4–9 cells, large type, no paragraph cells).
7. Mini UI mock showing the trick happening (generic, no real logos).
8. Comparison matrix with one highlighted insight.

"Dark stacked cards with a chip and four equal rows" is not a pattern.

## Legibility
- Minimum type at 1200px: title 96px, spark labels and subline 52px, takeaway labels 40px, chip/caption 28px. Nothing smaller.
- Contrast ≥4.5:1 for every must-read pair; don't rely on colour alone.
- Margins ≥72px. Keep the spark, title and takeaway inside the middle square (y≈150–1350) in case a preview crops to 1:1.

## Thumb test (mandatory)
Export a 400px-wide preview (`image-1-400.png`, 400×500) and look at it at actual size for one second.
- [ ] A colleague can say the spark in one sentence without reading the post (just the title = fail).
- [ ] One element is clearly dominant; no equal-weight stack.
- [ ] Title, subline and takeaway labels read at 400px.
- [ ] One pattern is visible, not a collage.
- [ ] Facts sourced; no fake product UI; no employer/client mention.
- [ ] Line-start rule passes; header tone matches the hook.
- [ ] 4:5, under 5 MB.

Record the one-second result in `image-brief.md`. If it doesn't match the planned spark, redo the image (not a smaller font). Only the full-size image is published; the 400px preview is for QC.

## Owner-supplied images
When the owner sends their own images (a year-in-review card, a phone screenshot), use them as-is in the order they ask (main image first), copy them into the post folder, and don't add claims the image doesn't show.
