-- ============================================================
--  ZZ Bolsas — atualização 2
--  Acrescenta: várias fotos por peça, ficha técnica e as cores
--  do site. Nada do que já existe é perdido.
--
--  Rode uma vez no Supabase:
--  SQL Editor  >  New query  >  colar  >  Run
-- ============================================================


-- ------------------------------------------------------------
-- 1. Várias fotos por bolsa
--    A primeira da lista é a que aparece na vitrine.
-- ------------------------------------------------------------
alter table public.produtos
  add column if not exists fotos text[] not null default '{}';

-- leva a foto única que já existia para dentro da lista
update public.produtos
   set fotos = array[foto_url]
 where foto_url is not null
   and foto_url <> ''
   and cardinality(fotos) = 0;


-- ------------------------------------------------------------
-- 2. Ficha técnica da peça
-- ------------------------------------------------------------
alter table public.produtos
  add column if not exists cor text not null default '',
  add column if not exists tamanho text not null default '',
  add column if not exists dimensoes text not null default '',
  add column if not exists caracteristicas text not null default '';
-- caracteristicas: uma por linha, vira lista no site


-- ------------------------------------------------------------
-- 3. Aparência do site e modelo do texto de divulgação
-- ------------------------------------------------------------
alter table public.config
  add column if not exists tema text not null default 'marrom',
  add column if not exists cor_marca text not null default '#6B4428',
  add column if not exists cor_fundo text not null default '#FBF8F4',
  add column if not exists cor_fundo2 text not null default '#F0E7DB',
  add column if not exists cor_tinta text not null default '#2E211A',
  add column if not exists modelo_divulgacao text not null default '';


-- ------------------------------------------------------------
-- 4. Conferência
-- ------------------------------------------------------------
select
  (select count(*) from public.produtos) as bolsas,
  (select count(*) from public.produtos where cardinality(fotos) > 0) as com_foto,
  (select tema from public.config where id = 1) as tema_atual;


-- ------------------------------------------------------------
-- Pronto. Pode rodar de novo sem medo: tudo é idempotente.
-- A coluna foto_url continua existindo, como reserva, e deixa
-- de ser usada pelo site.
-- ------------------------------------------------------------
