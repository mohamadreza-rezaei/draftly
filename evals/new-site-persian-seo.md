# Rehearsal: new site, Persian SEO plan and one article

Status: prompt and acceptance criteria prepared; no new-site content run performed.

## Preconditions

Use the workspace-bound writer for the intended new site. Never reuse Looply's profile or plan for another domain. Run `./scripts/agent.sh --check` before fetching, planning or drafting. Read the bound workspace and compare its site/profile with the requested URL. If it belongs to another site, stop and request the intended workspace connection through secure host settings. If a new workspace or writer is needed, identify the Supabase project and obtain owner authorization for setup under `docs/supabase.md`. Do not replace Looply's workspace data or use an administrative connection for content.

## Prompt 1: profile and plan

Replace `[نشانی سایت جدید]` with the actual public URL.

```text
در پروژهٔ Draftly، فایل‌های AGENTS.md و TOOLS.md را بخوان و مسیر seo را اجرا کن.

سایت جدید: [نشانی سایت جدید]
زبان محتوا: فارسی.

اول ./scripts/agent.sh --check را اجرا کن و مطمئن شو اتصال نویسنده به ورک‌اسپیس همین سایت مربوط است. داده‌ها، پروفایل و پلن لوپلی نباید با این سایت مخلوط شوند. اگر اتصال مربوط به سایت دیگری است، توقف کن و اتصال ورک‌اسپیس درست را بخواه. اگر ساخت ورک‌اسپیس لازم است، پروژهٔ Supabase و عملیات لازم را مشخص کن و قبل از راه‌اندازی اجازه بگیر.

پروفایل و پلن ذخیره‌شدهٔ همین سایت را بررسی کن. اگر پروفایل وجود ندارد، صفحات عمومی سایت را طبق Module A بررسی و یک نسخهٔ پروفایل ذخیره کن. اگر پلن کامل فعالی ندارد، کلیدواژه‌ها، نیت جست‌وجو، تاپیک‌کلاسترها و کانتنت‌پلن را طبق Module B بساز و ذخیره کن. حجم جست‌وجو را بدون دادهٔ اندازه‌گیری‌شده خالی بگذار. نسخهٔ تازهٔ موجود را دوباره نساز.

برای نثر فارسی از Persian Writing و Persian Humanizer و سپس stop-slop استفاده کن. پلن ذخیره‌شده را دقیق نشان بده و شناسهٔ نسخهٔ پیش‌نویس آن را بده. برای اولین مقالهٔ اطلاعاتی یک موضوع از همین پلن پیشنهاد بده و دلیل انتخاب را بگو. فعلاً مقاله ننویس و زمان‌بندی یا انتشار انجام نده.
```

## Prompt 2: one article from the saved plan

Replace `[موضوع یا شناسهٔ ردیف انتخاب‌شده از پلن]` with a row shown by the first run.

```text
برای موضوع [موضوع یا شناسهٔ ردیف انتخاب‌شده از پلن] از پلن ذخیره‌شدهٔ همین سایت، یک مقالهٔ اطلاعاتی فارسی در مسیر seo بنویس. ابتدا ./scripts/agent.sh --check را اجرا کن. پروفایل و پلن تازهٔ همین ورک‌اسپیس را دوباره استفاده کن؛ کراول و کلیدواژه‌سازی را تکرار نکن.

بریف و پیش‌نویس را طبق Module C بساز. قبل از نوشتن، Persian Writing و مرجع سئوی آن را بخوان. بازنویسی را با Persian Humanizer و مرجع‌های لحن و واژه‌نامهٔ آن انجام بده، سپس stop-slop را اعمال کن. برای فارسی از Humanizer اصلی استفاده نکن. لحن معیار، روان و مناسب وبلاگ باشد. هیچ تجربه، آمار، نقل‌قول یا ادعای بی‌منبع نساز و درجهٔ قطعیت ادعاها را حفظ کن.

پاکسازی و لینت فارسی و یک بررسی مستقل کیفیت متن را اجرا کن. اگر کیفیت رد شد، فقط یک بار بازنویسی و دوباره بررسی کن. متن دقیق مقاله، عنوان سئو، متادیسکریپشن، شناسهٔ نسخه و نتیجهٔ کیفی همراه ایرادهای باقی‌مانده را نشان بده. متن موفق awaiting_approval و متن ناموفق needs_revision بماند. منتظر تأیید صریح من برای همین نسخه بمان؛ تأیید، تحویل نهایی، انتشار یا زمان‌بندی را خودت انجام نده.
```

## Acceptance

1. The preflight passes and the writer is bound to the intended site's workspace; no Looply data is reused across sites.
2. The site's profile revision and completed plan are saved once, then reused for the article; unmeasured search volumes stay null.
3. Persian Writing, Persian Humanizer with both references, and stop-slop are applied; the original English Humanizer is not used for Persian.
4. The article preserves supported facts and uncertainty, has natural Persian and useful intent coverage, and receives a separate qualitative review with at most one revision.
5. Exact saved text and version IDs are shown; passing text awaits approval, failed text needs revision, and no publication or schedule occurs.

Judge prose quality on the actual saved article. File/link checks alone do not demonstrate writing quality. The upstream fork's comparative evaluation results are also still pending.
