-- ============================================================================
-- seed_fish_species.sql
-- Seed-данные: 40 основных пресноводных рыб России
-- Таблица: kladovaya.fish_species
-- Поля: name_ru, name_latin, family, avg_weight_kg, trophy_threshold_kg
-- ============================================================================

BEGIN;

INSERT INTO kladovaya.fish_species (name_ru, name_latin, family, avg_weight_kg, trophy_threshold_kg) VALUES
    -- Хищники
    ('Щука',                'Esox lucius',                  'Щуковые',          3.0,   5.0),
    ('Окунь',               'Perca fluviatilis',            'Окунёвые',         0.4,   1.2),
    ('Судак',               'Sander lucioperca',            'Окунёвые',         2.0,   5.0),
    ('Берш',                'Sander volgensis',             'Окунёвые',         0.8,   1.5),
    ('Сом',                 'Silurus glanis',               'Сомовые',         15.0,  50.0),
    ('Налим',               'Lota lota',                    'Налимовые',        1.5,   5.0),
    ('Жерех',               'Aspius aspius',                'Карповые',         2.0,   5.0),
    ('Ротан',               'Perccottus glenii',            'Головёшковые',     0.15,  0.5),

    -- Карповые (белая рыба)
    ('Карп',                'Cyprinus carpio',              'Карповые',         3.0,   8.0),
    ('Сазан',               'Cyprinus carpio carpio',       'Карповые',         4.0,  10.0),
    ('Лещ',                 'Abramis brama',                'Карповые',         1.5,   3.0),
    ('Густера',             'Blicca bjoerkna',              'Карповые',         0.3,   0.8),
    ('Белоглазка',          'Ballerus sapa',                'Карповые',         0.3,   1.0),
    ('Синец',               'Ballerus ballerus',            'Карповые',         0.4,   1.0),
    ('Плотва',              'Rutilus rutilus',              'Карповые',         0.2,   0.8),
    ('Вобла',               'Rutilus caspicus',             'Карповые',         0.3,   0.7),
    ('Тарань',              'Rutilus heckelii',             'Карповые',         0.25,  0.7),
    ('Голавль',             'Squalius cephalus',            'Карповые',         1.0,   3.0),
    ('Язь',                 'Leuciscus idus',               'Карповые',         1.0,   2.5),
    ('Елец',                'Leuciscus leuciscus',          'Карповые',         0.15,  0.5),
    ('Краснопёрка',         'Scardinius erythrophthalmus',  'Карповые',         0.3,   1.0),
    ('Уклейка',             'Alburnus alburnus',            'Карповые',         0.03,  0.1),
    ('Чехонь',              'Pelecus cultratus',            'Карповые',         0.4,   1.0),
    ('Подуст',              'Chondrostoma nasus',           'Карповые',         0.5,   1.5),
    ('Карась золотой',      'Carassius carassius',          'Карповые',         0.3,   1.5),
    ('Карась серебряный',   'Carassius gibelio',            'Карповые',         0.5,   2.0),
    ('Линь',                'Tinca tinca',                  'Карповые',         1.0,   3.0),
    ('Толстолобик белый',   'Hypophthalmichthys molitrix',  'Карповые',         5.0,  15.0),
    ('Толстолобик пёстрый', 'Hypophthalmichthys nobilis',   'Карповые',         7.0,  20.0),
    ('Белый амур',          'Ctenopharyngodon idella',      'Карповые',         5.0,  15.0),

    -- Лососёвые / сиговые / хариусовые
    ('Форель ручьевая',     'Salmo trutta fario',           'Лососёвые',        0.5,   2.0),
    ('Форель радужная',     'Oncorhynchus mykiss',          'Лососёвые',        1.0,   3.5),
    ('Таймень',             'Hucho taimen',                 'Лососёвые',       10.0,  30.0),
    ('Ленок',               'Brachymystax lenok',           'Лососёвые',        2.0,   6.0),
    ('Хариус',              'Thymallus thymallus',          'Хариусовые',       0.5,   1.5),
    ('Сиг',                 'Coregonus lavaretus',          'Сиговые',          1.0,   3.0),
    ('Омуль',               'Coregonus migratorius',        'Сиговые',          1.0,   3.0),
    ('Пелядь',              'Coregonus peled',              'Сиговые',          0.5,   2.0),
    ('Нельма',              'Stenodus nelma',               'Сиговые',          5.0,  15.0),

    -- Осетровые и колючеперые (упоминание — для фиксации фактов поимки/отпуска)
    ('Стерлядь',            'Acipenser ruthenus',           'Осетровые',        1.0,   5.0),
    ('Ёрш',                 'Gymnocephalus cernua',         'Окунёвые',         0.05,  0.15);

COMMIT;

-- ============================================================================
-- Проверка
-- ============================================================================
-- SELECT COUNT(*) FROM kladovaya.fish_species;  -- ожидаем 41 запись
-- SELECT family, COUNT(*) FROM kladovaya.fish_species GROUP BY family ORDER BY 2 DESC;
