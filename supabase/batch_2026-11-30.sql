-- Клипы TikTok (15 шт.), 2026-11-30. Файлы из supabase/upload_2026-11-30/ идут в бакет subs.

insert into public.creators (name, handle, avatar_id) values
  ('Aveilora', null, null),
  ('BalkanBet', null, null),
  ('Gagi Vujadinović', null, null),
  ('Luka Averić', null, null),
  ('loverosie.nakit', null, null),
  ('Željko Malenović', null, null)
on conflict (name) do nothing;

insert into public.videos (id, title, channel, topic, level, duration, kind) values
  ('7712154913525992724', 'Black Friday popust', 'loverosie.nakit', 'Юмор', 'B1', '0:41', 'tiktok'),
  ('7711782743381773589', 'Jedanaest prstiju', 'loverosie.nakit', 'Юмор', 'B1', '0:27', 'tiktok'),
  ('7704739748316810516', 'Pogodi cenu', 'loverosie.nakit', 'Юмор', 'B1', '0:45', 'tiktok'),
  ('7706225763875441941', 'Da li čelik rđa?', 'loverosie.nakit', 'Юмор', 'B1', '0:42', 'tiktok'),
  ('7708798083940863253', 'Ukrupnite hiljadu', 'loverosie.nakit', 'Юмор', 'B1', '0:43', 'tiktok'),
  ('7711697528579738888', 'Koga sam videla', 'Željko Malenović', 'Юмор', 'B1', '0:39', 'tiktok'),
  ('7712107781909744914', 'Štedljivi drugar', 'Željko Malenović', 'Юмор', 'B1', '0:36', 'tiktok'),
  ('7700649271883762964', 'Tajna od drugarice', 'Gagi Vujadinović', 'Юмор', 'B1', '0:31', 'tiktok'),
  ('7701021845222460673', 'Tajna od drugara', 'Gagi Vujadinović', 'Юмор', 'B1', '0:31', 'tiktok'),
  ('7688673726778379541', 'Crveno dugme', 'Luka Averić', 'Эксперименты', 'B1', '1:02', 'tiktok'),
  ('7713543344017673493', 'Drva za bakija', 'Luka Averić', 'Общество', 'B1', '0:59', 'tiktok'),
  ('7712445492554222869', 'Šta znače skraćenice', 'BalkanBet', 'Культура', 'B1', '1:11', 'tiktok'),
  ('7703953710753402133', 'Kviz znanja', 'BalkanBet', 'Культура', 'B1', '1:01', 'tiktok'),
  ('7702511884808867080', 'Dan na selu', 'Aveilora', 'Быт', 'B1', '1:21', 'tiktok'),
  ('7713290955125706002', 'Dan zahvalnosti u Novom Sadu', 'Aveilora', 'Культура', 'B1', '1:19', 'tiktok')
on conflict (id) do nothing;
