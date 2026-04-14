-- ============================================================================
-- seed_premium_tiers.sql
-- Seed-данные: три премиум-тарифа портала «Рыбалка и Сабанеев»
-- Таблица: kladovaya.premium_tiers
--
-- Ожидаемые колонки:
--   code              TEXT PRIMARY KEY    -- spinning | nahlyst | trophy
--   name              TEXT                -- человекочитаемое имя
--   price_month_rub   INTEGER             -- цена месячной подписки, ₽
--   price_year_rub    INTEGER             -- цена годовой подписки, ₽
--   sabans            INTEGER NULL        -- подарочные «сабаны» (бонусная валюта)
--   discourse_group   TEXT                -- имя группы в Discourse
--   privileges        JSONB               -- полный список привилегий
--   sort_order        INTEGER             -- порядок отображения
--   is_active         BOOLEAN DEFAULT TRUE
-- ============================================================================

BEGIN;

-- ----------------------------------------------------------------------------
-- 1. SPINNING — стартовый тариф
-- ----------------------------------------------------------------------------
INSERT INTO kladovaya.premium_tiers
    (code, name, price_month_rub, price_year_rub, sabans, discourse_group, privileges, sort_order, is_active)
VALUES (
    'spinning',
    'Спиннинг',
    199,
    1990,
    NULL,
    'premium_spinning',
    '{
        "tier":             "spinning",
        "description":      "Стартовый премиум для активных спиннингистов. Цветной ник, доступ к закрытым разделам, расширенные возможности Кладовой.",
        "username_color":   "#4A90D9",
        "avatar_border":    "#4A90D9",
        "badge":            {"label": "🎣 PRO", "color": "#4A90D9"},
        "discourse": {
            "group":                 "premium_spinning",
            "trust_level_override":  3,
            "flair":                 "fish-spinning",
            "title":                 "Премиум · Спиннинг"
        },
        "categories": {
            "read_access":   ["premium-lounge", "secret-spots-basic", "tackle-reviews-premium"],
            "write_access":  ["premium-lounge", "secret-spots-basic", "tackle-reviews-premium"]
        },
        "kladovaya": {
            "reports_extended":      true,
            "trip_history_months":   24,
            "photo_storage_gb":      5,
            "private_spots_max":     10,
            "gear_entries_max":      200,
            "export_csv":            true,
            "export_gpx":            false,
            "ad_free":               true
        },
        "messaging": {
            "pm_quota_daily":        30,
            "group_chat_access":     ["premium_spinning"]
        },
        "perks": {
            "early_access_beta":     false,
            "priority_support":      false,
            "monthly_newsletter":    true,
            "discount_shop_percent": 5
        },
        "limits": {
            "max_pinned_topics":     2,
            "max_polls_per_month":   5
        }
    }'::jsonb,
    10,
    TRUE
);

-- ----------------------------------------------------------------------------
-- 2. NAHLYST — средний тариф
-- ----------------------------------------------------------------------------
INSERT INTO kladovaya.premium_tiers
    (code, name, price_month_rub, price_year_rub, sabans, discourse_group, privileges, sort_order, is_active)
VALUES (
    'nahlyst',
    'Нахлыст',
    349,
    2990,
    500,
    'premium_nahlyst',
    '{
        "tier":             "nahlyst",
        "description":      "Средний тариф: всё из Спиннинга + приветственные 500 сабанов, больше места, участие в розыгрышах и закрытые встречи.",
        "username_color":   "#7ED321",
        "avatar_border":    "#7ED321",
        "badge":            {"label": "🪰 FLY", "color": "#7ED321"},
        "welcome_bonus": {
            "sabans":                500,
            "currency":              "saban",
            "description":           "Единоразовый подарок при подключении тарифа"
        },
        "discourse": {
            "group":                 "premium_nahlyst",
            "trust_level_override":  3,
            "flair":                 "fish-fly",
            "title":                 "Премиум · Нахлыст"
        },
        "categories": {
            "read_access":   ["premium-lounge", "secret-spots-basic", "secret-spots-advanced", "tackle-reviews-premium", "fly-tying-lab"],
            "write_access":  ["premium-lounge", "secret-spots-basic", "secret-spots-advanced", "tackle-reviews-premium", "fly-tying-lab"]
        },
        "kladovaya": {
            "reports_extended":      true,
            "trip_history_months":   60,
            "photo_storage_gb":      25,
            "private_spots_max":     50,
            "gear_entries_max":      1000,
            "export_csv":            true,
            "export_gpx":            true,
            "ad_free":               true,
            "custom_map_layers":     true
        },
        "messaging": {
            "pm_quota_daily":        100,
            "group_chat_access":     ["premium_spinning", "premium_nahlyst"]
        },
        "perks": {
            "early_access_beta":     true,
            "priority_support":      true,
            "monthly_newsletter":    true,
            "discount_shop_percent": 10,
            "giveaways_access":      true,
            "offline_meetups":       true
        },
        "limits": {
            "max_pinned_topics":     5,
            "max_polls_per_month":   20
        }
    }'::jsonb,
    20,
    TRUE
);

-- ----------------------------------------------------------------------------
-- 3. TROPHY — максимальный тариф
-- ----------------------------------------------------------------------------
INSERT INTO kladovaya.premium_tiers
    (code, name, price_month_rub, price_year_rub, sabans, discourse_group, privileges, sort_order, is_active)
VALUES (
    'trophy',
    'Трофей',
    599,
    4990,
    NULL,
    'premium_trophy',
    '{
        "tier":             "trophy",
        "description":      "Максимальный тариф: всё из Нахлыста + золотой ник, трофейная рамка, приоритетная поддержка, участие в закрытых выездах и именной профиль.",
        "username_color":   "#F5A623",
        "username_bold":    true,
        "avatar_border":    "#F5A623",
        "badge":            {"label": "🏆 TROPHY", "color": "#F5A623"},
        "discourse": {
            "group":                 "premium_trophy",
            "trust_level_override":  4,
            "flair":                 "trophy-cup",
            "title":                 "Премиум · Трофей",
            "can_pin_own_topics":    true
        },
        "categories": {
            "read_access":   ["premium-lounge", "secret-spots-basic", "secret-spots-advanced", "secret-spots-trophy", "tackle-reviews-premium", "fly-tying-lab", "expedition-chat", "private-guides"],
            "write_access":  ["premium-lounge", "secret-spots-basic", "secret-spots-advanced", "secret-spots-trophy", "tackle-reviews-premium", "fly-tying-lab", "expedition-chat", "private-guides"]
        },
        "kladovaya": {
            "reports_extended":      true,
            "trip_history_months":   -1,
            "trip_history_unlimited":true,
            "photo_storage_gb":      100,
            "private_spots_max":     -1,
            "private_spots_unlimited":true,
            "gear_entries_max":      -1,
            "gear_entries_unlimited":true,
            "export_csv":            true,
            "export_gpx":            true,
            "export_kml":            true,
            "ad_free":               true,
            "custom_map_layers":     true,
            "advanced_analytics":    true,
            "weather_forecast_api":  true,
            "trophy_wall":           true
        },
        "messaging": {
            "pm_quota_daily":        -1,
            "pm_unlimited":          true,
            "group_chat_access":     ["premium_spinning", "premium_nahlyst", "premium_trophy"],
            "direct_admin_channel":  true
        },
        "perks": {
            "early_access_beta":     true,
            "priority_support":      true,
            "personal_manager":      true,
            "monthly_newsletter":    true,
            "discount_shop_percent": 20,
            "giveaways_access":      true,
            "giveaways_vip_pool":    true,
            "offline_meetups":       true,
            "expedition_priority":   true,
            "annual_swag_box":       true,
            "named_profile_page":    true,
            "custom_profile_banner": true
        },
        "limits": {
            "max_pinned_topics":     -1,
            "max_polls_per_month":   -1
        }
    }'::jsonb,
    30,
    TRUE
);

COMMIT;

-- ============================================================================
-- Проверка
-- ============================================================================
-- SELECT code, name, price_month_rub, price_year_rub, sabans, discourse_group
--   FROM kladovaya.premium_tiers ORDER BY sort_order;
--
-- SELECT code, jsonb_pretty(privileges) FROM kladovaya.premium_tiers WHERE code = 'trophy';
