create table public.guestbook (
  id bigint generated always as identity primary key,
  name text not null check (char_length(btrim(name)) between 1 and 20),
  message text not null check (char_length(btrim(message)) between 1 and 200),
  created_at timestamptz not null default now()
);

create index guestbook_created_at_idx on public.guestbook (created_at desc);

alter table public.guestbook enable row level security;

-- 누구나 읽을 수 있고, 이름과 메시지만 새로 남길 수 있다. 수정·삭제는 불가.
create policy "guestbook_read_all" on public.guestbook
  for select to anon, authenticated
  using (true);

create policy "guestbook_insert_all" on public.guestbook
  for insert to anon, authenticated
  with check (
    char_length(btrim(name)) between 1 and 20
    and char_length(btrim(message)) between 1 and 200
  );

revoke all on public.guestbook from anon, authenticated;
grant select on public.guestbook to anon, authenticated;
grant insert (name, message) on public.guestbook to anon, authenticated;
