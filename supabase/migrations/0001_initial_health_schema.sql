-- HELP WHEN SICK: initial schema
-- Apply only to a fresh Supabase project after reviewing the migration.
-- All patient-owned tables enable RLS and default to owner-only access.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  phone_e164 text,
  preferred_language text not null default 'bn' check (preferred_language in ('bn','en')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.family_members (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  display_name text not null,
  relationship text,
  date_of_birth date,
  created_at timestamptz not null default now()
);

create table if not exists public.medicines (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  family_member_id uuid references public.family_members(id) on delete set null,
  medicine_name text not null,
  strength text,
  form text,
  instructions text,
  start_date date,
  end_date date,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.medication_logs (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  medicine_id uuid not null references public.medicines(id) on delete cascade,
  scheduled_at timestamptz not null,
  status text not null check (status in ('taken','skipped','missed')),
  recorded_at timestamptz not null default now(),
  note text
);

create table if not exists public.health_records (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  family_member_id uuid references public.family_members(id) on delete set null,
  title text not null,
  record_type text not null check (record_type in ('prescription','lab_report','imaging','visit_note','other')),
  storage_path text not null,
  record_date date,
  created_at timestamptz not null default now()
);

create table if not exists public.followups (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  family_member_id uuid references public.family_members(id) on delete set null,
  title text not null,
  due_at timestamptz,
  notes text,
  completed_at timestamptz,
  created_at timestamptz not null default now()
);

create table if not exists public.emergency_medical_ids (
  owner_id uuid primary key references auth.users(id) on delete cascade,
  emergency_contact_name text,
  emergency_contact_phone text,
  blood_group text check (blood_group is null or blood_group in ('A+','A-','B+','B-','AB+','AB-','O+','O-','unknown')),
  allergies text,
  critical_notes text,
  updated_at timestamptz not null default now()
);

create table if not exists public.vaccinations (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  family_member_id uuid references public.family_members(id) on delete set null,
  vaccine_name text not null,
  administered_on date,
  next_due_on date,
  notes text,
  created_at timestamptz not null default now()
);

create index if not exists family_members_owner_idx on public.family_members(owner_id);
create index if not exists medicines_owner_active_idx on public.medicines(owner_id, active);
create index if not exists medication_logs_owner_scheduled_idx on public.medication_logs(owner_id, scheduled_at desc);
create index if not exists health_records_owner_date_idx on public.health_records(owner_id, record_date desc);
create index if not exists followups_owner_due_idx on public.followups(owner_id, due_at);
create index if not exists vaccinations_owner_due_idx on public.vaccinations(owner_id, next_due_on);

alter table public.profiles enable row level security;
alter table public.family_members enable row level security;
alter table public.medicines enable row level security;
alter table public.medication_logs enable row level security;
alter table public.health_records enable row level security;
alter table public.followups enable row level security;
alter table public.emergency_medical_ids enable row level security;
alter table public.vaccinations enable row level security;

create policy "profiles_select_own" on public.profiles for select to authenticated using (id = (select auth.uid()));
create policy "profiles_insert_own" on public.profiles for insert to authenticated with check (id = (select auth.uid()));
create policy "profiles_update_own" on public.profiles for update to authenticated using (id = (select auth.uid())) with check (id = (select auth.uid()));

create policy "family_members_owner_all" on public.family_members for all to authenticated using (owner_id = (select auth.uid())) with check (owner_id = (select auth.uid()));
create policy "medicines_owner_all" on public.medicines for all to authenticated using (owner_id = (select auth.uid())) with check (owner_id = (select auth.uid()));
create policy "medication_logs_owner_all" on public.medication_logs for all to authenticated using (owner_id = (select auth.uid())) with check (owner_id = (select auth.uid()));
create policy "health_records_owner_all" on public.health_records for all to authenticated using (owner_id = (select auth.uid())) with check (owner_id = (select auth.uid()));
create policy "followups_owner_all" on public.followups for all to authenticated using (owner_id = (select auth.uid())) with check (owner_id = (select auth.uid()));
create policy "emergency_medical_ids_owner_all" on public.emergency_medical_ids for all to authenticated using (owner_id = (select auth.uid())) with check (owner_id = (select auth.uid()));
create policy "vaccinations_owner_all" on public.vaccinations for all to authenticated using (owner_id = (select auth.uid())) with check (owner_id = (select auth.uid()));

-- Storage bucket and storage.objects policies will be added separately after
-- private bucket configuration is confirmed. Never make health-record files public.
