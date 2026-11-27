-- Robotje highscores. Run this once in the Supabase SQL Editor.
create table if not exists robotje_scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(trim(name)) between 1 and 15),
  kind text not null check (kind in ('score', 'race')),
  value numeric not null check (value >= 0 and value < 10000000),
  created_at timestamptz not null default now()
);

alter table robotje_scores enable row level security;

create policy "Anyone can read Robotje scores"
  on robotje_scores for select using (true);

create policy "Anyone can add a Robotje score"
  on robotje_scores for insert with check (true);
