-- Acessos do painel San Comércio (rodar no Supabase > SQL Editor depois de criar os 2 usuários)
-- 1) Authentication > Providers: DESLIGAR Google. Authentication > Settings: desligar cadastro público (Allow new users to sign up = off).
-- 2) Authentication > Users > Add user: acesso inicial do dono (e-mail + senha inicial simples que o Zé passa) e depois o usuário do Zé.
-- 3) Troque os e-mails abaixo pelos 2 definitivos e rode este arquivo: só esses 2 leem/mexem no painel.
drop policy if exists "painel le" on public.identificacoes;
drop policy if exists "painel le" on public.orcamentos;
drop policy if exists "painel muda status" on public.orcamentos;
drop policy if exists "painel le" on public.paginas_vistas;
drop policy if exists "painel le" on public.cliques;
drop policy if exists "painel le" on public.pesquisas;
create policy "painel le" on public.identificacoes for select to authenticated using (auth.jwt()->>'email' in ('EMAIL_DO_DONO','EMAIL_DO_ZE'));
create policy "painel le" on public.orcamentos for select to authenticated using (auth.jwt()->>'email' in ('EMAIL_DO_DONO','EMAIL_DO_ZE'));
create policy "painel muda status" on public.orcamentos for update to authenticated using (auth.jwt()->>'email' in ('EMAIL_DO_DONO','EMAIL_DO_ZE')) with check (auth.jwt()->>'email' in ('EMAIL_DO_DONO','EMAIL_DO_ZE'));
create policy "painel le" on public.paginas_vistas for select to authenticated using (auth.jwt()->>'email' in ('EMAIL_DO_DONO','EMAIL_DO_ZE'));
create policy "painel le" on public.cliques for select to authenticated using (auth.jwt()->>'email' in ('EMAIL_DO_DONO','EMAIL_DO_ZE'));
create policy "painel le" on public.pesquisas for select to authenticated using (auth.jwt()->>'email' in ('EMAIL_DO_DONO','EMAIL_DO_ZE'));
