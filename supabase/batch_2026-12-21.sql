-- RTS: Montevideo, Bog te video!, эпизод 1. Файлы из supabase/upload_2026-12-21/ загружаются в бакет subs.
insert into public.creators (name, handle, avatar_id) values
  ('RTS TV serije', 'RTSSerije', '96WKGvpYU4M9BWPdUrZG9GGd8cxjChPLkho5uWeOG0hNyaxkmSI-TorLb_alu-vW295Bve-efA')
on conflict (name) do nothing;

insert into public.videos (id, title, channel, topic, level, duration) values
  ('3QsPAH8JvIg', 'Montevideo, Bog te video! | Epizoda 1', 'RTS TV serije', 'Сериалы', 'B2', '1:20:09')
on conflict (id) do nothing;
