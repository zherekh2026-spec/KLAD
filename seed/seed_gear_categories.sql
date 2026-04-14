-- ============================================================================
-- seed_gear_categories.sql
-- Seed-данные: иерархическое дерево категорий рыболовных снастей
-- Таблица: kladovaya.gear_categories
-- Поля: id (serial), parent_id, name, slug, spec_schema (JSONB)
--
-- Предполагается наличие колонок:
--   id            SERIAL PRIMARY KEY
--   parent_id     INTEGER NULL REFERENCES kladovaya.gear_categories(id)
--   name          TEXT NOT NULL
--   slug          TEXT NOT NULL UNIQUE
--   spec_schema   JSONB NOT NULL DEFAULT '{}'::jsonb
-- ============================================================================

BEGIN;

-- ----------------------------------------------------------------------------
-- 1. УДИЛИЩА (root)
-- ----------------------------------------------------------------------------
INSERT INTO kladovaya.gear_categories (parent_id, name, slug, spec_schema) VALUES
(NULL, 'Удилища', 'rods', '{
    "length_m":        {"type": "number",  "label": "Длина, м",        "min": 1.0, "max": 6.0},
    "power":           {"type": "string",  "label": "Тест, г",         "example": "10-30"},
    "action":          {"type": "enum",    "label": "Строй",           "values": ["Fast", "Medium-Fast", "Medium", "Slow"]},
    "sections":        {"type": "integer", "label": "Число секций"},
    "material":        {"type": "enum",    "label": "Материал",        "values": ["Carbon", "Fiberglass", "Composite"]},
    "handle":          {"type": "enum",    "label": "Рукоять",         "values": ["EVA", "Cork", "Hypalon"]}
}'::jsonb);

-- Подкатегории удилищ
INSERT INTO kladovaya.gear_categories (parent_id, name, slug, spec_schema) VALUES
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'rods'), 'Спиннинг',    'rods-spinning', '{
    "length_m":        {"type": "number",  "label": "Длина, м"},
    "test_g":          {"type": "range",   "label": "Тест, г",         "example": "5-25"},
    "action":          {"type": "enum",    "label": "Строй",           "values": ["XF","F","MF","M","S"]},
    "class":           {"type": "enum",    "label": "Класс",           "values": ["UL","L","ML","M","MH","H","XH"]},
    "reel_seat":       {"type": "string",  "label": "Катушкодержатель"}
}'::jsonb),
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'rods'), 'Фидер',       'rods-feeder', '{
    "length_m":        {"type": "number",  "label": "Длина, м"},
    "test_g":          {"type": "range",   "label": "Тест, г",         "example": "до 120"},
    "tips_count":      {"type": "integer", "label": "Кол-во вершинок"},
    "class":           {"type": "enum",    "label": "Класс",           "values": ["Picker","Light","Medium","Heavy","Extra-Heavy"]}
}'::jsonb),
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'rods'), 'Поплавочное', 'rods-float', '{
    "length_m":        {"type": "number",  "label": "Длина, м"},
    "type":            {"type": "enum",    "label": "Тип",             "values": ["Мах","Матч","Болонское","Штекер"]},
    "weight_g":        {"type": "number",  "label": "Вес, г"}
}'::jsonb),
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'rods'), 'Нахлыстовое', 'rods-fly', '{
    "length_ft":       {"type": "number",  "label": "Длина, футы"},
    "aftma_class":     {"type": "integer", "label": "Класс AFTMA",     "min": 0, "max": 14},
    "sections":        {"type": "integer", "label": "Число секций"},
    "action":          {"type": "enum",    "label": "Строй",           "values": ["Fast","Medium","Slow"]}
}'::jsonb),
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'rods'), 'Карповое',    'rods-carp', '{
    "length_ft":       {"type": "number",  "label": "Длина, футы"},
    "test_lb":         {"type": "number",  "label": "Тест, lb"},
    "sections":        {"type": "integer", "label": "Секции"},
    "purpose":         {"type": "enum",    "label": "Назначение",      "values": ["Ближняк","Универсал","Дальний заброс","Сподовое","Маркерное"]}
}'::jsonb);

-- ----------------------------------------------------------------------------
-- 2. КАТУШКИ (root)
-- ----------------------------------------------------------------------------
INSERT INTO kladovaya.gear_categories (parent_id, name, slug, spec_schema) VALUES
(NULL, 'Катушки', 'reels', '{
    "type":            {"type": "enum",    "label": "Тип",             "values": ["Безынерционная","Мультипликатор","Инерционная"]},
    "gear_ratio":      {"type": "string",  "label": "Передаточное число"},
    "bearings":        {"type": "integer", "label": "Подшипники"},
    "max_drag_kg":     {"type": "number",  "label": "Макс. фрикцион, кг"},
    "weight_g":        {"type": "integer", "label": "Вес, г"}
}'::jsonb);

INSERT INTO kladovaya.gear_categories (parent_id, name, slug, spec_schema) VALUES
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'reels'), 'Безынерционные',  'reels-spinning', '{
    "size":            {"type": "integer", "label": "Размер шпули",    "example": 2500},
    "gear_ratio":      {"type": "string",  "label": "Передаточное"},
    "bearings":        {"type": "integer", "label": "Подшипники"},
    "max_drag_kg":     {"type": "number",  "label": "Фрикцион, кг"},
    "line_capacity":   {"type": "string",  "label": "Лесоёмкость",     "example": "0.20/150"},
    "drag_type":       {"type": "enum",    "label": "Фрикцион",        "values": ["Передний","Задний","Байтранер"]}
}'::jsonb),
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'reels'), 'Мультипликаторы', 'reels-multi', '{
    "profile":         {"type": "enum",    "label": "Профиль",         "values": ["Low Profile","Round"]},
    "hand":            {"type": "enum",    "label": "Рука",            "values": ["Правая","Левая"]},
    "gear_ratio":      {"type": "string",  "label": "Передаточное"},
    "bearings":        {"type": "integer", "label": "Подшипники"},
    "max_drag_kg":     {"type": "number",  "label": "Фрикцион, кг"},
    "brake_system":    {"type": "enum",    "label": "Тормоз",          "values": ["Магнитный","Центробежный","Комбинированный"]}
}'::jsonb),
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'reels'), 'Инерционные',     'reels-inertial', '{
    "spool_diameter_mm": {"type": "integer","label": "Диаметр шпули, мм"},
    "material":        {"type": "enum",    "label": "Материал",        "values": ["Металл","Карбон","Пластик"]},
    "bearings":        {"type": "integer", "label": "Подшипники"}
}'::jsonb);

-- ----------------------------------------------------------------------------
-- 3. ПРИМАНКИ (root)
-- ----------------------------------------------------------------------------
INSERT INTO kladovaya.gear_categories (parent_id, name, slug, spec_schema) VALUES
(NULL, 'Приманки', 'lures', '{
    "type":            {"type": "enum",    "label": "Тип",             "values": ["Воблер","Блесна","Силикон","Мушка","Джиг-головка","Поролон"]},
    "weight_g":        {"type": "number",  "label": "Вес, г"},
    "color":           {"type": "string",  "label": "Цвет"},
    "target_fish":     {"type": "array",   "label": "Целевая рыба"}
}'::jsonb);

INSERT INTO kladovaya.gear_categories (parent_id, name, slug, spec_schema) VALUES
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'lures'), 'Воблеры',      'lures-wobblers', '{
    "length_mm":       {"type": "number",  "label": "Длина, мм"},
    "weight_g":        {"type": "number",  "label": "Вес, г"},
    "buoyancy":        {"type": "enum",    "label": "Плавучесть",      "values": ["Floating","Suspending","Sinking","Slow-Sinking"]},
    "diving_depth_m":  {"type": "range",   "label": "Заглубление, м"},
    "type":            {"type": "enum",    "label": "Форма",           "values": ["Minnow","Shad","Crank","Popper","Walker","Stickbait","Jerkbait"]},
    "hooks":           {"type": "integer", "label": "Число крючков"}
}'::jsonb),
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'lures'), 'Блёсны',       'lures-spoons', '{
    "type":            {"type": "enum",    "label": "Тип",             "values": ["Вращающаяся","Колеблющаяся","Кастмастер","Пилькер"]},
    "weight_g":        {"type": "number",  "label": "Вес, г"},
    "blade_size":      {"type": "string",  "label": "Размер лепестка"},
    "blade_shape":     {"type": "enum",    "label": "Форма лепестка",  "values": ["Aglia","Long","Comet","Colorado","Indiana"]},
    "finish":          {"type": "string",  "label": "Покрытие"}
}'::jsonb),
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'lures'), 'Силикон',      'lures-softbaits', '{
    "length_inch":     {"type": "number",  "label": "Длина, дюймы"},
    "shape":           {"type": "enum",    "label": "Форма",           "values": ["Виброхвост","Твистер","Слаг","Раковая","Черви","Креатура"]},
    "edible":          {"type": "boolean", "label": "Съедобный"},
    "scent":           {"type": "string",  "label": "Аттрактант"},
    "color":           {"type": "string",  "label": "Цвет"}
}'::jsonb),
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'lures'), 'Мушки',        'lures-flies', '{
    "hook_size":       {"type": "string",  "label": "Размер крючка",   "example": "#14"},
    "type":            {"type": "enum",    "label": "Тип",             "values": ["Сухая","Мокрая","Нимфа","Стример","Эмерджер"]},
    "imitation":       {"type": "string",  "label": "Имитация",        "example": "поденка"},
    "weight":          {"type": "enum",    "label": "Огрузка",         "values": ["Без огрузки","Вольфрам","Свинец"]}
}'::jsonb),
((SELECT id FROM kladovaya.gear_categories WHERE slug = 'lures'), 'Джиг-головки', 'lures-jigheads', '{
    "weight_g":        {"type": "number",  "label": "Вес, г"},
    "hook_size":       {"type": "string",  "label": "Размер крючка"},
    "head_shape":      {"type": "enum",    "label": "Форма головки",   "values": ["Круглая","Шар","Чебурашка","Ванька-Встанька","Football","Банан"]},
    "hook_brand":      {"type": "string",  "label": "Производитель крючка"}
}'::jsonb);

-- ----------------------------------------------------------------------------
-- 4. ЛЕСКА И ШНУРЫ (root)
-- ----------------------------------------------------------------------------
INSERT INTO kladovaya.gear_categories (parent_id, name, slug, spec_schema) VALUES
(NULL, 'Леска и шнуры', 'lines', '{
    "type":            {"type": "enum",    "label": "Тип",             "values": ["Монолеска","Флюорокарбон","Плетёный шнур"]},
    "diameter_mm":     {"type": "number",  "label": "Диаметр, мм"},
    "test_kg":         {"type": "number",  "label": "Разрывная, кг"},
    "length_m":        {"type": "integer", "label": "Длина, м"},
    "color":           {"type": "string",  "label": "Цвет"},
    "strands":         {"type": "integer", "label": "Число нитей (для шнура)"}
}'::jsonb);

-- ----------------------------------------------------------------------------
-- 5. КРЮЧКИ (root)
-- ----------------------------------------------------------------------------
INSERT INTO kladovaya.gear_categories (parent_id, name, slug, spec_schema) VALUES
(NULL, 'Крючки', 'hooks', '{
    "size":            {"type": "string",  "label": "Размер",          "example": "#6"},
    "type":            {"type": "enum",    "label": "Тип",             "values": ["Одинарный","Двойник","Тройник","Офсетный","Карповый","Круглый"]},
    "shank":           {"type": "enum",    "label": "Цевьё",           "values": ["Короткое","Среднее","Длинное"]},
    "finish":          {"type": "enum",    "label": "Покрытие",        "values": ["Bronze","Black Nickel","Red","Gold","Teflon"]},
    "barbed":          {"type": "boolean", "label": "С бородкой"}
}'::jsonb);

-- ----------------------------------------------------------------------------
-- 6. АКСЕССУАРЫ (root)
-- ----------------------------------------------------------------------------
INSERT INTO kladovaya.gear_categories (parent_id, name, slug, spec_schema) VALUES
(NULL, 'Аксессуары', 'accessories', '{
    "subtype":         {"type": "enum",    "label": "Вид",             "values": ["Подсачек","Садок","Сумка","Стойка","Грузила","Поплавки","Вертлюги","Заводные кольца","Чехол"]},
    "material":        {"type": "string",  "label": "Материал"},
    "size":            {"type": "string",  "label": "Размер"},
    "weight_g":        {"type": "number",  "label": "Вес, г"}
}'::jsonb);

-- ----------------------------------------------------------------------------
-- 7. ЭЛЕКТРОНИКА (root)
-- ----------------------------------------------------------------------------
INSERT INTO kladovaya.gear_categories (parent_id, name, slug, spec_schema) VALUES
(NULL, 'Электроника', 'electronics', '{
    "subtype":         {"type": "enum",    "label": "Вид",             "values": ["Эхолот","Картплоттер","GPS","Камера подводная","Рация","Подсветка","Навигатор"]},
    "brand":           {"type": "string",  "label": "Бренд"},
    "frequency_khz":   {"type": "string",  "label": "Частота, кГц"},
    "display_inch":    {"type": "number",  "label": "Экран, дюймы"},
    "gps":             {"type": "boolean", "label": "Есть GPS"},
    "wireless":        {"type": "boolean", "label": "Беспроводной"},
    "power_source":    {"type": "enum",    "label": "Питание",         "values": ["Аккумулятор","Батарейки","12V"]}
}'::jsonb);

COMMIT;

-- ============================================================================
-- Проверка
-- ============================================================================
-- WITH RECURSIVE tree AS (
--   SELECT id, parent_id, name, slug, 0 AS depth, name::text AS path
--     FROM kladovaya.gear_categories WHERE parent_id IS NULL
--   UNION ALL
--   SELECT c.id, c.parent_id, c.name, c.slug, t.depth + 1, t.path || ' / ' || c.name
--     FROM kladovaya.gear_categories c JOIN tree t ON c.parent_id = t.id
-- )
-- SELECT repeat('  ', depth) || name AS tree, slug FROM tree ORDER BY path;
