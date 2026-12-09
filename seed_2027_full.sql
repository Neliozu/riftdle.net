-- ============================================================================
-- Riftdle – 2027 Winter Split Verified Seed (Stand: 09.12.2026, Liquipedia-geprüft)
-- 164 aktive Spieler mit verifizierten Geburtsjahren, Nationalitäten & Major-Titeln
-- ============================================================================

INSERT INTO player_pool (player_name, league, team, role, nationality, birth_year, major, active) VALUES
  -- ==================== LEC (10 Teams · 50 Spieler) ====================
  -- G2 Esports
  ('Rooster',     'LEC', 'G2 Esports',     'Top',     'KOR', 2005, FALSE, TRUE),
  ('Lyncas',      'LEC', 'G2 Esports',     'Jungle',  'LTU', 2003, FALSE, TRUE),
  ('Caps',        'LEC', 'G2 Esports',     'Mid',     'DNK', 1999, TRUE,  TRUE),
  ('Hans Sama',   'LEC', 'G2 Esports',     'ADC',     'FRA', 1999, FALSE, TRUE),
  ('Mikyx',       'LEC', 'G2 Esports',     'Support', 'SVN', 1998, TRUE,  TRUE),

  -- Karmine Corp
  ('Canna',       'LEC', 'Karmine Corp',   'Top',     'KOR', 2000, FALSE, TRUE),
  ('SkewMond',    'LEC', 'Karmine Corp',   'Jungle',  'FRA', 2004, FALSE, TRUE),
  ('kyeahoo',     'LEC', 'Karmine Corp',   'Mid',     'KOR', 2005, FALSE, TRUE),
  ('Caliste',     'LEC', 'Karmine Corp',   'ADC',     'FRA', 2006, FALSE, TRUE),
  ('Busio',       'LEC', 'Karmine Corp',   'Support', 'USA', 2003, FALSE, TRUE),

  -- Movistar KOI
  ('BrokenBlade', 'LEC', 'Movistar KOI',   'Top',     'GER', 2000, FALSE, TRUE),
  ('Elyoya',      'LEC', 'Movistar KOI',   'Jungle',  'ESP', 2000, FALSE, TRUE),
  ('Jojopyun',    'LEC', 'Movistar KOI',   'Mid',     'CAN', 2004, FALSE, TRUE),
  ('Carzzy',      'LEC', 'Movistar KOI',   'ADC',     'CZE', 2002, FALSE, TRUE),
  ('Alvaro',      'LEC', 'Movistar KOI',   'Support', 'ESP', 2003, FALSE, TRUE),

  -- Fnatic
  ('Soboro',      'LEC', 'Fnatic',         'Top',     'KOR', 2004, FALSE, TRUE),
  ('Yike',        'LEC', 'Fnatic',         'Jungle',  'SWE', 2000, FALSE, TRUE),
  ('Vladi',       'LEC', 'Fnatic',         'Mid',     'GRC', 2005, FALSE, TRUE),
  ('Doggo',       'LEC', 'Fnatic',         'ADC',     'TWN', 2003, FALSE, TRUE),
  ('Labrov',      'LEC', 'Fnatic',         'Support', 'GRC', 2002, FALSE, TRUE),

  -- Team Vitality
  ('Gakgos',      'LEC', 'Team Vitality',  'Top',     'TUR', 2008, FALSE, TRUE),
  ('Sheo',        'LEC', 'Team Vitality',  'Jungle',  'FRA', 2001, FALSE, TRUE),
  ('Guti',        'LEC', 'Team Vitality',  'Mid',     'KOR', 2004, FALSE, TRUE),
  ('Jopa',        'LEC', 'Team Vitality',  'ADC',     'HRV', 2003, FALSE, TRUE),
  ('Targamas',    'LEC', 'Team Vitality',  'Support', 'BEL', 2000, FALSE, TRUE),

  -- Team Heretics
  ('Tracyn',      'LEC', 'Team Heretics',  'Top',     'POL', 2005, FALSE, TRUE),
  ('Razork',      'LEC', 'Team Heretics',  'Jungle',  'ESP', 2000, FALSE, TRUE),
  ('Jackies',     'LEC', 'Team Heretics',  'Mid',     'CZE', 2004, FALSE, TRUE),
  ('Hype',        'LEC', 'Team Heretics',  'ADC',     'KOR', 2003, FALSE, TRUE),
  ('Jun',         'LEC', 'Team Heretics',  'Support', 'KOR', 2000, FALSE, TRUE),

  -- SK Gaming
  ('Kryze',       'LEC', 'SK Gaming',      'Top',     'SWE', 1999, FALSE, TRUE),
  ('Zicssi',      'LEC', 'SK Gaming',      'Jungle',  'FRA', 2002, FALSE, TRUE),
  ('SlowQ',       'LEC', 'SK Gaming',      'Mid',     'SWE', 2004, FALSE, TRUE),
  ('3XA',         'LEC', 'SK Gaming',      'ADC',     'FRA', 2003, FALSE, TRUE),
  ('Lospa',       'LEC', 'SK Gaming',      'Support', 'KOR', 2002, FALSE, TRUE),

  -- GIANTX
  ('Myrwn',       'LEC', 'GIANTX',         'Top',     'ESP', 2003, FALSE, TRUE),
  ('Thayger',     'LEC', 'GIANTX',         'Jungle',  'ESP', 2002, FALSE, TRUE),
  ('Feisty',      'LEC', 'GIANTX',         'Mid',     'KOR', 2003, FALSE, TRUE),
  ('HARPOON',     'LEC', 'GIANTX',         'ADC',     'POL', 2005, FALSE, TRUE),
  ('Piero',       'LEC', 'GIANTX',         'Support', 'KOR', 2002, FALSE, TRUE),

  -- Natus Vincere (NAVI)
  ('Zest',        'LEC', 'NAVI',           'Top',     'KOR', 2003, FALSE, TRUE),
  ('Rhilech',     'LEC', 'NAVI',           'Jungle',  'TUR', 2005, FALSE, TRUE),
  ('Karis',       'LEC', 'NAVI',           'Mid',     'KOR', 2003, FALSE, TRUE),
  ('Supa',        'LEC', 'NAVI',           'ADC',     'ESP', 2000, FALSE, TRUE),
  ('Parus',       'LEC', 'NAVI',           'Support', 'TUR', 2003, FALSE, TRUE),

  -- Shifters
  ('Adam',        'LEC', 'Shifters',       'Top',     'FRA', 2001, FALSE, TRUE),
  ('Daglas',      'LEC', 'Shifters',       'Jungle',  'POL', 2005, FALSE, TRUE),
  ('Kamiloo',     'LEC', 'Shifters',       'Mid',     'FRA', 2005, FALSE, TRUE),
  ('SamD',        'LEC', 'Shifters',       'ADC',     'KOR', 2001, FALSE, TRUE),
  ('Fleshy',      'LEC', 'Shifters',       'Support', 'TUR', 2000, FALSE, TRUE),

  -- ==================== LCK (10 Teams · 50 Spieler) ====================
  -- T1
  ('Zeus',        'LCK', 'T1',             'Top',     'KOR', 2004, TRUE,  TRUE),
  ('Oner',        'LCK', 'T1',             'Jungle',  'KOR', 2002, TRUE,  TRUE),
  ('Faker',       'LCK', 'T1',             'Mid',     'KOR', 1996, TRUE,  TRUE),
  ('Peyz',        'LCK', 'T1',             'ADC',     'KOR', 2005, TRUE,  TRUE),
  ('Keria',       'LCK', 'T1',             'Support', 'KOR', 2002, TRUE,  TRUE),

  -- Gen.G
  ('Siwoo',       'LCK', 'Gen.G',          'Top',     'KOR', 2007, TRUE,  TRUE), -- EWC 2026 (DK)
  ('Sharvel',     'LCK', 'Gen.G',          'Jungle',  'KOR', 2007, FALSE, TRUE),
  ('Chovy',       'LCK', 'Gen.G',          'Mid',     'KOR', 2001, TRUE,  TRUE),
  ('Ruler',       'LCK', 'Gen.G',          'ADC',     'KOR', 1998, TRUE,  TRUE),
  ('Cloud',       'LCK', 'Gen.G',          'Support', 'KOR', 2007, FALSE, TRUE),

  -- Hanwha Life Esports
  ('Kiin',        'LCK', 'HLE',            'Top',     'KOR', 1999, TRUE,  TRUE),
  ('Canyon',      'LCK', 'HLE',            'Jungle',  'KOR', 2001, TRUE,  TRUE),
  ('Zeka',        'LCK', 'HLE',            'Mid',     'KOR', 2002, TRUE,  TRUE),
  ('Gumayusi',    'LCK', 'HLE',            'ADC',     'KOR', 2002, TRUE,  TRUE),
  ('Career',      'LCK', 'HLE',            'Support', 'KOR', 2004, TRUE,  TRUE), -- EWC 2026 (DK)

  -- Dplus KIA
  ('Doran',       'LCK', 'Dplus KIA',      'Top',     'KOR', 2000, TRUE,  TRUE),
  ('Kanavi',      'LCK', 'Dplus KIA',      'Jungle',  'KOR', 2000, TRUE,  TRUE),
  ('ShowMaker',   'LCK', 'Dplus KIA',      'Mid',     'KOR', 2000, TRUE,  TRUE),
  ('Smash',       'LCK', 'Dplus KIA',      'ADC',     'KOR', 2006, TRUE,  TRUE), -- EWC 2026 MVP (DK)
  ('Delight',     'LCK', 'Dplus KIA',      'Support', 'KOR', 2002, TRUE,  TRUE),

  -- KT Rolster
  ('PerfecT',     'LCK', 'KT Rolster',     'Top',     'KOR', 2004, FALSE, TRUE),
  ('Raptor',      'LCK', 'KT Rolster',     'Jungle',  'KOR', 2004, FALSE, TRUE),
  ('Bdd',         'LCK', 'KT Rolster',     'Mid',     'KOR', 1999, FALSE, TRUE),
  ('Taeyoon',     'LCK', 'KT Rolster',     'ADC',     'KOR', 2002, FALSE, TRUE),
  ('Kellin',      'LCK', 'KT Rolster',     'Support', 'KOR', 2001, FALSE, TRUE),

  -- KIWOOM DRX
  ('Haetae',      'LCK', 'DRX',            'Top',     'KOR', 2006, FALSE, TRUE),
  ('Lucid',       'LCK', 'DRX',            'Jungle',  'KOR', 2005, TRUE,  TRUE), -- EWC 2026 (DK)
  ('Scout',       'LCK', 'DRX',            'Mid',     'KOR', 1998, TRUE,  TRUE),
  ('Viper',       'LCK', 'DRX',            'ADC',     'KOR', 2000, TRUE,  TRUE),
  ('Duro',        'LCK', 'DRX',            'Support', 'KOR', 2002, TRUE,  TRUE), -- MSI & EWC 2025 (Gen.G)

  -- BNK FEARX
  ('Thanatos',    'LCK', 'BNK FEARX',      'Top',     'KOR', 2004, FALSE, TRUE),
  ('Vincenzo',    'LCK', 'BNK FEARX',      'Jungle',  'KOR', 2004, FALSE, TRUE),
  ('VicLa',       'LCK', 'BNK FEARX',      'Mid',     'KOR', 2003, FALSE, TRUE),
  ('Noah',        'LCK', 'BNK FEARX',      'ADC',     'KOR', 2001, FALSE, TRUE),
  ('Quantum',     'LCK', 'BNK FEARX',      'Support', 'KOR', 2004, FALSE, TRUE),

  -- Nongshim RedForce
  ('Kingen',      'LCK', 'Nongshim',       'Top',     'KOR', 2000, TRUE,  TRUE),
  ('Pyosik',      'LCK', 'Nongshim',       'Jungle',  'KOR', 2000, TRUE,  TRUE),
  ('Calix',       'LCK', 'Nongshim',       'Mid',     'KOR', 2007, FALSE, TRUE),
  ('Deft',        'LCK', 'Nongshim',       'ADC',     'KOR', 1996, TRUE,  TRUE),
  ('Andil',       'LCK', 'Nongshim',       'Support', 'KOR', 2002, FALSE, TRUE),

  -- DN Freecs (DN SOOPers)
  ('DuDu',        'LCK', 'DN SOOPers',      'Top',     'KOR', 2001, FALSE, TRUE),
  ('Cuzz',        'LCK', 'DN SOOPers',      'Jungle',  'KOR', 1999, FALSE, TRUE),
  ('Ucal',        'LCK', 'DN SOOPers',      'Mid',     'KOR', 2001, FALSE, TRUE),
  ('deokdam',     'LCK', 'DN SOOPers',      'ADC',     'KOR', 2000, FALSE, TRUE),
  ('Bluffing',    'LCK', 'DN SOOPers',      'Support', 'KOR', 2008, FALSE, TRUE),

  -- HANJIN BRION
  ('Casting',     'LCK', 'BRION',          'Top',     'KOR', 2003, FALSE, TRUE),
  ('GIDEON',      'LCK', 'BRION',          'Jungle',  'KOR', 2003, FALSE, TRUE),
  ('Roamer',      'LCK', 'BRION',          'Mid',     'KOR', 2003, FALSE, TRUE),
  ('Teddy',       'LCK', 'BRION',          'ADC',     'KOR', 1998, FALSE, TRUE),
  ('Namgung',     'LCK', 'BRION',          'Support', 'KOR', 2003, FALSE, TRUE),

  -- ==================== LCS (8 Teams · 37 aktiv + 2 inaktiv) ====================
  -- Cloud9
  ('Frog',        'LCS', 'Cloud9',         'Top',     'KOR', 2005, FALSE, TRUE),
  ('Blaber',      'LCS', 'Cloud9',         'Jungle',  'USA', 2000, FALSE, TRUE),
  ('Loki',        'LCS', 'Cloud9',         'Mid',     'KOR', 2005, FALSE, TRUE),
  ('Yeon',        'LCS', 'Cloud9',         'ADC',     'USA', 2002, FALSE, TRUE),
  ('CoreJJ',      'LCS', 'Cloud9',         'Support', 'KOR', 1994, TRUE,  TRUE),

  -- Team Liquid
  ('Morgan',      'LCS', 'Team Liquid',    'Top',     'KOR', 2001, FALSE, TRUE),
  ('Josedeodo',   'LCS', 'Team Liquid',    'Jungle',  'ARG', 2000, FALSE, TRUE),
  ('Quid',        'LCS', 'Team Liquid',    'Mid',     'KOR', 2004, FALSE, TRUE),
  ('FBI',         'LCS', 'Team Liquid',    'ADC',     'AUS', 1999, FALSE, TRUE),
  ('Ackerman',    'LCS', 'Team Liquid',    'Support', 'ARG', 2002, FALSE, TRUE),

  -- Shopify Rebellion
  ('Clear',       'LCS', 'Shopify',        'Top',     'KOR', 2002, FALSE, TRUE),
  ('Gryffinn',    'LCS', 'Shopify',        'Jungle',  'USA', 2006, FALSE, TRUE),
  ('Quad',        'LCS', 'Shopify',        'Mid',     'KOR', 2002, FALSE, TRUE),
  ('Massu',       'LCS', 'Shopify',        'ADC',     'CAN', 2004, FALSE, TRUE),
  ('Vulcan',      'LCS', 'Shopify',        'Support', 'CAN', 1999, FALSE, TRUE),

  -- Disguised
  ('Srtty',       'LCS', 'Disguised',      'Top',     'USA', 2002, FALSE, TRUE),
  ('Contractz',   'LCS', 'Disguised',      'Jungle',  'USA', 1999, FALSE, TRUE),
  ('PhyMini',     'LCS', 'Disguised',      'Mid',     'USA', 2006, FALSE, TRUE),
  ('Yakkey',      'LCS', 'Disguised',      'ADC',     'ROU', 2005, FALSE, TRUE),
  ('Mixtsure',    'LCS', 'Disguised',      'Support', 'USA', 2002, FALSE, TRUE),

  -- LYON
  ('Naak Nako',   'LCS', 'LYON',           'Top',     'TUR', 2005, FALSE, TRUE),
  ('Inspired',    'LCS', 'LYON',           'Jungle',  'POL', 2002, FALSE, TRUE),
  ('Saint',       'LCS', 'LYON',           'Mid',     'KOR', 2005, FALSE, TRUE),
  ('Berserker',   'LCS', 'LYON',           'ADC',     'KOR', 2003, FALSE, TRUE),
  ('Isles',       'LCS', 'LYON',           'Support', 'AUS', 2001, FALSE, TRUE),

  -- OpTic Gaming (Support noch offen)
  ('Dhokla',      'LCS', 'OpTic Gaming',   'Top',     'USA', 1997, FALSE, TRUE),
  ('KryRa',       'LCS', 'OpTic Gaming',   'Jungle',  'CAN', 2005, FALSE, TRUE),
  ('Toasty',      'LCS', 'OpTic Gaming',   'Mid',     'USA', 2006, FALSE, TRUE),
  ('Zven',        'LCS', 'OpTic Gaming',   'ADC',     'DNK', 1997, FALSE, TRUE),

  -- Sentinels
  ('Horder',      'LCS', 'Sentinels',      'Top',     'CAN', 2005, FALSE, TRUE),
  ('HamBak',      'LCS', 'Sentinels',      'Jungle',  'KOR', 2002, FALSE, TRUE),
  ('DARKWINGS',   'LCS', 'Sentinels',      'Mid',     'USA', 2000, FALSE, TRUE),
  ('Rahel',       'LCS', 'Sentinels',      'ADC',     'KOR', 2004, FALSE, TRUE),
  ('huhi',        'LCS', 'Sentinels',      'Support', 'KOR', 1995, FALSE, TRUE),

  -- FlyQuest
  ('Zamudo',      'LCS', 'FlyQuest',       'Top',     'CAN', 2004, FALSE, TRUE),
  ('Yukino',      'LCS', 'FlyQuest',       'Jungle',  'USA', 2006, FALSE, TRUE),
  ('Hwichan',     'LCS', 'FlyQuest',       'Mid',     'KOR', 2006, FALSE, TRUE),
  ('Tactical',    'LCS', 'FlyQuest',       'ADC',     'USA', 2000, FALSE, TRUE),
  ('Cryogen',     'LCS', 'FlyQuest',       'Support', 'USA', 2007, FALSE, TRUE),

  -- ==================== LPL (5 bestätigte Kerne · 25 Spieler) ====================
  -- Bilibili Gaming
  ('Bin',         'LPL', 'BLG',            'Top',     'CHN', 2003, TRUE,  TRUE),
  ('Xun',         'LPL', 'BLG',            'Jungle',  'CHN', 2002, TRUE,  TRUE), -- First Stand & Worlds 2026
  ('Knight',      'LPL', 'BLG',            'Mid',     'CHN', 2000, TRUE,  TRUE),
  ('Diable',      'LPL', 'BLG',            'ADC',     'KOR', 2007, FALSE, TRUE),
  ('ON',          'LPL', 'BLG',            'Support', 'CHN', 2003, TRUE,  TRUE), -- First Stand & Worlds 2026

  -- Weibo Gaming
  ('HOYA',        'LPL', 'Weibo Gaming',   'Top',     'KOR', 2000, FALSE, TRUE),
  ('Guwon',       'LPL', 'Weibo Gaming',   'Jungle',  'KOR', 2003, FALSE, TRUE),
  ('Xiaohu',      'LPL', 'Weibo Gaming',   'Mid',     'CHN', 1998, TRUE,  TRUE),
  ('GALA',        'LPL', 'Weibo Gaming',   'ADC',     'CHN', 2001, TRUE,  TRUE),
  ('Ming',        'LPL', 'Weibo Gaming',   'Support', 'CHN', 1998, TRUE,  TRUE),

  -- Invictus Gaming
  ('TheShy',      'LPL', 'IG',             'Top',     'KOR', 1999, TRUE,  TRUE),
  ('Wei',         'LPL', 'IG',             'Jungle',  'CHN', 2002, TRUE,  TRUE),
  ('Rookie',      'LPL', 'IG',             'Mid',     'KOR', 1997, TRUE,  TRUE),
  ('Elk',         'LPL', 'IG',             'ADC',     'CHN', 2001, FALSE, TRUE),
  ('Meiko',       'LPL', 'IG',             'Support', 'CHN', 1998, TRUE,  TRUE),

  -- Anyone's Legend
  ('Breathe',     'LPL', 'AL',             'Top',     'CHN', 2001, FALSE, TRUE),
  ('Tarzan',      'LPL', 'AL',             'Jungle',  'KOR', 1999, FALSE, TRUE),
  ('Shanks',      'LPL', 'AL',             'Mid',     'CHN', 2001, FALSE, TRUE),
  ('Hope',        'LPL', 'AL',             'ADC',     'CHN', 2000, FALSE, TRUE),
  ('Kael',        'LPL', 'AL',             'Support', 'KOR', 2004, FALSE, TRUE),

  -- EDward Gaming
  ('Zika',        'LPL', 'EDG',            'Top',     'CHN', 2003, FALSE, TRUE),
  ('Croco',       'LPL', 'EDG',            'Jungle',  'KOR', 2000, FALSE, TRUE),
  ('BuLLDoG',     'LPL', 'EDG',            'Mid',     'KOR', 2005, FALSE, TRUE),
  ('Assum',       'LPL', 'EDG',            'ADC',     'CHN', 2003, FALSE, TRUE),
  ('Parukia',     'LPL', 'EDG',            'Support', 'CHN', 2006, FALSE, TRUE)

ON CONFLICT (player_name) DO UPDATE SET
  league      = EXCLUDED.league,
  team        = EXCLUDED.team,
  role        = EXCLUDED.role,
  nationality = EXCLUDED.nationality,
  birth_year  = EXCLUDED.birth_year,
  major       = EXCLUDED.major,
  active      = EXCLUDED.active;
