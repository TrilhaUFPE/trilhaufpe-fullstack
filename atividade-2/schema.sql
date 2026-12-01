-- Atividade 2 · Parte 1: crie as três tabelas.
--
-- Escreva aqui um CREATE TABLE para cada tabela: events, users e registrations.
CREATE TABLE events (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    date TEXT NOT NULL,
    capacity INTEGER NOT NULL CHECK (capacity > 0)
);

CREATE TABLE users (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL 
);

CREATE TABLE registrations (
    id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    event_id INTEGER NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (event_id) REFERENCES events(id),
    UNIQUE (user_id, event_id)

);
-- Os nomes de tabela e de coluna precisam bater com os do dados.sql.
-- Leia o atividade-2/README.md para ver as regras que cada tabela precisa garantir.

