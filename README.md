# NepalSangai — नेपालसँगै

**Nepal-first community network connecting people, local stories, interests and communities across Nepal and the Nepali diaspora.**

> नेपालसँगै — नेपालको आवाज, संसारसँगै।

## About this project

NepalSangai is an early-stage social community concept—not a copy of a single existing social network. It combines a Nepali-first public discovery feed, interest- and place-based communities, member profiles, multiple expressive reactions, and guest-friendly browsing.

**Suggested GitHub repository description**

`A Nepali-first community network for local stories, people, interests and communities across Nepal and beyond.`

**Suggested GitHub topics**

`nepalsangai`, `nepal`, `community-platform`, `social-network`, `nepali-language`, `multilingual`, `nepal-diaspora`, `community-discovery`, `supabase`, `github-pages`, `vanilla-javascript`

## Current frontend

- Nepali default interface with English, Hindi, Maithili, Bhojpuri, Bengali, Chinese, Spanish, Arabic and French options.
- Responsive desktop and mobile layouts.
- Guest-first browsing.
- Profile editor preview with display name, avatar URL, location and bio.
- Personal-post view for posts created in the current browser.
- Multiple reaction choices: Like, Love, Haha, Wow, Sad, Support and Celebrate.
- Post creation, comments, search, saved-post filter, sorting, sharing and dark mode.
- Browser localStorage persistence for the prototype.

## Backend foundation

The `supabase/` folder contains a starter PostgreSQL schema for Supabase:

- Profiles with avatar, cover, bio, location and interests.
- Posts, comments and one reaction per user per post.
- Communities and memberships.
- Follows and user-submitted reports.
- Row Level Security policies and automatic profile creation on sign-up.

See [Supabase setup guide](supabase/README.md) and [database schema](supabase/schema.sql).

**Important:** the frontend is still a static prototype. The profile editor and reactions currently save in the visitor's browser only. The Supabase schema is a backend foundation, not a connected or deployed backend. Shared multi-user accounts, posts, reactions, image uploads and moderation will work only after creating a Supabase project, running the schema, configuring Storage and completing the frontend client integration.

## Product principles

1. Browse public content without being forced to register.
2. Require a verified account for publishing, reacting, commenting, following and community membership.
3. Make profiles and communities useful—not just follower counts.
4. Build for Nepali language, local identity, regional discovery and diaspora connections.
5. Protect members through privacy controls, reporting, moderation and transparent community rules.

## Run locally

Open `index.html` in a modern browser. No build step is required for the current preview.

## Publish with GitHub Pages

1. Open repository **Settings → Pages**.
2. Choose **Deploy from a branch**.
3. Select branch **main** and folder **/(root)**.
4. Save and wait for deployment.

GitHub Pages hosts the static frontend only. It does not run the database or backend server.

## Maintainer

[Manoj Acharya](https://github.com/manojac122)

## License

No explicit repository license is declared. Reuse and redistribution are not automatically permitted unless a license is added.
