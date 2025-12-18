CREATE TABLE `developers`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `company_name` VARCHAR(255) NOT NULL,
    `country` VARCHAR(255) NOT NULL,
    `founded_year` INT NOT NULL,
    `new_column` BIGINT NOT NULL
);
CREATE TABLE `games`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `title` VARCHAR(255) NOT NULL,
    `price` DECIMAL(8, 2) NOT NULL,
    `relese_Date` DATE NOT NULL,
    `rating` DECIMAL(8, 2) NOT NULL,
    `developer_id` INT NOT NULL
);
CREATE TABLE `genres`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255) NOT NULL,
    `description` VARCHAR(255) NOT NULL
);
CREATE TABLE `games_genres`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `game_id` INT NOT NULL,
    `genre_İd` INT NOT NULL
);
ALTER TABLE
    `games` ADD CONSTRAINT `games_id_foreign` FOREIGN KEY(`id`) REFERENCES `developers`(`id`);
ALTER TABLE
    `games_genres` ADD CONSTRAINT `games_genres_genre_İd_foreign` FOREIGN KEY(`genre_İd`) REFERENCES `genres`(`id`);
ALTER TABLE
    `games` ADD CONSTRAINT `games_id_foreign` FOREIGN KEY(`id`) REFERENCES `games_genres`(`id`);