-- Ejecutar una vez en SQL Editor de un proyecto Supabase nuevo.
create table public.transactions (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 type text not null check (type in ('income','expense')), amount numeric(12,2) not null check(amount>0), category text not null,
 date date not null, description text not null check(char_length(description) between 1 and 160)
);
create table public.budgets (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 category text not null, amount numeric(12,2) not null check(amount>0), month text not null check(month ~ '^[0-9]{4}-(0[1-9]|1[0-2])$'), unique(user_id,category,month)
);
create index transactions_user_date on public.transactions(user_id,date);
alter table public.transactions enable row level security;
alter table public.budgets enable row level security;
create policy own_transactions on public.transactions for all to authenticated using (auth.uid()=user_id) with check(auth.uid()=user_id);
create policy own_budgets on public.budgets for all to authenticated using (auth.uid()=user_id) with check(auth.uid()=user_id);
grant select,insert,update,delete on public.transactions,public.budgets to authenticated;
revoke all on public.transactions,public.budgets from anon;
