# Riftdle – Umzug von Supabase zu Neon (Vercel)

Riftdle nutzt jetzt statt Supabase eine eigene **Vercel Serverless API** (`api/riftdle.js`) mit **Neon Postgres** (`@neondatabase/serverless`). Die Datenbank wacht bei Besuch automatisch auf und wird nie dauerhaft abgeschaltet.

## Schritt-für-Schritt-Einrichtung (ca. 3 Minuten)

### 1. Neon-Datenbank direkt in Vercel anlegen
1. Öffne dein **Riftdle**-Projekt im [Vercel Dashboard](https://vercel.com/dashboard).
2. Gehe oben auf den Tab **Storage** → **Create Database** → **Neon (Serverless Postgres)**.
3. Wähle den kostenlosen Plan (Free) und verknüpfe die Datenbank mit dem **Riftdle**-Projekt.
   → Vercel trägt dadurch automatisch `DATABASE_URL` in den Environment Variables ein.

### 2. Tabellen in Neon anlegen
1. Öffne im Vercel-Projekt unter **Storage → deine Neon-DB** den **SQL Editor** (oder direkt in der Neon Console).
2. Kopiere den kompletten Inhalt von `schema.sql` hinein und klicke auf **Run**.

### 3. `player_pool` befüllen (Supabase-Export oder Winter-Split-Roster)
- **Aus Supabase kopieren:** Falls du `player_pool` als CSV/SQL aus Supabase exportierst, kannst du die Zeilen direkt über den Neon-Tabellen-Import oder per `INSERT INTO player_pool (player_name, league, team, role, nationality, birth_year, major, active) VALUES ...` einfügen.
- **Winter Split aktualisieren:** Du kannst Spieler später jederzeit direkt im Neon Table Editor bearbeiten oder über `active = false` aus dem Pool nehmen, ohne den Code neu zu deployen.

### 4. Neu deployen
- Sobald du den aktualisierten Ordner (`index.html`, `package.json`, `api/riftdle.js`) zu deinem GitHub-Repo pushst oder mit `npx vercel --prod` deployst, installiert Vercel automatisch `@neondatabase/serverless` und `riftdle.net` läuft wieder live!
