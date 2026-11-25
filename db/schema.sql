DROP TABLE IF EXISTS episode_tracks, tracks, episodes, djs;

CREATE TABLE djs(
    id              SERIAL PRIMARY KEY,
    username        TEXT UNIQUE NOT NULL,
    password_hash   TEXT NOT NULL,
    dj_name         TEXT NOT NULL,
    show_name       TEXT NOT NULL,
    show_slug       TEXT UNIQUE NOT NULL,
    description     TEXT
);

CREATE TABLE episodes(
    id              SERIAL PRIMARY KEY,
    dj_id           INT NOT NULL REFERENCES djs(id) ON DELETE CASCADE,
    air_date        DATE NOT NULL,
    title           TEXT,
    spotify_url     TEXT,
    notes           TEXT,
    created_at      TIMESTAMPTZ DEFAULT now(),
    updated_at      TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE tracks (
  id          SERIAL PRIMARY KEY,
  spotify_id  TEXT UNIQUE,           
  title       TEXT NOT NULL,
  artist      TEXT NOT NULL,           
  album       TEXT,
  duration_ms INT,
  cover_url   TEXT
);

CREATE TABLE episode_tracks (
  episode_id INT REFERENCES episodes(id) ON DELETE CASCADE,
  position   INT NOT NULL,
  track_id   INT REFERENCES tracks(id) NOT NULL,
  PRIMARY KEY (episode_id, position)
);