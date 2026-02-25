USE art_gallery;

-- 1. Insert Artists
INSERT INTO artist (artist_id, fname, mname, lname, dob, dod, country, local) VALUES
(1, 'Vincent', NULL, 'van Gogh', 1853, 1890, 'France', 'n'),
(2, 'Rembrandt', 'Harmenszoon', 'van Rijn', 1606, 1669, 'Netherlands', 'n'),
(3, 'Leonardo', NULL, 'da Vinci', 1452, 1519, 'Italy', 'n'),
(4, 'Venture', 'Lonzo', 'Coy', 1965, NULL, 'United States', 'y'),
(5, 'Deborah', NULL, 'Gill', 1970, NULL, 'United States', 'y'),
(6, 'Claude', NULL, 'Monet', 1840, 1926, 'France', 'n'),
(7, 'Pablo', NULL, 'Picasso', 1904, 1973, 'Spain', 'n'),
(8, 'Michelangelo', 'di Lodovico', 'Simoni', 1475, 1564, 'Italy', 'n');

-- 2. Insert Artworks (linked to artist_id)
INSERT INTO artwork (artwork_id, title, year, period, type, file, artist_id) VALUES
(1, 'Irises', 1889, 'Impressionism', 'Oil', 'irises.jpg', 1),
(2, 'The Starry Night', 1889, 'Post-Impressionism', 'Oil', 'starrynight.jpg', 1),
(3, 'Sunflowers', 1888, 'Post-Impressionism', 'Oil', 'sunflowers.jpg', 1),
(4, 'Night Watch', 1642, 'Baroque', 'Oil', 'nightwatch.jpg', 2),
(5, 'Storm on the Sea of Galilee', 1633, 'Dutch Golden Age', 'Oil', 'stormgalilee.jpg', 2),
(6, 'Head of a Woman', 1508, 'High Renaissance', 'Oil', 'headwoman.jpg', 3),
(7, 'Last Supper', 1498, 'Renaissance', 'Tempra', 'lastsupper.jpg', 3),
(8, 'Mona Lisa', 1517, 'Renaissance', 'Oil', 'monalisa.jpg', 3),
(9, 'Hillside Stream', 2005, 'Modern', 'Oil', 'hillsidestream.jpg', 4),
(10, 'Old Barn', 1992, 'Modern', 'Oil', 'oldbarn.jpg', 4),
(11, 'Beach Baby', 1999, 'Modern', 'Watercolor', 'beachbaby.jpg', 5),
(12, 'Women in the Garden', 1866, 'Impressionism', 'Oil', 'womengarden.jpg', 6),
(13, 'Old Guitarist', 1904, 'Modern', 'Oil', 'guitarist.jpg', 7);

-- 3. Insert Keywords
INSERT INTO keyword (keyword_id, keyword) VALUES
(1, 'flowers'), (2, 'blue'), (3, 'landscape'), (4, 'girl'), (5, 'people'),
(6, 'battle'), (7, 'boat'), (8, 'water'), (9, 'Christ'), (10, 'food'), (11, 'baby');

-- 4. Link Artworks to Keywords (Linking Table)
INSERT INTO artwork_keyword (artwork_id, keyword_id) VALUES
(1, 1), (2, 2), (2, 3), (3, 1), (4, 4), (4, 5), (4, 6), (5, 7), (5, 8), (5, 5), (5, 9),
(6, 4), (6, 5), (7, 10), (7, 5), (7, 9), (8, 4), (8, 5), (9, 8), (9, 3), (10, 3),
(11, 8), (11, 5), (11, 11), (12, 3), (12, 5), (12, 1), (13, 2), (13, 5);
