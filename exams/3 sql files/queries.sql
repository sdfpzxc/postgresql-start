SET search_path TO nursery, pg_catalog;

-- Список питомцев по породам
SELECT p.nickname, p.birth_date, s.name AS species, b.name AS breed
FROM pet p
JOIN breed b ON b.species = p.species AND b.name = p.breed
JOIN species s ON s.name = b.species
WHERE p.status = 'активен'
ORDER BY s.name, b.name, p.nickname;

-- График прививок за период
SELECT p.nickname, v.vacc_date, v.drug, v.status, vet.last_name AS vet_name
FROM vaccination v
JOIN pet p ON p.pet_id = v.pet_id
JOIN veterinarian vet ON vet.staff_number = v.vet_number
WHERE v.vacc_date BETWEEN '2024-01-01' AND '2024-12-31'
ORDER BY v.vacc_date, p.nickname;

-- Питомцы одного владельца 
SELECT o.owner_id, o.last_name, p.nickname, p.status
FROM owner o
LEFT JOIN pet p ON p.owner_id = o.owner_id
ORDER BY o.owner_id, p.pet_id NULLS LAST;

-- История питомца прививки и осмотры
SELECT * FROM pet_history_view
ORDER BY pet_id, event_date;

-- Количество питомцев по видам 
SELECT s.name AS species, COUNT(p.pet_id) AS pets_count
FROM species s
LEFT JOIN breed b ON b.species = s.name
LEFT JOIN pet p ON p.species = b.species AND p.breed = b.name
GROUP BY s.name
ORDER BY s.name;

-- Владельцы, у которых 2 и более питомцев 
SELECT o.owner_id, o.last_name, COUNT(p.pet_id) AS pets_count
FROM owner o
JOIN pet p ON p.owner_id = o.owner_id
GROUP BY o.owner_id, o.last_name
HAVING COUNT(p.pet_id) >= 2
ORDER BY o.owner_id;

-- Питомцы, которым ещё не делали прививки 
SELECT p.pet_id, p.nickname
FROM pet p
LEFT JOIN vaccination v ON v.pet_id = p.pet_id
WHERE v.vaccination_id IS NULL
ORDER BY p.pet_id;

-- Количество прививок по ветеринарам
SELECT vet.last_name, vet.specialization, COUNT(v.vaccination_id) AS vaccinations_count
FROM veterinarian vet
LEFT JOIN vaccination v ON v.vet_number = vet.staff_number
GROUP BY vet.staff_number, vet.last_name, vet.specialization
ORDER BY vaccinations_count DESC, vet.last_name;

-- Питомцы с меткой возраста
SELECT nickname, birth_date,
       CASE WHEN birth_date < '2021-01-01' THEN 'взрослый' ELSE 'молодой' END AS age_band
FROM pet
WHERE status = 'активен'
ORDER BY birth_date;

-- Владельцы с заменой пустого отчества
SELECT owner_id, last_name, first_name,
       COALESCE(patronymic, 'нет') AS patronymic_or_none
FROM owner
WHERE patronymic IS NULL OR last_name LIKE 'И%'
ORDER BY owner_id;