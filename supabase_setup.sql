-- VidyaKalvi Tutor & Lead Hub — Dedicated Supabase Tables
-- Run this once in Supabase SQL Editor (Project: lxjptzlqxlgsscluaekd)

CREATE TABLE IF NOT EXISTS public.tutor_hub_tutors (
  id TEXT PRIMARY KEY,
  vk_code TEXT,
  name TEXT NOT NULL,
  phone TEXT,
  area TEXT,
  mode TEXT,
  status TEXT,
  source TEXT,
  verified BOOLEAN DEFAULT FALSE,
  do_not_assign BOOLEAN DEFAULT FALSE,
  assigned_classes_count INTEGER DEFAULT 0,
  data JSONB NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.tutor_hub_leads (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  phone TEXT,
  subject TEXT,
  area TEXT,
  mode TEXT,
  status TEXT DEFAULT 'New',
  follow_up_date TEXT,
  source TEXT,
  data JSONB NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE public.tutor_hub_tutors ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.tutor_hub_leads ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Admins manage tutor_hub_tutors" ON public.tutor_hub_tutors;
CREATE POLICY "Admins manage tutor_hub_tutors"
ON public.tutor_hub_tutors
FOR ALL
TO authenticated
USING (
  EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
)
WITH CHECK (
  EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
);

DROP POLICY IF EXISTS "Admins manage tutor_hub_leads" ON public.tutor_hub_leads;
CREATE POLICY "Admins manage tutor_hub_leads"
ON public.tutor_hub_leads
FOR ALL
TO authenticated
USING (
  EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
)
WITH CHECK (
  EXISTS (SELECT 1 FROM public.profiles WHERE id = auth.uid() AND role = 'admin')
);
