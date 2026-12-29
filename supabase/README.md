# NepalSangai backend setup

The frontend is currently a static preview. This folder provides the first backend foundation; it does not become multi-user until a Supabase project is configured and the frontend integration is completed.

## Recommended stack

- Supabase Auth: email OTP / magic-link sign-in; guest browsing remains available.
- Supabase Postgres: profiles, posts, comments, reactions, communities, follows and reports.
- Supabase Storage: profile photos, cover photos and post images.
- Row Level Security: public reading with authenticated ownership checks for writes.

## Setup

1. Create a project at https://supabase.com.
2. Open **SQL Editor** and run `schema.sql`.
3. Create public Storage buckets named `profile-media` and `post-media`.
4. Configure authenticated upload policies so a user can only write under their own `auth.uid()` folder.
5. Copy `supabase-config.example.js` to the repository root as `supabase-config.js`; fill in the project URL and anon/publishable key.
6. Add `supabase-config.js` to `.gitignore` if you prefer not to commit project-specific values. The anon key is not a secret, but keep production security in RLS and Storage policies. Never use the service-role key in the browser.
7. Complete the frontend Supabase client integration before announcing public multi-user posting.

## Product decisions

- Guests can browse public posts and public profiles.
- Sign-in is required to publish, comment, react, follow, join a community, or report content.
- A profile contains avatar, cover, display name, username, bio, location and interests.
- One reaction per user per post; changing reaction replaces the previous one.
- Reaction types: Like, Love, Haha, Wow, Sad, Support and Celebrate.
- Reports are private to the reporter by default; a trusted moderation workflow/admin role still needs to be implemented before public launch.

## Security and launch checklist

- Configure CAPTCHA/rate limits for sign-up and content creation.
- Add moderation queue, block/mute controls and abuse escalation.
- Validate uploads (size, MIME type and ownership); consider image transformation.
- Add privacy policy, community guidelines, account deletion and data export.
- Add email verification and password recovery/OTP expiry settings.
- Test every RLS policy using two separate accounts and an unauthenticated browser.
- Add backups, monitoring and a clear contact channel.

Do not treat the starter schema as a complete production moderation or privacy system.
