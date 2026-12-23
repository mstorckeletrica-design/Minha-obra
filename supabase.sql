create table public.obras (id text primary key, dados jsonb not null);
alter table public.obras enable row level security;
create policy obras_gestor on public.obras for all to authenticated
 using (auth.jwt()->>'email' = 'mstorck.eletrica@gmail.com')
 with check (auth.jwt()->>'email' = 'mstorck.eletrica@gmail.com');
create function public.ver_obra(h text) returns json language sql security definer set search_path = public as
$$ select json_build_object('id', id, 'dados', dados - 'senha') from obras where dados->>'senha' = h limit 1 $$;
grant execute on function public.ver_obra(text) to anon, authenticated;
insert into storage.buckets (id, name, public) values ('obras','obras',true);
create policy obras_arquivos on storage.objects for all to authenticated
 using (bucket_id='obras' and auth.jwt()->>'email' = 'mstorck.eletrica@gmail.com')
 with check (bucket_id='obras' and auth.jwt()->>'email' = 'mstorck.eletrica@gmail.com');
