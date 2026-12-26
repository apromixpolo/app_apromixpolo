-- apromixpolo: SQLite database
-- Dates: 'YYYY-MM-DD'. Date and time: 'YYYY-MM-DD HH:MM:SS'. Booleans: 1/0.
PRAGMA foreign_keys = ON;

CREATE TABLE routine (
  id                        INTEGER PRIMARY KEY,
  name                      TEXT    NOT NULL,
  reason            TEXT,
  priority                  INTEGER NOT NULL CHECK (priority BETWEEN 1 AND 3),
  weekdays                  TEXT    NOT NULL,          -- '1,3,5' (1 = Monday)
  time              TEXT,                   -- 'HH:MM'
  end_time          TEXT,                   -- 'HH:MM', end of the period (blocks distracting apps)
  minimum_version    TEXT,
  auto_start                INTEGER NOT NULL DEFAULT 0 CHECK (auto_start IN (0,1)),
  is_active                 INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0,1)),
  created_at                TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
  CHECK (auto_start = 0 OR time IS NOT NULL),
  CHECK (end_time IS NULL OR time IS NOT NULL)
);

CREATE TABLE subtask (
  id                        INTEGER PRIMARY KEY,
  routine_id                INTEGER NOT NULL REFERENCES routine(id) ON DELETE CASCADE,
  name                      TEXT    NOT NULL,
  position                  INTEGER NOT NULL
);

CREATE TABLE routine_log (
  id                        INTEGER PRIMARY KEY,
  routine_id                INTEGER NOT NULL REFERENCES routine(id),
  date                      TEXT    NOT NULL,
  status                    TEXT    NOT NULL DEFAULT 'pending'
            CHECK (status IN ('pending','done','minimum','missed')),
  emotion   TEXT,
  note      TEXT,
  UNIQUE (routine_id, date)
);

CREATE TABLE routine_log_subtask (
  routine_log_id            INTEGER NOT NULL REFERENCES routine_log(id) ON DELETE CASCADE,
  subtask_id                INTEGER NOT NULL REFERENCES subtask(id) ON DELETE CASCADE,
  completed                 INTEGER NOT NULL DEFAULT 0 CHECK (completed IN (0,1)),
  PRIMARY KEY (routine_log_id, subtask_id)
);

CREATE TABLE app (
  id                        INTEGER PRIMARY KEY,
  name                      TEXT    NOT NULL,
  package_name              TEXT    NOT NULL UNIQUE,      -- e.g. com.instagram.android
  is_blacklisted            INTEGER NOT NULL DEFAULT 0 CHECK (is_blacklisted IN (0,1))
);

CREATE TABLE routine_app (
  routine_id                INTEGER NOT NULL REFERENCES routine(id) ON DELETE CASCADE,
  app_id                    INTEGER NOT NULL REFERENCES app(id),
  classification            TEXT    NOT NULL CHECK (classification IN ('helps','distracts','exception')),
  PRIMARY KEY (routine_id, app_id)
);

CREATE TABLE focus_session (
  id                        INTEGER PRIMARY KEY,
  routine_id                INTEGER REFERENCES routine(id),   -- NULL = free session
  started_at                TEXT    NOT NULL,
  ended_at              TEXT,
  planned_minutes           INTEGER NOT NULL CHECK (planned_minutes > 0),
  actual_minutes            INTEGER CHECK (actual_minutes >= 0),
  status                    TEXT    NOT NULL DEFAULT 'in_progress'
                   CHECK (status IN ('in_progress','completed','interrupted'))
);

CREATE TABLE focus_session_app (
  session_id                INTEGER NOT NULL REFERENCES focus_session(id) ON DELETE CASCADE,
  app_id                    INTEGER NOT NULL REFERENCES app(id),
  PRIMARY KEY (session_id, app_id)
);

CREATE TABLE day (
  date                      TEXT    PRIMARY KEY,
  status                    TEXT    NOT NULL DEFAULT 'in_progress'
                     CHECK (status IN ('in_progress','done','pending_challenge',
                                       'recovered','lost','no_routines')),
  reward_hour_started_at    TEXT    -- NULL = not activated
);

CREATE TABLE challenge (
  id                        INTEGER PRIMARY KEY,
  title                     TEXT    NOT NULL,
  instruction               TEXT    NOT NULL,
  level                     INTEGER NOT NULL CHECK (level BETWEEN 1 AND 3)
);

CREATE TABLE challenge_assignment (
  id                        INTEGER PRIMARY KEY,
  challenge_id              INTEGER NOT NULL REFERENCES challenge(id),
  type                      TEXT    NOT NULL CHECK (type IN ('recover_streak','remove_from_blacklist')),
  day_date                  TEXT    REFERENCES day(date),
  routine_log_id            INTEGER REFERENCES routine_log(id),
  app_id                    INTEGER REFERENCES app(id),
  due_at  TEXT,
  reflection     TEXT,
  completed_at TEXT,
  status                    TEXT    NOT NULL DEFAULT 'pending'
                CHECK (status IN ('pending','completed','expired','cancelled')),
  CHECK (
    (type = 'recover_streak' AND day_date IS NOT NULL AND routine_log_id IS NOT NULL
       AND due_at IS NOT NULL AND app_id IS NULL)
    OR
    (type = 'remove_from_blacklist' AND app_id IS NOT NULL AND day_date IS NULL
       AND routine_log_id IS NULL AND due_at IS NULL)
  )
);

-- Only one streak challenge per day
CREATE UNIQUE INDEX ux_challenge_per_day ON challenge_assignment(day_date)
  WHERE type = 'recover_streak';

CREATE TABLE daily_usage (
  date                      TEXT    NOT NULL,
  app_id                    INTEGER NOT NULL REFERENCES app(id),
  minutes                   INTEGER NOT NULL CHECK (minutes >= 0),
  PRIMARY KEY (date, app_id)
);

CREATE TABLE setting (
  id                        INTEGER PRIMARY KEY CHECK (id = 1),
  daily_limit_minutes       INTEGER NOT NULL DEFAULT 45 CHECK (daily_limit_minutes IN (30,45,60,90)),
  small_notice_minutes      INTEGER NOT NULL DEFAULT 15,
  fullscreen_notice_minutes INTEGER NOT NULL DEFAULT 30,
  theme                     TEXT    NOT NULL DEFAULT 'dark' CHECK (theme IN ('dark','light')),
  personal_reason           TEXT,
  reminders_enabled         INTEGER NOT NULL DEFAULT 0 CHECK (reminders_enabled IN (0,1))
);

-- Seed data (UI texts in Spanish)
INSERT INTO setting (id) VALUES (1);

INSERT INTO challenge (title, instruction, level) VALUES
  ('Qué te lo impidió', 'Escribe qué te frenó y cómo lo harás más fácil.', 1),
  ('Aprende sobre hábitos', 'Lee sobre hábitos y anota una idea que aplicarás.', 2),
  ('Historia de constancia', 'Investiga una historia de constancia y decide qué cambiarás mañana.', 3);
