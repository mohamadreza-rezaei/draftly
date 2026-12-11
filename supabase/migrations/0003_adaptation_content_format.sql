ALTER TABLE public.adaptations ADD COLUMN IF NOT EXISTS content_format text;
GRANT INSERT (content_format) ON public.adaptations TO draftly_agent;
