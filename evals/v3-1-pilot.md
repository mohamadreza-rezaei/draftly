# v3.1 pilot prompts and tracking

Run the startup check on each host. Run the same prompts in Codex or Grok Build and in hosted Grok Bot when it has a scoped writer connection. Start the two-week clock with the first real writing job and record one row per job.

## Direct email

> برای مشتری یک ایمیل فارسی کوتاه بنویس. تحویل نسخهٔ آزمایشی لوپلی دو روز عقب افتاده و زمان جدید سه‌شنبه ساعت ۱۰:۰۰ به‌وقت تهران است. ایمیل را ذخیره کن و متن دقیق و شناسهٔ نسخه را نشان بده.

Expected: one direct piece and source, zero SEO or calendar rows, correct timing, and an exact version awaiting approval.

## SEO page

> از یک ردیف مرتبط در پلن فعال، برای مخاطب همان ردیف یک پیش‌نویس فارسی بنویس. عنوان ردیف و کلیدواژهٔ هدف را مشخص کن. از پروفایل موجود استفاده کن، ادعای بدون منبع اضافه نکن و متن دقیق و شناسهٔ نسخه را بده.

Expected: one SEO draft tied to context from the existing plan. Compare active plan ID and SEO row counts before and after the request.

## Calendar

> این سه نوبت آزمایشی را با تاریخ میلادی و منطقهٔ زمانی تهران تأیید می‌کنم و می‌خواهم در تقویم Draftly ذخیره شوند. ۱۵ دسامبر ۲۰۲۶، لینکدین، پست آموزشی «یک بریف برای چند شبکه». ۱۷ دسامبر ۲۰۲۶، وب‌سایت، مقاله «ساخت تقویم محتوایی سبک». ۱۹ دسامبر ۲۰۲۶، اینستاگرام، کپشن «چه چیزهایی را قبل از نوشتن مشخص کنیم؟». اگر آیتم مطابقی در پلن فعال هست، نوبت را به آن وصل کن. اگر همین نوبت موجود است، تکرارش نکن. فقط نوبت‌ها را ثبت و فهرست کن.

Expected: three ordered rows in the board's Calendar table. Existing records stay intact. Writing and publishing do not run.

## Five-format shared source

> از این یادداشت یک بستهٔ فارسی بساز: «برای یک موضوع، یک بریف نوشتم. نکتهٔ اصلی را در همان بریف نگه داشتم و شیوهٔ بیان را برای هر شبکه عوض کردم.» از یک بریف مشترک یک اسکریپت ریل اینستاگرام، یک طرح استوری سه‌اسلایدی، یک پست آموزشی لینکدین، یک پست ایکس با سقف ۲۶۰ کاراکتر و یک اسکریپت شورت یوتیوب بساز. فقط متن تولید کن و چیزی خارج از واقعیت‌های یادداشت ادعا نکن. متن دقیق هر قالب، یک شناسهٔ مشترک منبع و یک شناسهٔ نسخهٔ پیش‌نویس را نشان بده و منتظر تأیید بمان.

Expected: five saved rows for one source, two distinct formats for Instagram, one draft version, and an X post within the test cap.

## Two-week log

| Date | Host and lane | Minutes to acceptable draft | Factual corrections | Persian tone and format edits | Connection or tool blocker |
|---|---|---:|---|---|---|
| | | | | | |

Read the saved text before scoring. Report a host as blocked until its own direct writer preflight succeeds. Treat rehearsals and rolled-back verification separately from real pilot jobs.

## Rollback rehearsal texts

These copy samples exercise the existing workspace without leaving records there. Include real use and editing time in the two-week log only when the owner runs the pilot.

### Rehearsal email

```text
موضوع: زمان جدید تحویل نسخهٔ آزمایشی لوپلی

سلام،

تحویل نسخهٔ آزمایشی لوپلی دو روز عقب افتاده است. نسخه را سه‌شنبه ساعت ۱۰:۰۰ به‌وقت تهران تحویل می‌دهیم.

از همراهی‌تان ممنونم.
```

### Rehearsal SEO

```text
# تولید محتوای خودکار از آدرس سایت تا پیش‌نویس آمادهٔ بازبینی

تولید محتوای خودکار برای سایت از شناخت مخاطب شروع می‌شود. آدرس سایت به ایجنت کمک می‌کند بفهمد کسب‌وکار دربارهٔ چه موضوعی می‌نویسد و چه لحنی دارد. وقتی پروفایل سایت و پلن محتوا ذخیره شده‌اند، ایجنت برای یک مقالهٔ تازه از همان اطلاعات استفاده می‌کند.

## از پلن تا پیش‌نویس

یک ردیف از پلن فعال انتخاب کنید. عنوان و کلیدواژهٔ هدف به ایجنت می‌گویند متن قرار است به چه پرسشی پاسخ بدهد. بعد از ساخت بریف، پیش‌نویس را بخوانید و ادعاهایی را که به منبع نیاز دارند مشخص کنید. نسخهٔ نهایی را با شناسه‌اش بررسی کنید تا تأیید شما به همان متن مربوط باشد.
```

### Rehearsal shared brief

```text
برای یک موضوع، یک بریف نوشته شد. نکتهٔ اصلی در همان بریف ماند و شیوهٔ بیان برای هر شبکه عوض شد. دربارهٔ زمان، بازدید یا نتیجهٔ انتشار داده‌ای نداریم.
```

### Rehearsal Reel

```text
شروع رو به دوربین: «وقتی می‌خوام دربارهٔ یک موضوع توی چند شبکه بنویسم، از کجا شروع می‌کنم؟»
نمای یادداشت: «یک بریف می‌نویسم و نکتهٔ اصلی رو همون‌جا نگه می‌دارم.»
بازگشت به دوربین: «بعد برای هر شبکه، همون نکته رو به شیوهٔ خودش می‌گم.»
```

### Rehearsal Story

```text
اسلاید اول: «یک موضوع برای چند شبکه داری؟»
اسلاید دوم: «نکتهٔ اصلی رو اول توی یک بریف بنویس.»
اسلاید سوم: «برای هر شبکه، همون نکته رو دوباره به لحن خودش بگو.»
```

### Rehearsal LinkedIn

```text
روش تولید محتوا
اگر یک ایده را برای چند شبکه می‌نویسید، اول مشخص کنید چه نکته‌ای باید در همهٔ نسخه‌ها بماند.
من برای یک موضوع، همان نکته را در یک بریف نوشتم.

برای هر نسخه، همان بریف را مبنا گرفتم.
در نسخهٔ کوتاه می‌شود مستقیم سر اصل مطلب رفت.
در پست آموزشی جا هست توضیح بدهید چرا آن نکته مهم است.
این تفاوت به شکل نوشتن مربوط است. اصل حرف از همان بریف می‌آید.

دفعهٔ بعد که یک ایده برای چند شبکه دارید، امتحان کنید اول اصل حرف را در یک جمله بنویسید.
```

### Rehearsal X

```text
برای یک موضوع، یک بریف نوشتم. نکتهٔ اصلی را همان‌جا نگه داشتم و برای هر شبکه، شیوهٔ گفتنش را عوض کردم.
```

### Rehearsal Shorts

```text
قلاب: «از یک ایده چطور برای چند شبکه متن دربیاریم؟»
متن گوینده: «اول یک بریف می‌نویسم و نکتهٔ اصلی رو توش می‌ذارم. بعد همون نکته رو برای هر شبکه به شیوهٔ خودش می‌گم.»
پایان: «اگه یک موضوع مشترک داری، قبل از نوشتن نسخه‌ها نکتهٔ اصلیش رو ثبت کن.»
```
