import { neon } from "@neondatabase/serverless";

const DATE_RE = /^\d{4}-\d{2}-\d{2}$/;
const DEVICE_RE = /^[a-zA-Z0-9_-]{8,80}$/;

function getSql() {
  const url = process.env.DATABASE_URL || process.env.POSTGRES_URL;
  if (!url) {
    throw new Error("DATABASE_URL environment variable is not configured.");
  }
  return neon(url);
}

function sendJson(res, status, data, cacheControl = "no-store") {
  res.setHeader("Content-Type", "application/json; charset=utf-8");
  res.setHeader("Cache-Control", cacheControl);
  return res.status(status).json(data);
}

async function getOrCreateStats(sql, deviceId) {
  await sql`
    INSERT INTO player_stats (device_id)
    VALUES (${deviceId})
    ON CONFLICT (device_id) DO NOTHING
  `;
  const rows = await sql`
    SELECT
      device_id,
      total_played,
      total_wins,
      current_streak,
      max_streak,
      wins_in_1,
      wins_in_2,
      wins_in_3,
      wins_in_4,
      wins_in_5,
      wins_in_6,
      wins_in_7,
      wins_in_8,
      TO_CHAR(last_daily_date, 'YYYY-MM-DD') AS last_daily_date,
      last_daily_won
    FROM player_stats
    WHERE device_id = ${deviceId}
  `;
  return rows[0] || null;
}

let migrationPromise = null;
function ensureMigrations(sql) {
  if (!migrationPromise) {
    migrationPromise = (async () => {
      await sql`ALTER TABLE daily_results ADD COLUMN IF NOT EXISTS guesses TEXT[]`;
      await sql`UPDATE player_pool SET team = 'KRX' WHERE team = 'DRX'`;
    })().catch((err) => {
      migrationPromise = null;
      throw err;
    });
  }
  return migrationPromise;
}

export default async function handler(req, res) {
  let sql;
  try {
    sql = getSql();
  } catch (err) {
    console.error(err);
    return sendJson(res, 500, { error: "Database not configured" });
  }

  const action = String(req.query.action || "");

  try {
    await ensureMigrations(sql);
    // 1. Active players list
    if (req.method === "GET" && action === "players") {
      const players = await sql`
        SELECT player_name, league, team, role, nationality, birth_year, major, active
        FROM player_pool
        WHERE active = TRUE
        ORDER BY player_name ASC
      `;
      return sendJson(
        res,
        200,
        { players },
        "public, s-maxage=300, stale-while-revalidate=600"
      );
    }

    // 2. Get or deterministically pick today's daily puzzle
    if (req.method === "GET" && action === "daily") {
      const puzzleDate = String(req.query.date || "");
      if (!DATE_RE.test(puzzleDate)) {
        return sendJson(res, 400, { error: "Invalid date format (expected YYYY-MM-DD)" });
      }

      const existing = await sql`
        SELECT player_name
        FROM daily_puzzles
        WHERE puzzle_date = ${puzzleDate}::date
      `;
      if (existing.length > 0) {
        return sendJson(
          res,
          200,
          { player_name: existing[0].player_name },
          "public, s-maxage=300, stale-while-revalidate=600"
        );
      }

      // Prefer active players not used in the last 30 days
      let picked = await sql`
        SELECT p.player_name
        FROM player_pool p
        WHERE p.active = TRUE
          AND NOT EXISTS (
            SELECT 1
            FROM daily_puzzles d
            WHERE d.player_name = p.player_name
              AND d.puzzle_date >= (${puzzleDate}::date - INTERVAL '30 days')
          )
        ORDER BY RANDOM()
        LIMIT 1
      `;

      if (picked.length === 0) {
        picked = await sql`
          SELECT player_name
          FROM player_pool
          WHERE active = TRUE
          ORDER BY RANDOM()
          LIMIT 1
        `;
      }

      if (picked.length === 0) {
        return sendJson(res, 404, { error: "No active players in player_pool" });
      }

      await sql`
        INSERT INTO daily_puzzles (puzzle_date, player_name)
        VALUES (${puzzleDate}::date, ${picked[0].player_name})
        ON CONFLICT (puzzle_date) DO NOTHING
      `;

      const finalRow = await sql`
        SELECT player_name
        FROM daily_puzzles
        WHERE puzzle_date = ${puzzleDate}::date
      `;
      return sendJson(res, 200, { player_name: finalRow[0]?.player_name || null });
    }

    // 3. Check if device already played today's daily
    if (req.method === "GET" && action === "today-result") {
      const deviceId = String(req.query.device_id || "");
      const puzzleDate = String(req.query.date || "");
      if (!DEVICE_RE.test(deviceId) || !DATE_RE.test(puzzleDate)) {
        return sendJson(res, 400, { error: "Invalid device_id or date" });
      }

      const rows = await sql`
        SELECT device_id, won, guess_count, guesses
        FROM daily_results
        WHERE device_id = ${deviceId}
          AND puzzle_date = ${puzzleDate}::date
      `;
      return sendJson(res, 200, { result: rows[0] || null });
    }

    // 4. Get or initialize stats for device
    if (req.method === "GET" && action === "stats") {
      const deviceId = String(req.query.device_id || "");
      if (!DEVICE_RE.test(deviceId)) {
        return sendJson(res, 400, { error: "Invalid device_id" });
      }

      const stats = await getOrCreateStats(sql, deviceId);
      return sendJson(res, 200, { stats });
    }

    // 5. Submit daily result and update stats atomically (idempotent per day)
    if (req.method === "POST" && action === "submit-result") {
      const body = typeof req.body === "string" ? JSON.parse(req.body) : req.body || {};
      const deviceId = String(body.device_id || "");
      const puzzleDate = String(body.puzzle_date || "");
      const won = Boolean(body.won);
      const guessCount = Number(body.guess_count);
      const rawGuesses = Array.isArray(body.guesses)
        ? body.guesses
            .filter((g) => typeof g === "string" && g.trim().length > 0 && g.length <= 64)
            .slice(0, 8)
        : null;

      if (
        !DEVICE_RE.test(deviceId) ||
        !DATE_RE.test(puzzleDate) ||
        !Number.isInteger(guessCount) ||
        guessCount < 1 ||
        guessCount > 8
      ) {
        return sendJson(res, 400, { error: "Invalid submission payload" });
      }

      const inserted = await sql`
        INSERT INTO daily_results (device_id, puzzle_date, won, guess_count, guesses)
        VALUES (${deviceId}, ${puzzleDate}::date, ${won}, ${guessCount}, ${rawGuesses})
        ON CONFLICT (device_id, puzzle_date) DO NOTHING
        RETURNING device_id
      `;

      // Only update stats if this is the first submission for today
      if (inserted.length > 0) {
        await getOrCreateStats(sql, deviceId);
        const w1 = won && guessCount === 1 ? 1 : 0;
        const w2 = won && guessCount === 2 ? 1 : 0;
        const w3 = won && guessCount === 3 ? 1 : 0;
        const w4 = won && guessCount === 4 ? 1 : 0;
        const w5 = won && guessCount === 5 ? 1 : 0;
        const w6 = won && guessCount === 6 ? 1 : 0;
        const w7 = won && guessCount === 7 ? 1 : 0;
        const w8 = won && guessCount === 8 ? 1 : 0;

        await sql`
          UPDATE player_stats
          SET
            total_played = total_played + 1,
            total_wins = total_wins + ${won ? 1 : 0},
            current_streak = CASE
              WHEN ${won} = FALSE THEN 0
              WHEN last_daily_won = TRUE AND last_daily_date = (${puzzleDate}::date - INTERVAL '1 day')::date
                THEN current_streak + 1
              ELSE 1
            END,
            max_streak = GREATEST(
              max_streak,
              CASE
                WHEN ${won} = FALSE THEN 0
                WHEN last_daily_won = TRUE AND last_daily_date = (${puzzleDate}::date - INTERVAL '1 day')::date
                  THEN current_streak + 1
                ELSE 1
              END
            ),
            wins_in_1 = wins_in_1 + ${w1},
            wins_in_2 = wins_in_2 + ${w2},
            wins_in_3 = wins_in_3 + ${w3},
            wins_in_4 = wins_in_4 + ${w4},
            wins_in_5 = wins_in_5 + ${w5},
            wins_in_6 = wins_in_6 + ${w6},
            wins_in_7 = wins_in_7 + ${w7},
            wins_in_8 = wins_in_8 + ${w8},
            last_daily_date = ${puzzleDate}::date,
            last_daily_won = ${won},
            updated_at = NOW()
          WHERE device_id = ${deviceId}
        `;
      }

      const stats = await getOrCreateStats(sql, deviceId);
      return sendJson(res, 200, { stats });
    }

    return sendJson(res, 405, { error: "Unsupported method or action" });
  } catch (err) {
    console.error("Riftdle API error:", err);
    return sendJson(res, 500, { error: "Internal server error" });
  }
}
