-- \i  C:/Users/user/Desktop/6-month/2-lesson/homework.sql

CREATE DATABASE melodia;

\c melodia;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100),
    password VARCHAR(100),
    avatar_url VARCHAR(100),
    role VARCHAR(20) DEFAULT 'user',
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE artists (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    bio TEXT,
    photo_url VARCHAR(200),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE albums (
    id SERIAL PRIMARY KEY,
    artist_id INTEGER NOT NULL,
    title VARCHAR(50),
    cover_url VARCHAR(100),
    release_date  DATE,
    created_at TIMESTAMP DEFAULT NOW(),
    CONSTRAINT fk_albums_artist
        FOREIGN KEY (artist_id) REFERENCES artists(id)
        ON DELETE CASCADE
);

CREATE TABLE songs (
    id SERIAL PRIMARY KEY,
    album_id INTEGER,
    artist_id INTEGER NOT NULL,
    title VARCHAR(100),
    duration INTEGER,
    audio_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT NOW(),
    CONSTRAINT fk_songs_album
        FOREIGN KEY (album_id) REFERENCES albums(id)
        ON DELETE SET NULL,
    CONSTRAINT fk_songs_artist
        FOREIGN KEY (artist_id) REFERENCES artists(id)
        ON DELETE CASCADE
);

CREATE TABLE playlists (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    name VARCHAR(100),
    cover_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT NOW(),
    CONSTRAINT fk_playlists_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE
);

CREATE TABLE playlist_songs (
    id SERIAL PRIMARY KEY,
    playlist_id INTEGER NOT NULL,
    song_id INTEGER NOT NULL,
    added_at TIMESTAMP DEFAULT NOW(),
    CONSTRAINT fk_playlists_songs_playlist
        FOREIGN KEY (playlist_id) REFERENCES playlists(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_playlist_songs_song
        FOREIGN KEY (song_id) REFERENCES songs(id)
        ON DELETE CASCADE
);

CREATE TABLE likes(
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    song_id INTEGER NOT NULL,
    created_at TIMESTAMP DEFAULT NOW(),
    CONSTRAINT fk_likes_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_likes_songs
        FOREIGN KEY (song_id) REFERENCES songs(id)
        ON DELETE CASCADE,
    UNIQUE (user_id, song_id)
);

CREATE TABLE history(
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    song_id INTEGER NOT NULL,
    played_at TIMESTAMP DEFAULT NOW(),
    CONSTRAINT fk_history_user
        FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_history_song
        FOREIGN KEY (song_id) REFERENCES songs(id)
        ON DELETE CASCADE
)
