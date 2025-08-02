
CREATE DATABASE GamingPlatform;
-- DROP DATABASE GamingPlatform ;
USE GamingPlatform;


CREATE TABLE Players (
    player_id INT PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100),
    country VARCHAR(50),
    registration_date DATE,
    level VARCHAR(20)
);

INSERT INTO Players VALUES
(1, 'ShadowWolf', 'wolf1@email.com', 'USA', '2023-01-15', 'Silver'),
(2, 'PixelQueen', 'queen@email.com', 'Canada', '2023-01-20', 'Bronze'),
(3, 'Blaze99', 'blaze@email.com', 'UK', '2023-02-01', 'Gold'),
(4, 'AceHunter', 'ace@email.com', 'India', '2023-02-15', 'Gold'),
(5, 'NoobMaster', 'noob@email.com', 'USA', '2023-03-05', 'Bronze'),
(6, 'EliteSniper', 'elite@email.com', 'Germany', '2023-03-10', 'Silver'),
(7, 'CyberNinja', 'cyber@email.com', 'Japan', '2023-03-20', 'Silver'),
(8, 'DarkRider', 'dark@email.com', 'France', '2023-03-25', 'Silver'),
(9, 'SpeedDemon', 'speed@email.com', 'Brazil', '2023-04-01', 'Bronze'),
(10, 'FlameThrower', 'flame@email.com', 'Italy', '2023-04-10', 'Gold'),
(11, 'StarDust', 'star@email.com', 'USA', '2023-04-15', 'Gold'),
(12, 'RogueBot', 'rogue@email.com', 'Russia', '2023-04-20', 'Bronze'),
(13, 'KingPin', 'king@email.com', 'Canada', '2023-05-01', 'Silver'),
(14, 'QueenBee', 'bee@email.com', 'UK', '2023-05-05', 'Silver'),
(15, 'NightHawk', 'hawk@email.com', 'Germany', '2023-05-15', 'Silver'),
(16, 'FlashFire', 'flash@email.com', 'Japan', '2023-05-20', 'Gold'),
(17, 'RiderX', 'riderx@email.com', 'France', '2023-06-01', 'Bronze'),
(18, 'PixelGhost', 'ghost@email.com', 'Brazil', '2023-06-05', 'Silver'),
(19, 'ThunderZ', 'thunder@email.com', 'Italy', '2023-06-15', 'Gold'),
(20, 'IronClad', 'iron@email.com', 'India', '2023-06-20', 'Gold');
select *from Players;

CREATE TABLE Games (
    game_id INT PRIMARY KEY,
    title VARCHAR(100),
    genre VARCHAR(50),
    release_year INT,
    developer VARCHAR(50),
    platform VARCHAR(30)
);
INSERT INTO Games (game_id, title, genre, release_year, developer, platform) VALUES
(1, 'Valor Legends', 'RPG', 2021, 'Century Games', 'PC'),
(2, 'Cyber Siege', 'Shooter', 2022, 'NeoTech', 'PC'),
(3, 'Space Drift', 'Racing', 2020, 'Galactic Studios', 'Xbox'),
(4, 'BattleWorld', 'Strategy', 2023, 'StormForge', 'PlayStation'),
(5, 'SkyForge', 'Adventure', 2021, 'Skyward Devs', 'PC'),
(6, 'Quantum Rush', 'Shooter', 2022, 'ByteBlasters', 'Xbox'),
(7, 'Shadow Tactics', 'Stealth', 2019, 'Kunoichi Games', 'PC'),
(8, 'Nightfall', 'Horror', 2023, 'Darkroom Studios', 'PC'),
(9, 'Runic Realms', 'Fantasy', 2020, 'MysticCore', 'PlayStation'),
(10, 'DriftMaster', 'Racing', 2023, 'NitroLoop', 'PC'),
(11, 'Pixel Clash', 'Arcade', 2018, 'RetroPlay', 'PC'),
(12, 'Rocket Blitz', 'Arcade', 2019, 'BlastWorks', 'Switch'),
(13, 'Alien Arena', 'Shooter', 2022, 'SpaceLabs', 'PC'),
(14, 'Mystic Hills', 'Adventure', 2021, 'Leaf Studios', 'Xbox'),
(15, 'Crimson War', 'Strategy', 2020, 'Warfront', 'PC'),
(16, 'Monster Mash', 'Fantasy', 2023, 'BeastCraft', 'PlayStation'),
(17, 'Turbo Force', 'Racing', 2021, 'Velocity Inc.', 'PC'),
(18, 'Nova Riders', 'Sci-Fi', 2022, 'Quantum Edge', 'Xbox'),
(19, 'Arena 99', 'Shooter', 2023, 'Precision Code', 'PC'),
(20, 'BattleRift', 'MOBA', 2020, 'CoreByte', 'PC');
select *from Games;

CREATE TABLE Matches (
    match_id INT PRIMARY KEY,
    game_id INT,
    match_date DATETIME,
    match_type VARCHAR(30),
    duration_minutes INT,
    winner_player_id INT,
    FOREIGN KEY (game_id) REFERENCES Games(game_id),
    FOREIGN KEY (winner_player_id) REFERENCES Players(player_id)
);

INSERT INTO Matches (match_id, game_id, match_date, match_type, duration_minutes, winner_player_id) VALUES
(1, 1, '2023-04-01 15:30:00', 'Ranked', 32, 3),
(2, 2, '2023-04-02 12:00:00', 'Casual', 18, 1),
(3, 3, '2023-04-03 14:45:00', 'Ranked', 25, 5),
(4, 4, '2023-04-04 16:10:00', 'Tournament', 40, 7),
(5, 5, '2023-04-05 11:30:00', 'Casual', 28, 2),
(6, 6, '2023-04-06 09:50:00', 'Ranked', 36, 6),
(7, 7, '2023-04-07 18:15:00', 'Tournament', 50, 4),
(8, 8, '2023-04-08 20:00:00', 'Ranked', 20, 10),
(9, 9, '2023-04-09 17:25:00', 'Casual', 27, 13),
(10, 10, '2023-04-10 14:35:00', 'Tournament', 42, 14),
(11, 11, '2023-04-11 08:10:00', 'Casual', 15, 11),
(12, 12, '2023-04-12 21:20:00', 'Ranked', 33, 12),
(13, 13, '2023-04-13 19:30:00', 'Casual', 29, 8),
(14, 14, '2023-04-14 22:00:00', 'Tournament', 47, 9),
(15, 15, '2023-04-15 13:45:00', 'Ranked', 26, 16),
(16, 16, '2023-04-16 16:50:00', 'Casual', 19, 17),
(17, 17, '2023-04-17 10:05:00', 'Ranked', 31, 15),
(18, 18, '2023-04-18 14:30:00', 'Tournament', 39, 19),
(19, 19, '2023-04-19 15:40:00', 'Casual', 22, 20),
(20, 20, '2023-04-20 11:55:00', 'Ranked', 30, 18);
select *from Matches;

CREATE TABLE Scores (
    score_id INT PRIMARY KEY,
    match_id INT,
    player_id INT,
    score INT,
    rank_of_player INT,
    performance_rating INT,
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);
INSERT INTO Scores (score_id, match_id, player_id, score, rank_of_player, performance_rating) VALUES
(1, 1, 3, 1500, 1, 95),
(2, 2, 1, 900, 1, 88),
(3, 3, 5, 1100, 1, 90),
(4, 4, 7, 1400, 1, 85),
(5, 5, 2, 950, 1, 80),
(6, 6, 6, 1320, 1, 92),
(7, 7, 4, 1350, 1, 89),
(8, 8, 10, 1250, 1, 87),
(9, 9, 13, 980, 1, 77),
(10, 10, 14, 1420, 1, 94),
(11, 11, 11, 700, 1, 70),
(12, 12, 12, 1200, 1, 91),
(13, 13, 8, 1010, 1, 86),
(14, 14, 9, 1080, 1, 83),
(15, 15, 16, 1500, 1, 96),
(16, 16, 17, 850, 1, 78),
(17, 17, 15, 1120, 1, 90),
(18, 18, 19, 1330, 1, 93),
(19, 19, 20, 970, 1, 88),
(20, 20, 18, 1180, 1, 89);
select *from Scores;

CREATE TABLE Achievements (
    achievement_id INT PRIMARY KEY,
    player_id INT,
    game_id INT,
    title VARCHAR(100),
    description TEXT,
    achieved_date DATE,
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    FOREIGN KEY (game_id) REFERENCES Games(game_id)
);
INSERT INTO Achievements (achievement_id, player_id, game_id, title, description, achieved_date) VALUES
(1, 1, 1, 'Sharp Shooter', '100% accuracy in one match', '2023-04-01'),
(2, 2, 2, 'Quick Draw', 'Fastest kill in 10 seconds', '2023-04-02'),
(3, 3, 3, 'Survivor', 'No deaths in a match', '2023-04-03'),
(4, 4, 4, 'Mastermind', 'Top strategy ranking', '2023-04-04'),
(5, 5, 5, 'Adventurer', 'Explored 100% map', '2023-04-05'),
(6, 6, 6, 'Sniper Elite', '10 headshots in a game', '2023-04-06'),
(7, 7, 7, 'Stealth Mode', 'Never detected', '2023-04-07'),
(8, 8, 8, 'Fearless', 'Won in horror mode', '2023-04-08'),
(9, 9, 9, 'Realm King', 'All bosses defeated', '2023-04-09'),
(10, 10, 10, 'Drift Legend', 'Perfect drift score', '2023-04-10'),
(11, 11, 11, 'Pixel Pro', 'Top arcade scorer', '2023-04-11'),
(12, 12, 12, 'Rocket Racer', '3 wins in a row', '2023-04-12'),
(13, 13, 13, 'Alien Slayer', '20 kills', '2023-04-13'),
(14, 14, 14, 'Explorer', 'Completed side quests', '2023-04-14'),
(15, 15, 15, 'Warlord', 'Captured all zones', '2023-04-15'),
(16, 16, 16, 'Beast Master', 'Tamed all monsters', '2023-04-16'),
(17, 17, 17, 'Turbo God', 'Fastest lap', '2023-04-17'),
(18, 18, 18, 'Galaxy Hero', 'Won space war', '2023-04-18'),
(19, 19, 19, 'Ultimate Shooter', 'Highest KD ratio', '2023-04-19'),
(20, 20, 20, 'Champion', 'MVP of match', '2023-04-20');
select *from Achievements;

CREATE TABLE Friends (
    friend_id INT PRIMARY KEY,
    player_id INT,
    friend_player_id INT,
    since_date DATE,
    status VARCHAR(20),
    interaction_level INT,
    FOREIGN KEY (player_id) REFERENCES Players(player_id),
    FOREIGN KEY (friend_player_id) REFERENCES Players(player_id)
);
INSERT INTO Friends (friend_id, player_id, friend_player_id, since_date, status, interaction_level) VALUES
(1, 1, 2, '2023-01-15', 'Accepted', 7),
(2, 1, 3, '2023-01-16', 'Accepted', 8),
(3, 2, 4, '2023-01-17', 'Accepted', 6),
(4, 3, 5, '2023-01-18', 'Blocked', 1),
(5, 4, 6, '2023-01-19', 'Accepted', 5),
(6, 5, 7, '2023-01-20', 'Pending', 3),
(7, 6, 8, '2023-01-21', 'Accepted', 9),
(8, 7, 9, '2023-01-22', 'Accepted', 4),
(9, 8, 10, '2023-01-23', 'Accepted', 6),
(10, 9, 11, '2023-01-24', 'Accepted', 7),
(11, 10, 12, '2023-01-25', 'Accepted', 2),
(12, 11, 13, '2023-01-26', 'Accepted', 8),
(13, 12, 14, '2023-01-27', 'Accepted', 4),
(14, 13, 15, '2023-01-28', 'Accepted', 7),
(15, 14, 16, '2023-01-29', 'Pending', 3),
(16, 15, 17, '2023-01-30', 'Accepted', 5),
(17, 16, 18, '2023-01-31', 'Accepted', 6),
(18, 17, 19, '2023-02-01', 'Accepted', 7),
(19, 18, 20, '2023-02-02', 'Accepted', 4),
(20, 19, 1, '2023-02-03', 'Accepted', 9);
select *from Friends;

CREATE TABLE Participant_in (
    match_id INT,
    player_id INT,
    PRIMARY KEY (match_id, player_id),
    FOREIGN KEY (match_id) REFERENCES Matches(match_id),
    FOREIGN KEY (player_id) REFERENCES Players(player_id)
);

INSERT INTO Participant_in (match_id,player_id) VALUES
 (1, 1), (1, 2), (1, 3), (1, 4),
 (2, 1), (2, 3), (2, 5), (2, 6),
 (3, 5), (3, 2), (3, 7), (3, 8),
 (4, 7), (4, 4), (4, 9), (4, 10),
 (5, 2), (5, 6), (5, 11), (5, 12),
 (6, 6), (6, 3), (6, 13), (6, 14),
 (7, 4), (7, 5), (7, 15), (7, 16),
 (8, 10), (8, 6), (8, 17), (8, 18),
 (9, 13), (9, 7), (9, 19), (9, 20),
 (10, 14), (10, 9), (10, 11), (10, 12),
 (11, 11), (11, 15), (11, 2), (11, 18),
 (12, 12), (12, 8), (12, 16), (12, 20),
 (13, 8), (13, 13), (13, 4), (13, 9),
 (14, 9), (14, 10), (14, 1), (14, 6),
 (15, 16), (15, 7), (15, 5), (15, 12),
 (16, 17), (16, 3), (16, 14), (16, 20),
 (17, 15), (17, 2), (17, 10), (17, 11),
 (18, 19), (18, 16), (18, 1), (18, 5),
 (19, 20), (19, 6), (19, 8), (19, 9),
 (20, 18), (20, 13), (20, 17), (20, 14);
 SELECT *FROM Participant_in;
-- 1 
Update Matches SET match_type='Ranked' WHERE match_id=3;
-- 2
SELECT username FROM Players WHERE username Like 'S%';
-- 3
SELECT * FROM Games WHERE release_year > 2020 and platform ="PC";
-- 4 
SELECT player_id,description,game_id FROM Achievements WHERE title='Mastermind' or title='fearless' ;
-- 5
SELECT * FROM Matches WHERE match_date > '2023-04-01';

-- 6 Sorts the players in descending order of their average score
SELECT username, AVG(s.score) AS avg_score
FROM Players p JOIN Scores s ON p.player_id = s.player_id
GROUP BY p.username
ORDER BY avg_score DESC ;

-- 7 Get all players who have scored above 1000 points
SELECT P.username, S.score
FROM Players P
JOIN Scores S ON P.player_id = S.player_id
WHERE S.score > 1000;

-- 8 Get the details of players who have been friends with player 1
SELECT P.username, F.since_date
FROM Players P
JOIN Friends F ON P.player_id = F.friend_player_id
WHERE F.player_id = 1;

-- 9 Find all players who have not yet achieved any achievements
SELECT username
FROM Players P
JOIN Achievements A ON P.player_id = A.player_id
WHERE A.achievement_id IS NULL;

-- 10 Find all players who participated in more than 3 matches
SELECT player_id, COUNT(*) AS match_count
FROM Participant_in
GROUP BY player_id
HAVING COUNT(*) > 3;

-- 11 Find players who have no friends
SELECT p.player_id, p.username
FROM Players p
WHERE p.player_id NOT IN (
  SELECT player_id FROM Friends
);

-- 12 List games that have never been played in any match
SELECT game_id,title,genre
FROM Games 
WHERE game_id NOT IN(
SELECT game_id FROM Matches);

-- 13 Find top 10 players with the highest average performance rating
SELECT p.player_id, p.username, 
       ROUND(AVG(s.performance_rating), 2) AS avg_rating
FROM Players p
JOIN Scores s ON p.player_id = s.player_id
GROUP BY p.player_id, p.username
ORDER BY avg_rating DESC
LIMIT 10;

-- 14 Show the number of matches played each day
SELECT match_id,match_date, COUNT(*) AS total_matches -- (*) count rows
FROM Matches
GROUP BY match_id,match_date
ORDER BY match_date;

-- 15 Unique features(Night Owl Badge to identify players who frequently play late at night (after 10 PM).
SELECT winner_player_id, COUNT(*) AS late_night_matches
FROM Matches
WHERE HOUR(match_date) >= 22
GROUP BY winner_player_id
ORDER BY late_night_matches DESC;



    
   




















