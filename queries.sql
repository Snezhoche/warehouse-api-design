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
SELECT material.id, material.name, category.name, unit.name
FROM material
JOIN category ON material.category_id = category.id
JOIN unit ON material.unit_id = unit.id;

-- 4. АГРЕГАЦИЯ (ГРУППИРОВКА)
-- Посчитать сколько материалов в каждой категории, для того чтобы понять какая категория самая большая
SELECT 
  category.name,
  COUNT(material.id) AS material_count
FROM material
JOIN category ON material.category_id = category.id
GROUP BY c.name
ORDER BY material_count DESC;


