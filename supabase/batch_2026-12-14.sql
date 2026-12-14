-- Ozbiljne teme: Face Reveal. Файлы из supabase/upload_2026-12-14/ загружаются в бакет subs.
insert into public.creators (name, handle, avatar_id) values
  ('Ozbiljne teme', 'OzbiljneTeme', null)
on conflict (name) do nothing;

insert into public.videos (id, title, channel, topic, level, duration) values
  ('D2mmhGeobAg', 'Face Reveal', 'Ozbiljne teme', 'Культура', 'B2', '7:51')
on conflict (id) do nothing;
