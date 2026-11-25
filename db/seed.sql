-- five fake djs for test data
INSERT INTO djs (username, password_hash, dj_name, show_name, show_slug, description) VALUES
    ('mkessler',  'not-a-real-hash', 'DJ Marlow',     'Late Night Jazz',  'late-night-jazz',  'Bebop, cool jazz and modal deep cuts after midnight.'),
    ('priya.r',   'not-a-real-hash', 'Priya R',       'Static Bloom',     'static-bloom',     'Shoegaze, dream pop and anything drenched in reverb.'),
    ('tdawes',    'not-a-real-hash', 'Teddy Dawes',   'Basement Tapes',   'basement-tapes',   'Lo-fi indie and bedroom recordings from Ithaca and beyond.'),
    ('blackdog', 'password123', 'yoav', 'globetrotters', 'globetrotters', 'shows from around the world'),
    ('quietstorm','not-a-real-hash', 'Quiet Storm',   'Sunday Soul',      'sunday-soul',      NULL);

    

-- ten fake episodes
INSERT INTO episodes (dj_id, air_date, title, spotify_url, notes) VALUES
    (1, '2026-11-17', 'Kind of Blue at 2 AM',     'https://open.spotify.com/playlist/FAKEseedplaylist000001', 'Whole hour of modal jazz.'),
    (1, '2026-11-24', 'best of fakemink',         'www.notarealurl',                                          'like a christian man yeah i need dior'),
    (2, '2026-11-12', 'Wall of Sound',            'https://open.spotify.com/playlist/FAKEseedplaylist000002', NULL),
    (2, '2026-11-19', NULL,                       'https://open.spotify.com/playlist/FAKEseedplaylist000003', 'No title this week.'),
    (3, '2026-11-13', 'Recorded in a Dorm Room',  NULL,                                                       'Tracklist typed in by hand.'),
    (3, '2026-11-20', 'Local Openers Night',      'https://open.spotify.com/playlist/FAKEseedplaylist000004', 'Bands playing the Haunt this month.'),
    (4, '2026-11-11', 'West African Highlife',    'https://open.spotify.com/playlist/FAKEseedplaylist000005', NULL),
    (4, '2026-11-18', 'Brazil in the Seventies',  'https://open.spotify.com/playlist/FAKEseedplaylist000006', 'Tropicalia special.'),
    (5, '2026-11-15', 'Slow Jams for the Snow',   NULL,                                                       NULL),
    (5, '2026-11-22', 'Philly Soul Hour',         'https://open.spotify.com/playlist/FAKEseedplaylist000007', 'Gamble and Huff deep dive.');

-- twenty fake tracks, four per show (ids 1-20 in this order on a fresh database)
INSERT INTO tracks (spotify_id, title, artist, album, duration_ms, cover_url) VALUES
    ('FAKEseedtrack000000001', 'So What',                       'Miles Davis',                     'Kind of Blue',              562000, 'https://example.com/covers/1.jpg'),
    ('FAKEseedtrack000000002', 'Blue in Green',                 'Miles Davis',                     'Kind of Blue',              337000, 'https://example.com/covers/1.jpg'),
    ('FAKEseedtrack000000003', 'Naima',                         'John Coltrane',                   'Giant Steps',               261000, 'https://example.com/covers/3.jpg'),
    ('FAKEseedtrack000000004', 'Alabama',                       'John Coltrane',                   'Live at Birdland',          302000, 'https://example.com/covers/4.jpg'),
    ('FAKEseedtrack000000005', 'Only Shallow',                  'My Bloody Valentine',             'Loveless',                  257000, 'https://example.com/covers/5.jpg'),
    ('FAKEseedtrack000000006', 'Alison',                        'Slowdive',                        'Souvlaki',                  230000, 'https://example.com/covers/6.jpg'),
    ('FAKEseedtrack000000007', 'Space Song',                    'Beach House',                     'Depression Cherry',         320000, 'https://example.com/covers/7.jpg'),
    ('FAKEseedtrack000000008', 'Vapour Trail',                  'Ride',                            'Nowhere',                   258000, 'https://example.com/covers/8.jpg'),
    (NULL,                     'Cayuga Lake Effect',            'The Gorges',                      NULL,                        NULL,   NULL),
    (NULL,                     'Collegetown at 3 AM',           'Fall Creek Static',               NULL,                        NULL,   NULL),
    (NULL,                     'Ithaca Is Gorges',              'The Gorges',                      NULL,                        NULL,   NULL),
    ('FAKEseedtrack000000012', 'Your Best American Girl',       'Mitski',                          'Puberty 2',                 212000, 'https://example.com/covers/12.jpg'),
    ('FAKEseedtrack000000013', 'Zombie',                        'Fela Kuti',                       'Zombie',                    746000, 'https://example.com/covers/13.jpg'),
    ('FAKEseedtrack000000014', 'Águas de Março',                'Elis Regina, Antônio Carlos Jobim', 'Elis & Tom',              212000, 'https://example.com/covers/14.jpg'),
    ('FAKEseedtrack000000015', 'Tropicália',                    'Caetano Veloso',                  'Caetano Veloso',            220000, 'https://example.com/covers/15.jpg'),
    ('FAKEseedtrack000000016', 'Yègellé Tezeta',                'Mulatu Astatke',                  'Éthiopiques, Vol. 4',       307000, 'https://example.com/covers/16.jpg'),
    ('FAKEseedtrack000000017', 'Ain''t No Mountain High Enough', 'Marvin Gaye, Tammi Terrell',     'United',                    151000, 'https://example.com/covers/17.jpg'),
    ('FAKEseedtrack000000018', 'Me and Mrs. Jones',             'Billy Paul',                      '360 Degrees of Billy Paul', 285000, 'https://example.com/covers/18.jpg'),
    ('FAKEseedtrack000000019', 'If You Don''t Know Me by Now',  'Harold Melvin & The Blue Notes',  'Harold Melvin & The Blue Notes', 210000, 'https://example.com/covers/19.jpg'),
    ('FAKEseedtrack000000020', 'Let''s Stay Together',          'Al Green',                        'Let''s Stay Together',      198000, 'https://example.com/covers/20.jpg');

INSERT INTO episode_tracks (episode_id, position, track_id) VALUES
    (1, 1, 1),
--  (1, 1, 2), intentional breakage
    (1, 2, 3),
    (1, 3, 3), -- repeat song
    (1, 4, 17),
    (2, 1, 2);

-- The rest of the tracklists (episode ids 1-10 follow the order of the episodes INSERT above).
INSERT INTO episode_tracks (episode_id, position, track_id) VALUES
    -- 2: best of fakemink (position 1 is above)
    (2, 2, 4),
    (2, 3, 1),
    (2, 4, 3),
    -- 3: Wall of Sound
    (3, 1, 5),
    (3, 2, 6),
    (3, 3, 8),
    -- 4: (no title)
    (4, 1, 6),
    (4, 2, 8),
    (4, 3, 5),
    -- 5: Recorded in a Dorm Room
    (5, 1, 9),
    (5, 2, 10),
    (5, 3, 11),
    -- 6: Local Openers Night
    (6, 1, 11),
    (6, 2, 12),
    (6, 3, 9),
    -- 7: West African Highlife
    (7, 1, 13),
    (7, 2, 16),
    -- 8: Brazil in the Seventies
    (8, 1, 14),
    (8, 2, 15),
    -- 9: Slow Jams for the Snow
    (9, 1, 20),
    (9, 2, 18),
    (9, 3, 17),
    -- 10: Philly Soul Hour
    (10, 1, 18),
    (10, 2, 19),
    (10, 3, 17);
