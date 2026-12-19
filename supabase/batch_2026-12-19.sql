-- Ozbiljne teme: парадокс береговой линии. Файлы из supabase/upload_2026-12-19/ загружаются в бакет subs.
insert into public.creators (name, handle, avatar_id) values
  ('Ozbiljne teme', 'OzbiljneTeme', null)
on conflict (name) do nothing;

insert into public.videos (id, title, channel, topic, level, duration) values
  ('Qy6FQOPZdTU', 'Geografska MISTERIJA Koju NIKADA Nećemo Rešiti?', 'Ozbiljne teme', 'Общество', 'B2', '3:34')
on conflict (id) do nothing;
