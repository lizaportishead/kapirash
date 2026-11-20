-- Клипы TikTok (10 шт.), 2026-11-20. Файлы из supabase/upload_2026-11-20/ идут в бакет subs.

insert into public.creators (name, handle, avatar_id) values
  ('Aveilora', null, null),
  ('BalkanBet', null, null),
  ('Gagi Vujadinović', null, null),
  ('Luka Averić', null, null),
  ('Željko Malenović', null, null)
on conflict (name) do nothing;

insert into public.videos (id, title, channel, topic, level, duration, kind) values
  ('7707293511497927944', 'Opšta kultura', 'Željko Malenović', 'Юмор', 'B1', '0:39', 'tiktok'),
  ('7706583468553096456', 'Slobodan sutra pre podne', 'Željko Malenović', 'Юмор', 'B1', '0:45', 'tiktok'),
  ('7705138725679926549', 'Blind date', 'Gagi Vujadinović', 'Юмор', 'B1', '1:04', 'tiktok'),
  ('7703247076628434228', 'Test prijateljstva', 'Gagi Vujadinović', 'Юмор', 'B1', '0:48', 'tiktok'),
  ('7688394405631380756', 'Korejac pogađa srpske reči', 'Luka Averić', 'Культура', 'B1', '1:03', 'tiktok'),
  ('7671954464168938773', 'Gorivo za 200 evra', 'Luka Averić', 'Эксперименты', 'B1', '1:00', 'tiktok'),
  ('7699461610963750164', 'Poslovice', 'BalkanBet', 'Культура', 'B1', '1:15', 'tiktok'),
  ('7700948073463401749', 'Trik pitanje', 'BalkanBet', 'Юмор', 'B1', '0:46', 'tiktok'),
  ('7705860963009973511', 'Trač parti', 'Aveilora', 'Быт', 'B1', '0:54', 'tiktok'),
  ('7707684273792240904', 'Karta za Pitbulla', 'Aveilora', 'Юмор', 'B1', '0:15', 'tiktok')
on conflict (id) do nothing;
