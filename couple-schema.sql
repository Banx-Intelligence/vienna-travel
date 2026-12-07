-- Run once in a new Supabase FREE project, EU region. Enable email/password Auth.
create table public.couple_trips(id uuid primary key default gen_random_uuid(), owner uuid not null references auth.users(id), revision bigint not null default 0, payload jsonb not null, invite_hash text, invite_until timestamptz, created_at timestamptz default now(), check(octet_length(payload::text)<200000));
create table public.couple_members(trip uuid references public.couple_trips(id) on delete cascade, member uuid references auth.users(id), primary key(trip,member));
alter table public.couple_trips enable row level security;
alter table public.couple_members enable row level security;
revoke all on public.couple_trips,public.couple_members from anon,authenticated;
-- All access through narrowly scoped RPCs. No direct table permissions.
create function public.couple_create(p_payload jsonb,p_hash text) returns uuid language plpgsql security definer set search_path='' as $$
declare t uuid; u uuid:=auth.uid();
begin
if u is null or p_hash !~ '^[a-f0-9]{64}$' or p_payload is null then raise exception 'invalid'; end if;
perform pg_advisory_xact_lock(hashtext(u::text));
if exists(select 1 from public.couple_members where member=u) then raise exception 'already member'; end if;
insert into public.couple_trips(owner,payload,invite_hash,invite_until) values(u,p_payload,p_hash,now()+interval '24 hours') returning id into t;
insert into public.couple_members values(t,u);return t;
end $$;
create function public.couple_join(p_trip uuid,p_hash text) returns boolean language plpgsql security definer set search_path='' as $$
declare t public.couple_trips%rowtype;u uuid:=auth.uid();
begin
if u is null then raise exception 'unauthorized';end if;
perform pg_advisory_xact_lock(hashtext(u::text));
select * into t from public.couple_trips where id=p_trip for update;
if exists(select 1 from public.couple_members where trip=p_trip and member=u) then return true;end if;
if exists(select 1 from public.couple_members where member=u) then return false;end if;
if t.id is null or t.invite_hash is null or t.invite_hash is distinct from p_hash or t.invite_until<now() or (select count(*) from public.couple_members where trip=p_trip)>=2 then return false;end if;
insert into public.couple_members values(p_trip,u);
update public.couple_trips set invite_hash=null,invite_until=null where id=p_trip;return true;
end $$;
create function public.couple_read(p_trip uuid) returns jsonb language sql security definer set search_path='' as $$
select jsonb_build_object('revision',t.revision,'payload',t.payload) from public.couple_trips t where t.id=p_trip and exists(select 1 from public.couple_members m where m.trip=t.id and m.member=auth.uid())
$$;
create function public.couple_write(p_trip uuid,p_revision bigint,p_payload jsonb) returns boolean language plpgsql security definer set search_path='' as $$
begin
update public.couple_trips t set payload=p_payload,revision=revision+1 where t.id=p_trip and t.revision=p_revision and exists(select 1 from public.couple_members m where m.trip=t.id and m.member=auth.uid());return found;
end $$;
create function public.couple_delete(p_trip uuid) returns boolean language plpgsql security definer set search_path='' as $$
begin delete from public.couple_trips where id=p_trip and owner=auth.uid();return found;end $$;
revoke all on function public.couple_create(jsonb,text),public.couple_join(uuid,text),public.couple_read(uuid),public.couple_write(uuid,bigint,jsonb),public.couple_delete(uuid) from public,anon;
grant execute on function public.couple_create(jsonb,text),public.couple_join(uuid,text),public.couple_read(uuid),public.couple_write(uuid,bigint,jsonb),public.couple_delete(uuid) to authenticated;
