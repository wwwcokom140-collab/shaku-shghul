-- شغّله مرة وحدة بـ Supabase > SQL Editor
create table companies(
  id uuid primary key default gen_random_uuid(),
  name text not null, category text,
  type text not null default 'co' check (type in ('co','ag')),
  fee text, cut text, switch_terms text,
  approved boolean not null default false,
  created_at timestamptz default now());
create table reviews(
  id bigint generated always as identity primary key,
  company_id uuid references companies(id) on delete cascade,
  pay int check (pay between 1 and 5), treat int check (treat between 1 and 5),
  hours int check (hours between 1 and 5), contract int check (contract between 1 and 5),
  text text not null check (char_length(text) between 15 and 2000),
  has_proof boolean default false,
  status text not null default 'pending' check (status in ('pending','approved','rejected')),
  created_at timestamptz default now());
alter table companies enable row level security;
alter table reviews enable row level security;
create policy "قراءة المقبول" on companies for select using (approved);
create policy "إضافة بانتظار الموافقة" on companies for insert with check (approved = false);
create policy "قراءة المقبول" on reviews for select using (status = 'approved');
create policy "إضافة بانتظار الموافقة" on reviews for insert with check (status = 'pending');
-- الموافقة: من Table Editor غيّر approved إلى true أو status إلى approved
