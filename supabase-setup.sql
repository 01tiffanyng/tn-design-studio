-- Chạy 1 lần trong Supabase > SQL Editor
create table if not exists templates(
  id bigint generated always as identity primary key,
  created_at timestamptz default now(),
  kind text not null check (kind in ('lash','brow','liner')),
  name text not null check (char_length(name) between 1 and 40),
  author text check (char_length(author) <= 40),
  data jsonb not null check (pg_column_size(data) < 4000),
  hidden boolean not null default false
);
alter table templates enable row level security;
create policy "Ai cũng xem mẫu chưa ẩn" on templates for select using (not hidden);
create policy "Học viên đăng mẫu" on templates for insert with check (not hidden);
-- Muốn gỡ mẫu: vào Table Editor > templates, đổi hidden = true (hoặc xóa dòng).
