create extension if not exists btree_gist;

create table public.bookings (
  id bigint generated always as identity primary key,
  booking_code text not null unique
    check (booking_code ~ '^MIP-[A-HJ-NP-Z2-9]{5}$'),
  nickname text not null default '' check (char_length(nickname) <= 20),
  pin text not null check (pin ~ '^[0-9]{4}$'),
  room_number smallint not null check (room_number between 1 and 11),
  check_in date not null,
  check_out date not null check (check_out > check_in),
  guests smallint not null check (guests between 1 and 4),
  total integer not null check (total > 0),
  status text not null default 'pending'
    check (status in ('pending', 'confirmed', 'rejected')),
  created_at timestamptz not null default now(),
  exclude using gist (
    room_number with =,
    daterange(check_in, check_out, '[)') with &&
  ) where (status = 'confirmed')
);

alter table public.bookings enable row level security;
revoke all on table public.bookings from public, anon, authenticated;
revoke all on sequence public.bookings_id_seq from public, anon, authenticated;
grant insert on table public.bookings to anon;
grant usage on sequence public.bookings_id_seq to anon;

create policy "Anyone can submit a pending booking request"
  on public.bookings
  for insert
  to anon
  with check (status = 'pending');

create or replace function public.get_confirmed_bookings()
returns table (room_number smallint, check_in date, check_out date)
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select b.room_number, b.check_in, b.check_out
  from public.bookings as b
  where b.status = 'confirmed';
$$;

revoke all on function public.get_confirmed_bookings() from public;
grant execute on function public.get_confirmed_bookings() to anon;
