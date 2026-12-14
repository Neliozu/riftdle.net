-- ============================================================================
-- Riftdle – Neon Postgres Schema
-- Einmalig im Neon SQL Editor ausführen (danach player_pool befüllen / importieren)
-- ============================================================================

-- 1. Spieler-Pool (kompatibel mit dem bisherigen Supabase-Tabellenschema)
CREATE TABLE IF NOT EXISTS player_pool (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  player_name TEXT NOT NULL UNIQUE,
  league TEXT NOT NULL,
  team TEXT NOT NULL DEFAULT '?',
  role TEXT NOT NULL DEFAULT '?',
  nationality TEXT NOT NULL DEFAULT '?',
  birth_year SMALLINT NOT NULL DEFAULT 0,
  major BOOLEAN NOT NULL DEFAULT FALSE,
  active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE INDEX IF NOT EXISTS idx_player_pool_active_league
  ON player_pool (league)
  WHERE active = TRUE;

-- 2. Tägliches Rätsel (ein Spieler pro Datum für alle Nutzer weltweit)
CREATE TABLE IF NOT EXISTS daily_puzzles (
  puzzle_date DATE PRIMARY KEY,
  player_name TEXT NOT NULL REFERENCES player_pool(player_name) ON UPDATE CASCADE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3. Tagesergebnisse pro Gerät (verhindert doppeltes Spielen am selben Tag)
CREATE TABLE IF NOT EXISTS daily_results (
  device_id TEXT NOT NULL,
  puzzle_date DATE NOT NULL,
  won BOOLEAN NOT NULL,
  guess_count SMALLINT NOT NULL CHECK (guess_count BETWEEN 1 AND 8),
  guesses TEXT[],
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (device_id, puzzle_date)
);

-- 4. Persönliche Statistiken pro Gerät
CREATE TABLE IF NOT EXISTS player_stats (
  device_id TEXT PRIMARY KEY,
  total_played INTEGER NOT NULL DEFAULT 0,
  total_wins INTEGER NOT NULL DEFAULT 0,
  current_streak INTEGER NOT NULL DEFAULT 0,
  max_streak INTEGER NOT NULL DEFAULT 0,
  wins_in_1 INTEGER NOT NULL DEFAULT 0,
  wins_in_2 INTEGER NOT NULL DEFAULT 0,
  wins_in_3 INTEGER NOT NULL DEFAULT 0,
  wins_in_4 INTEGER NOT NULL DEFAULT 0,
  wins_in_5 INTEGER NOT NULL DEFAULT 0,
  wins_in_6 INTEGER NOT NULL DEFAULT 0,
  wins_in_7 INTEGER NOT NULL DEFAULT 0,
  wins_in_8 INTEGER NOT NULL DEFAULT 0,
  last_daily_date DATE,
  last_daily_won BOOLEAN,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
