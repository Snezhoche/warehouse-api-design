-- Справочник категорий (например: "Крепеж", "Электрика")
CREATE TABLE category (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Справочник единиц измерения (например: "шт", "кг", "м")
CREATE TABLE unit (
    id SERIAL PRIMARY KEY,
    name VARCHAR(20) NOT NULL UNIQUE
);

-- Справочник материалов (основная таблица из твоего проекта)
CREATE TABLE material (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    category_id INT NOT NULL REFERENCES category(id),
    unit_id INT NOT NULL REFERENCES unit(id),
    min_balance NUMERIC(10, 2) NOT NULL DEFAULT 0,
    note VARCHAR(50)
);

INSERT INTO category (name) VALUES ('Крепеж'), ('Электрика'), ('Расходники');
INSERT INTO unit (name) VALUES ('шт'), ('кг'), ('м');
INSERT INTO material (name, category_id, unit_id, min_balance, note) 
VALUES 
('Гвозди 100мм', 1, 1, 50.0, 'Для стеллажей'),
('Гвозди 50мм', 1, 1, 100.0, NULL),
('Кабель ВВГ 3х2.5', 2, 3, 20.0, 'Медный'),
('Изолента синяя', 2, 1, 5.0, NULL),
('Перчатки х/б', 3, 1, 30.0, 'Размер M');
