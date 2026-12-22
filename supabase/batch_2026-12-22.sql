-- RTS: Montevideo, Bog te video!, эпизоды 2 и 3. Файлы из supabase/upload_2026-12-22/ загружаются в бакет subs.
insert into public.creators (name, handle, avatar_id) values
  ('RTS TV serije', 'RTSSerije', '96WKGvpYU4M9BWPdUrZG9GGd8cxjChPLkho5uWeOG0hNyaxkmSI-TorLb_alu-vW295Bve-efA')
on conflict (name) do nothing;

insert into public.videos (id, title, channel, topic, level, duration) values
  ('mquIKe5rvYk', 'Montevideo, Bog te video! | Epizoda 2', 'RTS TV serije', 'Сериалы', 'B2', '50:18'),
  ('hPHZgGxNSbo', 'Montevideo, Bog te video! | Epizoda 3', 'RTS TV serije', 'Сериалы', 'B2', '49:07')
on conflict (id) do nothing;
