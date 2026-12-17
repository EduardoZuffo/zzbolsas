-- ============================================================
--  ZZ Bolsas — estrutura do banco
--  Rode este arquivo UMA VEZ no Supabase:
--  painel do projeto  >  SQL Editor  >  New query  >  colar  >  Run
-- ============================================================


-- ------------------------------------------------------------
-- 1. Tabela das bolsas
-- ------------------------------------------------------------
create table if not exists public.produtos (
  id          uuid primary key default gen_random_uuid(),
  nome        text not null,
  preco       numeric(10,2) not null default 0,
  descricao   text not null default '',
  status      text not null default 'disponivel',
  foto_url    text,
  criado_em   timestamptz not null default now()
);

-- status aceita apenas estes tres valores
alter table public.produtos drop constraint if exists produtos_status_valido;
alter table public.produtos add constraint produtos_status_valido
  check (status in ('disponivel','vendida','encomenda'));

create index if not exists produtos_criado_em_idx
  on public.produtos (criado_em desc);


-- ------------------------------------------------------------
-- 2. Dados da loja (uma linha so)
-- ------------------------------------------------------------
create table if not exists public.config (
  id          int primary key default 1,
  titulo      text not null default 'Cada bolsa, uma peça única',
  frase       text not null default 'Feitas à mão, uma de cada vez, com fio de qualidade e acabamento cuidadoso.',
  whatsapp    text not null default '',
  instagram   text not null default '',
  cidade      text not null default 'Coronel Vivida, PR',
  constraint config_uma_linha check (id = 1)
);

insert into public.config (id) values (1)
  on conflict (id) do nothing;


-- ------------------------------------------------------------
-- 3. Controle de acesso
--    Qualquer visitante LE. So quem esta logado ESCREVE.
-- ------------------------------------------------------------
alter table public.produtos enable row level security;
alter table public.config   enable row level security;

drop policy if exists "produtos leitura publica"   on public.produtos;
drop policy if exists "produtos escrita logada"    on public.produtos;
drop policy if exists "config leitura publica"     on public.config;
drop policy if exists "config escrita logada"      on public.config;

create policy "produtos leitura publica"
  on public.produtos for select
  to anon, authenticated
  using (true);

create policy "produtos escrita logada"
  on public.produtos for all
  to authenticated
  using (true) with check (true);

create policy "config leitura publica"
  on public.config for select
  to anon, authenticated
  using (true);

create policy "config escrita logada"
  on public.config for all
  to authenticated
  using (true) with check (true);


-- ------------------------------------------------------------
-- 4. Lugar onde as fotos ficam guardadas
-- ------------------------------------------------------------
insert into storage.buckets (id, name, public)
  values ('fotos', 'fotos', true)
  on conflict (id) do nothing;

drop policy if exists "fotos leitura publica" on storage.objects;
drop policy if exists "fotos envio logado"    on storage.objects;
drop policy if exists "fotos troca logada"    on storage.objects;
drop policy if exists "fotos exclusao logada" on storage.objects;

create policy "fotos leitura publica"
  on storage.objects for select
  to anon, authenticated
  using (bucket_id = 'fotos');

create policy "fotos envio logado"
  on storage.objects for insert
  to authenticated
  with check (bucket_id = 'fotos');

create policy "fotos troca logada"
  on storage.objects for update
  to authenticated
  using (bucket_id = 'fotos');

create policy "fotos exclusao logada"
  on storage.objects for delete
  to authenticated
  using (bucket_id = 'fotos');


-- ------------------------------------------------------------
-- Pronto. Se rodar de novo, nada quebra: tudo e idempotente.
-- ------------------------------------------------------------
