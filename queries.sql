-- 1. ВЫБОРКА С ФИЛЬТРАЦИЕЙ
-- Вывести материалы которые имеют минимаьный остаток больше 20

SELECT id, name, min_balance
FROM material
WHERE min_balance > 20;

-- 2. СОРТИРОВКА И ОГРАНИЧЕНИЯ
-- 3 материала с самым большим минимальным остатком

SELECT id, name, min_balance
FROM material
ORDER BY min_balance DESC 
LIMIT 3;

-- 3. JOIN (СВЯЗЬ ТАБЛИЦ)
-- Получить список материалов с названием их категорий и единиц измерения, для проверки правильности заполнения справочника
SELECT 
  material.id, 
  material.name AS material_name, 
  category.name AS category_name, 
  unit.name AS unit_name
FROM material
JOIN category ON material.category_id = category.id
JOIN unit ON material.unit_id = unit.id;

-- 4. АГРЕГАЦИЯ (ГРУППИРОВКА)
-- Посчитать сколько материалов в каждой категории, для того чтобы понять какая категория самая большая
SELECT 
  category.name,
  COUNT(material.id) AS material_count
FROM category
LEFT JOIN material ON material.category_id = category.id
GROUP BY category.name
ORDER BY material_count DESC;

-- 5. ПОИСК ДУБЛИКАТОВ (ПРОВЕРКА КАЧЕСТВА ДАННЫХ)
-- Проверить нет ли дубликатов названий материалов
SELECT name, COUNT(*) AS records
FROM material
GROUP BY name
HAVING COUNT(*) > 1;

-- 6. ПОИСК ПРОПУЩЕННЫХ ДАННЫХ
-- Найти материалы, у которых не указано примечание (note IS NULL), чтобы понять, насколько полно заполнены данные
SELECT id, name 
FROM material 
WHERE note IS NULL;

