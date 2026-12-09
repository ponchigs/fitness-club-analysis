CREATE TABLE clients (
    client_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    age INTEGER,
    gender VARCHAR(20),
    registration_date DATE
);

CREATE TABLE trainers (
    trainer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    specialization VARCHAR(100),
    experience_years INTEGER
);

CREATE TABLE visits (
    visit_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES clients(client_id),
    trainer_id INTEGER REFERENCES trainers(trainer_id),
    visit_date DATE,
    price NUMERIC(10, 2)
);