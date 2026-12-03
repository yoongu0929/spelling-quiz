-- Supabase 대시보드 > SQL Editor 에 붙여넣고 Run
create table public.scores (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 1 and 10),
  score int not null check (score between 0 and 100 and score % 10 = 0),
  time_sec int not null check (time_sec between 8 and 3600),
  created_at timestamptz not null default now()
);
create index scores_rank_idx on public.scores (score desc, time_sec asc);

alter table public.scores enable row level security;
create policy "anyone can read"  on public.scores for select to anon using (true);
create policy "anyone can add"   on public.scores for insert to anon with check (true);
-- update / delete 정책은 만들지 않으므로 익명 사용자는 기존 기록을 수정·삭제할 수 없습니다.
