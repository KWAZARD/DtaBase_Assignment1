
-- сte
with game_full_info as(
	
	
	select g.gameid, 
	g.genre, 
	g.price, 
	g.title,
	gp.GameID,
	gp.PurchaseID,
    gp.GamerID,
    gp.PurchaseDate,
    gp.Platform 
	
	from Games g
	join gamepurchases gp
	on g.GameID = gp.GameID
	
	join developers d 
	on d.DeveloperID = g.DeveloperID
	
),
gamer_games_info as(
	select
		gfi.GamerID,
	    g.Username,
	    g.Email,
	    g.Country,
		gfi.genre, 
		gfi.price, 
		gfi.title as GameTitle,
		gfi.PurchaseID,
	    gfi.PurchaseDate,
	    gfi.Platform    
	from gamers g 
	join game_full_info gfi
	on g.gamerid = gfi.gamerid
	where gfi.purchasedate > '2024-08-28'
	order by gfi.purchasedate desc
)
select *
from gamer_games_info



-- union

select * 
from gamers 
union 
select * 
from consolegamers

-- joins that is left to do

select 
	gp.GameID,
	gp.PurchaseID,
    gp.GamerID,
    g.username,
    gp.PurchaseDate,
    gp.Platform 
	
from ConsoleGamers g
right join gamepurchases gp
on g.consolegamerid  = gp.GameID

select 
	gp.GameID,
	gp.PurchaseID,
    gp.GamerID,
    g.username,
    gp.PurchaseDate,
    gp.Platform 
	
from ConsoleGamers g
left join gamepurchases gp
on g.consolegamerid  = gp.GameID	
	


select *
from games g 
left join gamepurchases gp
on g.gameid = gp.gameid 

	
	
	
DROP TABLE IF EXISTS GamePurchases;
DROP TABLE IF EXISTS Games;
DROP TABLE IF EXISTS Gamers;
DROP TABLE IF EXISTS ConsoleGamers;
DROP TABLE IF EXISTS Developers;

create TABLE Gamers (
    GamerID SERIAL PRIMARY KEY, 
    Username VARCHAR(50),
    Email VARCHAR(100),
    Country VARCHAR(50)
);


CREATE TABLE Games (
    GameID SERIAL PRIMARY KEY,
    DeveloperID int,
    Title VARCHAR(100),
    Genre VARCHAR(50),
    Price DECIMAL(10, 2)
);


CREATE TABLE GamePurchases (
    PurchaseID SERIAL PRIMARY KEY,
    GamerID INT,
    GameID INT,
    PurchaseDate DATE,
    Platform VARCHAR(20)
);
CREATE TABLE Developers (
    DeveloperID SERIAL PRIMARY KEY,
    StudioName VARCHAR(100),
    Headquarters VARCHAR(100),
    FoundedYear INT
);

CREATE TABLE ConsoleGamers (
    ConsoleGamerID SERIAL PRIMARY KEY, 
    Username VARCHAR(50),
    Email VARCHAR(100),
    Country VARCHAR(50)
);





INSERT INTO ConsoleGamers (Username, Email, Country) VALUES
('Kratos_UA', 'kratos.god@example.com', 'Україна'),
('MarioBro', 'mario@example.com', 'Італія'),
('SonicSpeed', 'sonic.blue@example.com', 'Японія'),
('Rostik', 'rostik@example.com', 'Україна'),
('PixelQueen', 'pixel.queen@example.com', 'Польща'), -- Спеціально додав твою дівчину з першої таблиці для тесту дублікатів
('MasterChief', 'chief117@example.com', 'США');



INSERT INTO Developers (StudioName, Headquarters, FoundedYear) VALUES
('CD Projekt Red', 'Польща', 2002),
('Valve', 'США', 1996),
('FromSoftware', 'Японія', 1986),
('Supergiant Games', 'США', 2009);

INSERT INTO Gamers (Username, Email, Country) VALUES
('CyberVanya', 'vanya.cyber@example.com', 'Україна'),
('PixelQueen', 'pixel.queen@example.com', 'Польща'),
('ShadowNinja', 'ninja99@example.com', 'США'),
('Alex_UA', 'alex.games@example.com', 'Україна'),
('LaraCrafted', 'lara.c@example.com', 'Велика Британія');

INSERT INTO Games (Title, Genre, Price, DeveloperID) VALUES
('The Witcher 3: Wild Hunt', 'RPG', 29.99, 1),
('Cyberpunk 2077', 'RPG', 59.99, 1),
('Counter-Strike 2', 'Shooter', 14.99, 2),
('Elden Ring', 'Action RPG', 59.99, 3),
('Detroid', 'Choice game', 20.22, 5),
('Hades II', 'Rogue-like', 24.99, 4);

INSERT INTO GamePurchases (GamerID, GameID, PurchaseDate, Platform) VALUES
(1, 1, '2024-08-28', 'PC'),
(1, 2, '2024-09-01', 'PC'),
(2, 4, '2024-08-29', 'PlayStation 5'),
(3, 2, '2024-08-30', 'Xbox Series X'),
(3, 3, '2024-08-30', 'PC'),
(4, 1, '2024-08-31', 'PC'),
(4, 6, '2024-09-02', 'PC'),
(5, 4, '2024-08-28', 'PlayStation 5'),
(5, 6, '2024-08-29', 'Nintendo Switch'),
(5, 6, '2024-09-29', 'Nintendo Switch'),
(2, 2, '2024-09-01', 'PlayStation 5');