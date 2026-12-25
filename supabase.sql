-- Pesanan: pengunjung hanya bisa menambah, tidak bisa membaca
create table public.pesanan (
  id bigint generated always as identity primary key,
  dibuat timestamptz not null default now(),
  nama text not null check (char_length(nama) between 1 and 100),
  paket text not null check (char_length(paket) <= 100),
  tanggal date,
  peserta int not null check (peserta between 1 and 500),
  catatan text check (char_length(catatan) <= 1000),
  bahasa text check (bahasa in ('id','en','zh'))
);
alter table public.pesanan enable row level security;
revoke all on public.pesanan from anon, authenticated;
grant insert (nama, paket, tanggal, peserta, catatan, bahasa) on public.pesanan to anon;
create policy "pengunjung kirim pesanan" on public.pesanan for insert to anon with check (true);

-- Testimoni: diisi admin, pengunjung hanya melihat yang disetujui
create table public.testimoni (
  id bigint generated always as identity primary key,
  dibuat timestamptz not null default now(),
  nama text not null,
  trip text not null,
  cerita text not null,
  foto text,
  video text,
  disetujui boolean not null default false
);
alter table public.testimoni enable row level security;
revoke all on public.testimoni from anon, authenticated;
grant select on public.testimoni to anon;
create policy "lihat testimoni disetujui" on public.testimoni for select to anon using (disetujui);
