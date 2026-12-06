-- Finanças do Paulo: tabelas próprias, separadas das da loja
create table if not exists public.fin_meta (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
create table if not exists public.fin_tx (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  i text not null,
  d date not null,
  v date not null,
  a numeric(14,2) not null,
  t smallint not null,
  c bigint, s bigint, p bigint, k bigint,
  st smallint not null default 1,
  n text, o text,
  updated_at timestamptz not null default now(),
  primary key (user_id, i)
);
create index if not exists fin_tx_venc on public.fin_tx (user_id, v);
alter table public.fin_meta enable row level security;
alter table public.fin_tx enable row level security;
drop policy if exists "fin_meta_dono" on public.fin_meta;
create policy "fin_meta_dono" on public.fin_meta for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());
drop policy if exists "fin_tx_dono" on public.fin_tx;
create policy "fin_tx_dono" on public.fin_tx for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid());

-- Etiquetas nos lançamentos (adicionado depois)
alter table public.fin_tx add column if not exists g text;
