-- Ozbiljne teme: Jugoslavija danas, Prvi svetski rat, Rusija. Файлы из supabase/upload_2026-12-17/ загружаются в бакет subs.
insert into public.creators (name, handle, avatar_id) values
  ('Ozbiljne teme', 'OzbiljneTeme', null)
on conflict (name) do nothing;

insert into public.videos (id, title, channel, topic, level, duration) values
  ('WCB2TCs14rg', 'EVO KAKO BI JUGOSLAVIJA IZGLEDALA DANAS', 'Ozbiljne teme', 'История', 'B2', '5:51'),
  ('03sF9eVphj0', 'PRVI SVETSKI RAT | Kako i zašto je zaista počeo?', 'Ozbiljne teme', 'История', 'B2', '15:26'),
  ('dGF9kO36n5Y', 'RUSIJA | Sve o Rusiji | Brza Geografija', 'Ozbiljne teme', 'Общество', 'B2', '20:15'),
  ('CB8qZMrfR6s', 'Kako su Studenti Pobedili Vučića?', 'Ozbiljne teme', 'Общество', 'B2', '35:18')
on conflict (id) do nothing;
