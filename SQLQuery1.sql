create DATABASE GameVauly
use GameVAULY

create TABLE developers (
 id INT IDENTITY(1,1) PRIMARY KEY,
 company_name NVARCHAR(100) NOT NULL,
 country NVARCHAR(50) NOT NULL,
 founded_year INT
);

CREATE TABLE games (
    id INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    release_date DATE,
    rating DECIMAL(3,1), -- 10 üzerinden 8.5 gibi
    developer_id INT NOT NULL,

    CONSTRAINT fk_games_developer
        FOREIGN KEY (developer_id)
        REFERENCES developers(id)
        ON DELETE CASCADE
);
CREATE TABLE genres (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(50) NOT NULL,
    description NVARCHAR(255)
);

CREATE TABLE games_genres (
    id INT IDENTITY(1,1) PRIMARY KEY,
    game_id INT NOT NULL,
    genre_id INT NOT NULL,

    CONSTRAINT fk_gamegenres_game
        FOREIGN KEY (game_id)
        REFERENCES games(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_gamegenres_genre
        FOREIGN KEY (genre_id)
        REFERENCES genres(id)
        ON DELETE CASCADE,

    CONSTRAINT uq_game_genre UNIQUE (game_id, genre_id)
);


INSERT INTO developers (company_name, country, founded_year) VALUES
('CD Projekt Red', 'Poland', 2002),
('Rockstar Games', 'USA', 1998),
('Bethesda', 'USA', 1986),
('Ubisoft', 'France', 1986),
('Valve', 'USA', 1996);

INSERT INTO genres (name, description) VALUES
('RPG', 'Rol yapma oyunları'),
('Open World', 'Açık dünya oyunları'),
('Horror', 'Korku temalı oyunlar'),
('FPS', 'Birinci şahıs nişancı'),
('Sports', 'Spor oyunları');


INSERT INTO games (title, price, release_date, rating, developer_id) VALUES
('The Witcher 3', 799.99, '2015-05-19', 9.5, 1),
('Cyberpunk 2077', 699.99, '2020-12-10', 8.0, 1),
('GTA V', 899.99, '2013-09-17', 9.7, 2),
('Red Dead Redemption 2', 999.99, '2018-10-26', 9.8, 2),
('Skyrim', 499.99, '2011-11-11', 9.4, 3),
('Fallout 4', 599.99, '2015-11-10', 8.8, 3),
('Assassins Creed Valhalla', 749.99, '2020-11-10', 8.6, 4),
('Far Cry 6', 649.99, '2021-10-07', 7.9, 4),
('CS GO', 0.00, '2012-08-21', 9.0, 5),
('Half Life Alyx', 899.99, '2020-03-23', 9.6, 5);

INSERT INTO games_genres (game_id, genre_id) VALUES
(1,1),(1,2),      -- Witcher 3 → RPG, Open World
(2,1),(2,2),      -- Cyberpunk → RPG, Open World
(3,2),            -- GTA V → Open World
(4,2),            -- RDR2 → Open World
(5,1),            -- Skyrim → RPG
(6,1),            -- Fallout 4 → RPG
(7,2),            -- AC Valhalla → Open World
(8,4),            -- Far Cry 6 → FPS
(9,4),            -- CS GO → FPS
(10,4);           -- Half Life Alyx → FPS

UPDATE games
SET price = price * 0.90;

UPDATE games
SET rating = 9.0
WHERE title = 'Cyberpunk 2077';

DELETE FROM games
WHERE title = 'Far Cry 6';

SELECT g.title, g.price, d.company_name
FROM games g
JOIN developers d ON g.developer_id = d.id;

SELECT g.title, g.rating
FROM games g
JOIN games_genres gg ON g.id = gg.game_id
JOIN genres gr ON gg.genre_id = gr.id
WHERE gr.name = 'RPG';

SELECT title, price
FROM games
WHERE price > 500
ORDER BY price DESC;

SELECT title
FROM games
WHERE title LIKE '%War%';
















