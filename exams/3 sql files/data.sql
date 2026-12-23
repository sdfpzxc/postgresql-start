SET search_path TO nursery, pg_catalog;

-- Виды
INSERT INTO species (name) VALUES ('собака'), ('кошка');

-- Породы
INSERT INTO breed (name, species) VALUES
    ('лабрадор', 'собака'),
    ('овчарка', 'собака'),
    ('британская', 'кошка');

-- Владельцы
INSERT INTO owner (owner_id, last_name, first_name, patronymic, phone, email, address) VALUES
    ('O-001', 'Иванов', 'Иван', 'Иванович', '+7-999-111-22-33', 'ivanov@mail.ru', 'ул. Ленина, 1'),
    ('O-002', 'Петрова', 'Анна', NULL, '+7-999-444-55-66', 'petrova@mail.ru', NULL),
    ('O-003', 'Сидоров', 'Олег', NULL, '+7-999-777-88-99', 'sidorov@mail.ru', 'ул. Мира, 5');

-- Ветеринары
INSERT INTO veterinarian (staff_number, last_name, first_name, patronymic, specialization) VALUES
    ('V-001', 'Сидоров', 'Пётр', 'Петрович', 'хирург'),
    ('V-002', 'Козлова', 'Мария', NULL, 'терапевт');

-- Питомцы
INSERT INTO pet (chip_number, nickname, birth_date, sex, status, owner_id, species, breed) VALUES
    ('CHIP-001', 'Рекс', '2020-05-10', 'самец', 'активен', 'O-001', 'собака', 'лабрадор'),
    ('CHIP-002', 'Мурка', '2022-03-15', 'самка', 'активен', 'O-002', 'кошка', 'британская'),
    ('CHIP-003', 'Барсик', '2023-07-01', 'самец', 'активен', 'O-002', 'кошка', 'британская'),
    ('CHIP-004', 'Шарик', '2021-11-20', 'самец', 'неактивен', 'O-003', 'собака', 'овчарка');

-- Прививки (даты не раньше даты рождения)
INSERT INTO vaccination (pet_id, vet_number, vacc_date, drug, status) VALUES
    (1, 'V-001', '2024-01-10', 'Вакцина А', 'выполнена'),
    (2, 'V-002', '2024-02-15', 'Вакцина Б', 'выполнена'),
    (2, 'V-002', '2024-08-15', 'Вакцина В', 'запланирована'),
    (3, 'V-002', '2024-05-20', 'Вакцина А', 'выполнена');

-- Осмотры
INSERT INTO examination (pet_id, vet_number, exam_date, diagnosis, prescription) VALUES
    (1, 'V-001', '2024-03-01', 'Здоров', NULL),
    (2, 'V-002', '2024-03-05', 'Простуда', 'Покой 3 дня'),
    (3, 'V-002', '2024-06-10', 'Аллергия', 'Сменить корм');