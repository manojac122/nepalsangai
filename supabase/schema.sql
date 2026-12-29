-- NepalSangai Supabase starter schema
-- Run this in Supabase SQL Editor. Never put the service_role key in frontend code.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text unique,
  display_name text not null default 'नेपालसँगै सदस्य',
  avatar_url text,
  cover_url text,
  bio text not null default '',
  location text,
  interests text[] not null default '{}',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  author_id uuid not null references public.profiles(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 5000),
  media_url text,
  post_type text not null default 'text' check (post_type in ('text','photo','question','event')),
  visibility text not null default 'public' check (visibility in ('public','community','private')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.comments (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  author_id uuid not null references public.profiles(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 2000),
  created_at timestamptz not null default now()
);

create table if not exists public.reactions (
  id uuid primary key default gen_random_uuid(),
  post_id uuid not null references public.posts(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  reaction text not null check (reaction in ('like','love','haha','wow','sad','support','celebrate')),
  created_at timestamptz not null default now(),
  unique(post_id, user_id)
);

create table if not exists public.communities (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  description text not null default '',
  category text not null default 'general',
  region text,
  created_by uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now()
);

create table if not exists public.community_members (
  community_id uuid not null references public.communities(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  role text not null default 'member' check (role in ('member','moderator','admin')),
  joined_at timestamptz not null default now(),
  primary key (community_id, user_id)
);

create table if not exists public.follows (
  follower_id uuid not null references public.profiles(id) on delete cascade,
  following_id uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (follower_id, following_id),
  check (follower_id <> following_id)
);

create table if not exists public.reports (
  id uuid primary key default gen_random_uuid(),
  reporter_id uuid not null references public.profiles(id) on delete cascade,
  post_id uuid references public.posts(id) on delete cascade,
  comment_id uuid references public.comments(id) on delete cascade,
  reason text not null,
  details text,
  status text not null default 'open' check (status in ('open','reviewing','resolved','dismissed')),
  created_at timestamptz not null default now(),
  check (post_id is not null or comment_id is not null)
);

create index if not exists posts_created_at_idx on public.posts(created_at desc);
create index if not exists posts_author_idx on public.posts(author_id);
create index if not exists comments_post_idx on public.comments(post_id, created_at);
create index if not exists reactions_post_idx on public.reactions(post_id);
create index if not exists community_members_user_idx on public.community_members(user_id);
create index if not exists follows_following_idx on public.follows(following_id);

-- Create a profile automatically when a person signs up.
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public
as $$
begin
  insert into public.profiles (id, username, display_name)
  values (
    new.id,
    coalesce(new.raw_user_meta_data->>'username', 'member_' || substr(new.id::text, 1, 8)),
    coalesce(new.raw_user_meta_data->>'display_name', split_part(new.email, '@', 1), 'नेपालसँगै सदस्य')
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute procedure public.handle_new_user();

-- Enable row-level security on every user-facing table.
alter table public.profiles enable row level security;
alter table public.posts enable row level security;
alter table public.comments enable row level security;
alter table public.reactions enable row level security;
alter table public.communities enable row level security;
alter table public.community_members enable row level security;
alter table public.follows enable row level security;
alter table public.reports enable row level security;

-- Public profiles and public posts can be read by guests.
create policy "Profiles are publicly readable" on public.profiles for select using (true);
create policy "Users create their own profile" on public.profiles for insert with check (auth.uid() = id);
create policy "Users update their own profile" on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);

create policy "Public posts are readable" on public.posts for select using (visibility = 'public' or author_id = auth.uid());
create policy "Signed-in users create posts" on public.posts for insert with check (auth.uid() = author_id);
create policy "Authors update their posts" on public.posts for update using (auth.uid() = author_id) with check (auth.uid() = author_id);
create policy "Authors delete their posts" on public.posts for delete using (auth.uid() = author_id);

create policy "Comments readable with public posts" on public.comments for select using (
  exists (select 1 from public.posts p where p.id = post_id and (p.visibility = 'public' or p.author_id = auth.uid()))
);
create policy "Signed-in users comment on visible posts" on public.comments for insert with check (
  auth.uid() = author_id and exists (
    select 1 from public.posts p
    where p.id = post_id and (p.visibility = 'public' or p.author_id = auth.uid())
  )
);
create policy "Authors delete own comments" on public.comments for delete using (auth.uid() = author_id);

create policy "Reactions readable" on public.reactions for select using (true);
create policy "Users react as themselves" on public.reactions for insert with check (auth.uid() = user_id);
create policy "Users change their own reaction" on public.reactions for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users remove their own reaction" on public.reactions for delete using (auth.uid() = user_id);

create policy "Communities readable" on public.communities for select using (true);
create policy "Signed-in users create communities" on public.communities for insert with check (auth.uid() = created_by);
create policy "Memberships readable" on public.community_members for select using (true);
create policy "Users join as members" on public.community_members for insert with check (auth.uid() = user_id and role = 'member');
create policy "Users leave themselves" on public.community_members for delete using (auth.uid() = user_id);

create policy "Follows readable" on public.follows for select using (true);
create policy "Users follow as themselves" on public.follows for insert with check (auth.uid() = follower_id);
create policy "Users unfollow themselves" on public.follows for delete using (auth.uid() = follower_id);

create policy "Users submit their own reports" on public.reports for insert with check (auth.uid() = reporter_id);
create policy "Users see their own reports" on public.reports for select using (auth.uid() = reporter_id);

-- Storage: create two public buckets in Supabase Storage named:
-- profile-media (avatars/covers) and post-media (post images).
-- Apply authenticated upload policies scoped to auth.uid() folder paths.
