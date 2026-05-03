create table leads (
  id uuid primary key default gen_random_uuid(),
  name text,
  phone text,
  email text,
  source text,
  service_needed text,
  property_address text,
  status text default 'new',
  lead_score int default 0,
  notes text,
  created_at timestamp default now()
);

create table tasks (
  id uuid primary key default gen_random_uuid(),
  title text,
  description text,
  status text default 'open',
  due_date date,
  related_lead uuid references leads(id),
  created_at timestamp default now()
);

create table deals (
  id uuid primary key default gen_random_uuid(),
  property_address text,
  deal_type text,
  asking_price numeric,
  arv numeric,
  repair_estimate numeric,
  status text default 'reviewing',
  notes text,
  created_at timestamp default now()
);

create table trade_journal (
  id uuid primary key default gen_random_uuid(),
  ticker text,
  direction text,
  setup_type text,
  entry_price numeric,
  exit_price numeric,
  contract_date text,
  grade text,
  rule_broken text,
  screenshot_url text,
  notes text,
  created_at timestamp default now()
);