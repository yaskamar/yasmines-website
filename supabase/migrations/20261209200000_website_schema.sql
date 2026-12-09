-- Yasmine's Website: schema
-- 1. Editable site content: public can read; edit in the Supabase dashboard (Table Editor).
-- 2. Contact messages: public can only insert; only the owner reads them in the dashboard.
-- 3. Page views: public can only insert anonymous section views; no personal data.

-- Icons available in the page's SVG sprite (index.html, <symbol id="i-*">)
create domain public.site_icon as text check (value in (
  'tilapia','wheat','sprout','drop','cycle','bank','cpu','factory',
  'users','target','shield','heart','scale','compass','microscope','award'
));
-- g = green icon, w = teal ("water") icon
create domain public.icon_tone as text default 'g' check (value in ('g','w'));

-- ---------- Editable content ----------

create table public.site_text (
  key   text primary key,
  value text not null,
  note  text
);
comment on table public.site_text is 'Single pieces of page text (headings, paragraphs). Edit "value"; do not rename "key".';

create table public.site_beliefs (
  id       uuid primary key default gen_random_uuid(),
  position int  not null,
  quote    text not null,
  visible  boolean not null default true
);
comment on table public.site_beliefs is '"What I believe" quotes, shown in position order.';

create table public.site_built (
  id       uuid primary key default gen_random_uuid(),
  position int  not null,
  icon     public.site_icon not null,
  tone     public.icon_tone not null default 'g',
  title    text not null,
  body     text not null,
  visible  boolean not null default true
);
comment on table public.site_built is '"What I''ve built and led" cards.';

create table public.site_recognition (
  id          uuid primary key default gen_random_uuid(),
  position    int  not null,
  year        text not null,
  description text not null,
  visible     boolean not null default true
);
comment on table public.site_recognition is 'Recognition list under "Built and led".';

create table public.site_now (
  id        uuid primary key default gen_random_uuid(),
  position  int  not null,
  icon      public.site_icon not null,
  tone      public.icon_tone not null default 'g',
  title     text not null,
  body      text not null,
  link_text text,
  link_href text check (link_href is null or link_href ~ '^(https://|mailto:)'),
  visible   boolean not null default true
);
comment on table public.site_now is '"What I''m building now" cards. Links must start with https:// or mailto:.';

create table public.site_boards (
  id       uuid primary key default gen_random_uuid(),
  position int  not null,
  icon     public.site_icon not null,
  tone     public.icon_tone not null default 'g',
  name     text not null,
  role     text not null,
  body     text not null,
  visible  boolean not null default true
);
comment on table public.site_boards is '"Boards and advisory" entries.';

create table public.site_values (
  id        uuid primary key default gen_random_uuid(),
  position  int  not null,
  icon      public.site_icon not null,
  tone      public.icon_tone not null default 'g',
  title     text not null,
  body      text not null,
  highlight boolean not null default false,
  visible   boolean not null default true
);
comment on table public.site_values is '"What I stand for" values. highlight = teal top border.';

-- ---------- Contact messages ----------

create table public.contact_messages (
  id         uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  name       text not null check (char_length(btrim(name)) between 1 and 200),
  email      text not null check (char_length(email) <= 320 and email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  message    text not null check (char_length(btrim(message)) between 1 and 5000),
  handled    boolean not null default false
);
comment on table public.contact_messages is 'Messages from the "Let''s talk" form. Tick "handled" once replied.';
create index contact_messages_created_at_idx on public.contact_messages (created_at desc);

-- ---------- Page views ----------

create table public.page_views (
  id         uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  viewed_on  date not null default current_date,
  section    text not null check (section in ('page','hero','about','beliefs','built','now','boards','values','contact'))
);
comment on table public.page_views is 'Anonymous views: "page" = a page load, other values = a section scrolled into view. No personal data.';
create index page_views_viewed_on_idx on public.page_views (viewed_on, section);

create view public.page_views_daily
with (security_invoker = true) as
select viewed_on, section, count(*)::int as views
from public.page_views
group by viewed_on, section;
comment on view public.page_views_daily is 'Views per section per day. Read in the dashboard SQL editor or Table Editor.';

-- ---------- Access ----------

alter table public.site_text        enable row level security;
alter table public.site_beliefs     enable row level security;
alter table public.site_built       enable row level security;
alter table public.site_recognition enable row level security;
alter table public.site_now         enable row level security;
alter table public.site_boards      enable row level security;
alter table public.site_values      enable row level security;
alter table public.contact_messages enable row level security;
alter table public.page_views       enable row level security;

-- Start from nothing for the public roles, then grant only what the site needs.
revoke all on public.site_text, public.site_beliefs, public.site_built, public.site_recognition,
  public.site_now, public.site_boards, public.site_values, public.contact_messages,
  public.page_views, public.page_views_daily from anon, authenticated;

grant select on public.site_text, public.site_beliefs, public.site_built, public.site_recognition,
  public.site_now, public.site_boards, public.site_values to anon, authenticated;

-- Visitors may only supply these columns; ids, timestamps and "handled" are set by the database.
grant insert (name, email, message) on public.contact_messages to anon, authenticated;
grant insert (section)              on public.page_views       to anon, authenticated;

create policy "Public can read site text"   on public.site_text        for select to anon, authenticated using (true);
create policy "Public can read beliefs"     on public.site_beliefs     for select to anon, authenticated using (visible);
create policy "Public can read built"       on public.site_built       for select to anon, authenticated using (visible);
create policy "Public can read recognition" on public.site_recognition for select to anon, authenticated using (visible);
create policy "Public can read now"         on public.site_now         for select to anon, authenticated using (visible);
create policy "Public can read boards"      on public.site_boards      for select to anon, authenticated using (visible);
create policy "Public can read values"      on public.site_values      for select to anon, authenticated using (visible);

create policy "Visitors can send a message" on public.contact_messages
  for insert to anon, authenticated with check (handled = false);
create policy "Visitors can record a view"  on public.page_views
  for insert to anon, authenticated with check (viewed_on = current_date);
