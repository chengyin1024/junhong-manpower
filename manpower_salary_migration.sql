-- 薪資紀錄雲端同步
-- 執行一次即可。薪資頁仍會先要求六位數存取碼。

create table if not exists public.manpower_salary_records (
  record_key text primary key,
  salary_month text not null,
  employee_name text not null,
  base_salary numeric not null default 0,
  work_days numeric not null default 0,
  present_days numeric not null default 0,
  night_hours numeric not null default 0,
  saturday3_hours numeric not null default 0,
  saturday5_hours numeric not null default 0,
  night_rate numeric not null default 1.34,
  saturday_rate numeric not null default 1.34,
  allowance numeric not null default 0,
  deduction numeric not null default 0,
  regular numeric not null default 0,
  night_pay numeric not null default 0,
  saturday_pay numeric not null default 0,
  gross numeric not null default 0,
  net numeric not null default 0,
  updated_at timestamptz not null default now()
);

create index if not exists manpower_salary_records_month_idx
  on public.manpower_salary_records (salary_month, employee_name);

create table if not exists public.manpower_salary_bases (
  employee_name text primary key,
  base_salary numeric not null default 0,
  updated_at timestamptz not null default now()
);

alter table public.manpower_salary_records enable row level security;
alter table public.manpower_salary_bases enable row level security;

grant select, insert, update, delete on public.manpower_salary_records to anon, authenticated;
grant select, insert, update, delete on public.manpower_salary_bases to anon, authenticated;

drop policy if exists "Salary records public access" on public.manpower_salary_records;
create policy "Salary records public access"
  on public.manpower_salary_records
  for all
  to anon, authenticated
  using (true)
  with check (true);

drop policy if exists "Salary bases public access" on public.manpower_salary_bases;
create policy "Salary bases public access"
  on public.manpower_salary_bases
  for all
  to anon, authenticated
  using (true)
  with check (true);
