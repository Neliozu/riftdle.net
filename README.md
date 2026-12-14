# Riftdle — Guess the LoL Pro

Live game: **[riftdle.net](https://riftdle.net)**

A Wordle-inspired browser guessing game for League of Legends esports fans. Guess the hidden pro player from the major leagues (**LCK, LPL, LEC, LCS**) in up to 8 tries using color-coded feedback across 6 attributes: **Team, League, Role, Nationality, Birth Year (±3 years hint), and Major Titles**.

## Features

- **Shared Daily Puzzle:** Every player worldwide gets the same pro each day (with a 30-day no-repeat window), stored and synchronized server-side in Neon Postgres.
- **Free Play Mode:** Unlimited random rounds with selectable league filters (LCK, LPL, LEC, LCS).
- **Persistent Stats & Guess History:** Tracks games played, win rate, current/best streak, guess distribution, and daily guess replay via device ID.
- **2027 Winter Split Roster:** Updated player database (`seed_2027_full.sql`) maintained directly in PostgreSQL.

## Tech Stack

- **Frontend:** Vanilla HTML, CSS, JavaScript (`index.html`) — zero build step
- **Backend API:** Vercel Serverless Function (`api/riftdle.js`)
- **Database:** [Neon Postgres](https://neon.tech) (`@neondatabase/serverless`) — migrated from Supabase in Dec 2026

## Project Structure

```text
├── index.html            # Game UI, client logic, stats modal & share sheet
├── api/
│   └── riftdle.js        # Vercel Serverless API (players, daily puzzle, stats, guess persistence)
├── schema.sql            # PostgreSQL schema (player_pool, daily_puzzles, daily_results, stats)
├── seed_2027_full.sql    # 2027 Winter Split pro roster seed
├── NEON_MIGRATION.md     # Notes on migrating from Supabase to Neon Postgres + Vercel
└── package.json          # Dependencies (@neondatabase/serverless)
```

## Setup & Deployment

1. Create a PostgreSQL database (e.g. on Neon) and run `schema.sql` followed by `seed_2027_full.sql`.
2. Configure the `DATABASE_URL` environment variable in Vercel (or locally in `.env.local`, which is gitignored).
3. Deploy to Vercel (automatic on push to `main`).

> **Security note:** Database credentials are stored exclusively in Vercel Environment Variables (`DATABASE_URL`) and are never committed to this repository.
