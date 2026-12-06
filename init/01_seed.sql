-- init/01_seed.sql
-- Выполняется автоматически при первом старте контейнера PostgreSQL с пустым volume

CREATE TABLE IF NOT EXISTS items (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
);

INSERT INTO items (name) VALUES
    ('first item'),
    ('second item');