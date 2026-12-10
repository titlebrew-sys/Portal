-- Lets the owner delete a waste row logged by mistake. Staff cannot delete.
-- Run once in the Supabase SQL editor.
drop policy if exists "owner deletes" on public.waste;
create policy "owner deletes" on public.waste for delete to authenticated using (public.is_owner());
grant delete on public.waste to authenticated;
