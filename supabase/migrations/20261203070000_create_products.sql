create table if not exists public.products (
  id          uuid primary key default gen_random_uuid(),
  created_at  timestamptz not null default now(),
  slug        text not null unique,
  nom         text not null,
  categorie   text not null check (categorie in ('vetements','chaussures','bijoux','bracelets')),
  prix_fcfa   integer check (prix_fcfa is null or prix_fcfa >= 0),
  tailles     text[] not null default '{}',
  image_url   text,
  description text,
  drop_numero integer,
  ordre       integer not null default 0,
  actif       boolean not null default true
);
alter table public.products enable row level security;

drop policy if exists "products_read_public" on public.products;
create policy "products_read_public" on public.products
  for select to anon
  using (actif = true);

grant select on public.products to anon;
insert into public.products (slug, nom, categorie, prix_fcfa, tailles, drop_numero, ordre)
values
  ('modele-01', 'Modèle 01', 'vetements',   null, '{S,M,L,XL}', 1, 1),
  ('modele-02', 'Modèle 02', 'chaussures',  null, '{40,41,42,43,44}', 1, 2),
  ('modele-03', 'Modèle 03', 'bracelets',   null, '{}', 1, 3)
on conflict (slug) do nothing;
