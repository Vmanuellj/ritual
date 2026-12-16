-- ritual. · Comercio: ventas, existencias y resumen diario
-- Se puede correr varias veces sin problema. No toca tus datos actuales.

-- 1) Ventas: una fila por venta (no se pisan aunque vendan varios dispositivos a la vez)
create table if not exists public.ritual_sales (
  id text primary key,
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  branch text not null default 'main',
  day date not null,
  created_at timestamptz not null default now(),
  total numeric not null default 0,
  cost numeric not null default 0,
  pay text not null default 'efectivo',
  status text not null default 'ok',
  shift text,
  data jsonb not null default '{}'::jsonb
);
create index if not exists ritual_sales_owner_day on public.ritual_sales(owner, day);
alter table public.ritual_sales enable row level security;
drop policy if exists "ventas del dueno" on public.ritual_sales;
create policy "ventas del dueno" on public.ritual_sales for all to authenticated
  using (owner = auth.uid()) with check (owner = auth.uid());

-- 2) Existencias por sucursal
create table if not exists public.ritual_stock (
  owner uuid not null default auth.uid() references auth.users(id) on delete cascade,
  branch text not null default 'main',
  pid text not null,
  qty numeric not null default 0,
  primary key (owner, branch, pid)
);
alter table public.ritual_stock enable row level security;
drop policy if exists "existencias del dueno" on public.ritual_stock;
create policy "existencias del dueno" on public.ritual_stock for all to authenticated
  using (owner = auth.uid()) with check (owner = auth.uid());

-- 3) Resumen por día y sucursal (lo llena la base sola; la app solo lo lee)
create table if not exists public.ritual_sales_daily (
  owner uuid not null references auth.users(id) on delete cascade,
  branch text not null,
  day date not null,
  total numeric not null default 0,
  cost numeric not null default 0,
  n int not null default 0,
  by_pay jsonb not null default '{}'::jsonb,
  primary key (owner, branch, day)
);
alter table public.ritual_sales_daily enable row level security;
drop policy if exists "resumen del dueno" on public.ritual_sales_daily;
create policy "resumen del dueno" on public.ritual_sales_daily for select to authenticated
  using (owner = auth.uid());

-- Sumar o restar existencias sin pisar otros cambios
create or replace function public.ritual_stock_add(b text, p text, d numeric)
returns numeric language sql security invoker set search_path = public as $$
  insert into public.ritual_stock(owner, branch, pid, qty) values (auth.uid(), b, p, d)
  on conflict (owner, branch, pid) do update set qty = public.ritual_stock.qty + excluded.qty
  returning qty;
$$;

create or replace function public.ritual_daily_refresh(o uuid, b text, d date)
returns void language plpgsql security definer set search_path = public as $$
begin
  insert into ritual_sales_daily(owner, branch, day, total, cost, n, by_pay)
  select o, b, d, coalesce(sum(s.total),0), coalesce(sum(s.cost),0), count(*),
    coalesce((select jsonb_object_agg(k, v) from (
      select e.key k, sum(e.value::numeric) v
      from ritual_sales s2, jsonb_each_text(coalesce(s2.data->'split','{}'::jsonb)) e
      where s2.owner = o and s2.branch = b and s2.day = d and s2.status = 'ok'
      group by e.key) x), '{}'::jsonb)
  from ritual_sales s where s.owner = o and s.branch = b and s.day = d and s.status = 'ok'
  on conflict (owner, branch, day) do update
    set total = excluded.total, cost = excluded.cost, n = excluded.n, by_pay = excluded.by_pay;
end $$;

create or replace function public.ritual_stock_move(o uuid, b text, items jsonb, sgn numeric)
returns void language plpgsql security definer set search_path = public as $$
declare it jsonb;
begin
  for it in select * from jsonb_array_elements(coalesce(items,'[]'::jsonb)) loop
    if coalesce(it->>'pid','') <> '' and coalesce((it->>'track')::boolean, false) then
      insert into ritual_stock(owner, branch, pid, qty) values (o, b, it->>'pid', sgn * coalesce((it->>'qty')::numeric,0))
      on conflict (owner, branch, pid) do update set qty = ritual_stock.qty + excluded.qty;
    end if;
  end loop;
end $$;

-- Cada venta nueva, cancelada o borrada actualiza existencias y el resumen del día
create or replace function public.ritual_sales_sync()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  if tg_op in ('UPDATE','DELETE') and old.status = 'ok' then
    perform ritual_stock_move(old.owner, old.branch, old.data->'items', 1);
  end if;
  if tg_op in ('INSERT','UPDATE') and new.status = 'ok' then
    perform ritual_stock_move(new.owner, new.branch, new.data->'items', -1);
  end if;
  if tg_op <> 'INSERT' then perform ritual_daily_refresh(old.owner, old.branch, old.day); end if;
  if tg_op <> 'DELETE' then perform ritual_daily_refresh(new.owner, new.branch, new.day); end if;
  return null;
end $$;

drop trigger if exists ritual_sales_sync on public.ritual_sales;
create trigger ritual_sales_sync after insert or update or delete on public.ritual_sales
  for each row execute function public.ritual_sales_sync();

revoke all on function public.ritual_daily_refresh(uuid, text, date) from public, anon, authenticated;
revoke all on function public.ritual_stock_move(uuid, text, jsonb, numeric) from public, anon, authenticated;
grant execute on function public.ritual_stock_add(text, text, numeric) to authenticated;
grant all on public.ritual_sales, public.ritual_stock to authenticated;
grant select on public.ritual_sales_daily to authenticated;
