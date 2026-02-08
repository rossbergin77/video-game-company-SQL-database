drop schema if exists studio;

CREATE DATABASE IF NOT EXISTS studio;

USE studio;

create table if not exists Department
(
department_ID int auto_increment not null,
department_name varchar(20),
budget decimal(10,2),
primary key(department_ID)
);

insert into department(department_name, budget) values
('Audio','200000'),
('Visual Effects','350000'),
('Marketing','150000'),
('Human Resources','120000'),
('ResearchDevelopment','500000'),
('Sales','300000'),
('Customer Support','180000'),
('Information Tech','400000'),
('Legal','220000'),
('Finance','275000'),
('Production','450000'),
('Quality Assurance','160000'),
('Logistics','210000'),
('Public Relations','130000'),
('Design','240000'),
('Security','190000'),
('Operations','380000'),
('Training','140000'),
('Procurement','230000'),
('Administration','170000');

create table if not exists Employee
(
employee_ID int auto_increment not null,
fname varchar(20),
lname varchar(20),
street varchar(20),
town varchar(20),
county enum("Antrim", "Armagh", "Carlow", "Cavan", "Clare", "Cork", "Derry", "Donegal", "Down", "Dublin", "Fermanagh", "Galway", "Kerry", "Kildare", "Kilkenny", "Laois", "Leitrim", "Limerick",
"Longford", "Louth", "Mayo", "Meath", "Monaghan", "Offaly", "Roscommon", "Sligo",
"Tipperary", "Tyrone", "Waterford", "Westmeath", "Wexford", "Wicklow") not null,
job_title varchar(20),
hire_date date,
salary decimal(10,2),
department_ID int,
primary key (employee_ID),
foreign key(department_ID) references Department(department_ID)
on update cascade
on delete no action
);

INSERT INTO employee (fname, lname, street, town, county, job_title, hire_date, salary, department_ID) VALUES
('John','Murphy','Oak Road','Dundalk','Louth','Technician','2021-04-12',42000.00,1),
('Sarah','O Brien','Main St','Bray','Wicklow','Manager','2020-09-01',55000.00,2),
('Patrick','Gallagher','High St','Sligo','Sligo','Engineer','2022-01-25',48000.00,3),
('Emma','Walsh','Church Rd','Navan','Meath','Clerk','2019-03-14',35000.00,4),
('Michael','Byrne','Green Lane','Tralee','Kerry','Supervisor','2018-07-30',47000.00,5),
('Aoife','Doyle','River View','Letterkenny','Donegal','Analyst','2023-06-10',39000.00,6),
('Liam','Kelly','Mill Road','Tuam','Galway','Technician','2021-11-05',41000.00,7),
('Ciara','Smith','Park Ave','Cork City','Cork','HR Assistant','2020-01-20',36000.00,8),
('Sean','Maguire','Station Rd','Armagh','Armagh','Engineer','2022-08-18',49500.00,9),
('Niamh','Reilly','Harbour St','Skerries','Dublin','Designer','2019-12-02',44000.00,10),
('Kevin','Finnegan','Meadow Lane','Carlow','Carlow','Analyst','2023-02-14',38500.00,11),
('Orla','Lynch','Chapel St','Portlaoise','Laois','Technician','2021-05-27',40500.00,12),
('Daniel','O Connor','Beech Rd','Killarney','Kerry','Manager','2018-10-11',56500.00,13),
('Sophie','McCann','Bridge St','Clones','Monaghan','Clerk','2022-03-03',34500.00,14),
('Brian','Fitzpatrick','College Rd','Athlone','Westmeath','Engineer','2020-06-23',47000.00,15),
('Eimear','Kavanagh','Lake View','Wexford','Wexford','Designer','2021-09-15',43000.00,16),
('Conor','Donnelly','Hillcrest','Ennis','Clare','Supervisor','2019-04-08',46000.00,17),
('Maeve','Healy','Forest Lane','Banbridge','Down','HR Assistant','2023-01-12',35500.00,18),
('Shane','Quinn','Riverside','Omagh','Tyrone','Engineer','2022-05-19',48500.00,19),
('Fiona','Brennan','Lime St','Waterford','Waterford','Technician','2020-08-28',39500.00,20);


create table if not exists Game
(
game_ID int auto_increment not null,
title varchar(255),
department_ID int,
primary key (game_ID),
foreign key (department_ID) references Department(department_ID)
on update cascade
on delete no action
);

INSERT INTO Game (title, department_ID) VALUES
('Starfall Odyssey', 1),
('Crimson Arena', 2),
('Mystic Realms', 5),
('Galactic Drift', 8),
('Shadowborne Legacy', 11),
('Infinite Circuit', 12),
('Chrono Vanguard', 15),
('Echoes of Arcanum', 17),
('Steel Horizon', 1),
('Dragonspire Chronicles', 2),
('Nebula Raiders', 5),
('Phantom Protocol', 8),
('Runebound Origins', 11),
('Solarfront Tactics', 12),
('Vortex Ascension', 15),
('Moonveil Kingdoms', 17),
('Titanforge Wars', 1),
('Quantum Paradox', 2),
('Emberfall Legends', 5),
('Skyreach Expedition', 8);

create table if not exists Asset
(
asset_ID int auto_increment not null,
asset_type enum('audio','model','texture'),
date_created date,
primary key(asset_ID)
);

INSERT INTO Asset (asset_type, date_created) VALUES
('audio', '2023-01-05'),
('model', '2023-01-06'),
('texture', '2023-01-07'),
('audio', '2023-02-10'),
('model', '2023-02-15'),
('texture', '2023-02-20'),
('audio', '2023-03-01'),
('model', '2023-03-04'),
('texture', '2023-03-10'),
('audio', '2023-04-02'),
('model', '2023-04-05'),
('texture', '2023-04-12'),
('audio', '2023-05-01'),
('model', '2023-05-03'),
('texture', '2023-05-07'),
('audio', '2023-06-14'),
('model', '2023-06-18'),
('texture', '2023-06-25'),
('audio', '2023-07-02'),
('model', '2023-07-05');


create table if not exists WorksOn
(
employee_ID int,
asset_ID int,
minutes int /*storing worked hours as minutes convert to hours in querys*/, 
primary key(employee_ID,asset_ID),
foreign key(employee_ID) references Employee(employee_ID)
on update cascade
on delete no action,
foreign key(asset_ID) references Asset(asset_ID)
on update cascade
on delete no action
);

INSERT INTO WorksOn (employee_ID, asset_ID, minutes) VALUES
(1, 1, 120),
(2, 2, 240),
(3, 3, 180),
(4, 4, 300),
(5, 5, 90),
(6, 6, 450),
(7, 7, 360),
(8, 8, 200),
(9, 9, 150),
(10, 10, 75),
(11, 11, 330),
(12, 12, 420),
(13, 13, 500),
(14, 14, 110),
(15, 15, 260),
(16, 16, 340),
(17, 17, 285),
(18, 18, 95),
(19, 19, 410),
(20, 20, 125);

create table if not exists GameAsset
(
game_ID int,
asset_ID int,
primary key (game_ID,asset_ID),
foreign key(game_ID) references Game(game_ID)
on update cascade
on delete no action,
foreign key(asset_ID) references Asset(asset_ID)
on update cascade
on delete no action
);

INSERT INTO GameAsset (game_ID, asset_ID) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 2),
(2, 4),
(2, 5),
(3, 1),
(3, 6),
(3, 7),
(4, 3),
(4, 8),
(5, 5),
(5, 9),
(6, 6),
(6, 10),
(7, 7),
(7, 11),
(8, 8),
(8, 12),
(9, 9);

create table if not exists GameGenre
(
game_id int,
genre varchar(15),
primary key(game_ID,genre),
foreign key (game_ID) references Game(game_ID)
on update cascade
on delete no action 
);
INSERT INTO GameGenre (game_ID, genre) VALUES
(1, 'RPG'),
(1, 'Adventure'),
(2, 'Action'),
(2, 'Shooter'),
(3, 'Strategy'),
(3, 'Simulation'),
(4, 'Racing'),
(4, 'Sports'),
(5, 'Puzzle'),
(5, 'Casual'),
(6, 'Adventure'),
(6, 'Platformer'),
(7, 'Action'),
(7, 'RPG'),
(8, 'Simulation'),
(8, 'Strategy'),
(9, 'Horror'),
(9, 'Adventure'),
(10, 'Shooter'),
(10, 'Action'),
(11, 'MMO'),
(11, 'RPG'),
(12, 'Fighting'),
(12, 'Action'),
(13, 'Stealth'),
(13, 'Adventure'),
(14, 'Sandbox'),
(14, 'Simulation'),
(15, 'Survival'),
(15, 'Strategy'),
(16, 'Mystery'),
(16, 'Puzzle'),
(17, 'Card'),
(17, 'Casual'),
(18, 'Platformer'),
(18, 'Adventure'),
(19, 'Action'),
(19, 'RPG'),
(20, 'Shooter'),
(20, 'Simulation');

create table if not exists Platform
(
platform_ID int auto_increment not null,
platform_name varchar(20),
manufacturer varchar(20),
primary key (platform_ID)
);

INSERT INTO Platform (platform_name, manufacturer) VALUES
('PlayStation 5', 'Sony'),
('Xbox Series X', 'Microsoft'),
('Nintendo Switch', 'Nintendo'),
('PC', 'Various'),
('PlayStation 4', 'Sony'),
('Xbox One', 'Microsoft'),
('Nintendo 3DS', 'Nintendo'),
('PlayStation 3', 'Sony'),
('Xbox 360', 'Microsoft'),
('Wii U', 'Nintendo'),
('PC VR', 'Various'),
('PlayStation VR', 'Sony'),
('Stadia', 'Google'),
('Luna', 'Amazon'),
('Mac', 'Apple'),
('iOS', 'Apple'),
('Android', 'Google'),
('Steam Deck', 'Valve'),
('Atari VCS', 'Atari'),
('Sega Genesis Mini', 'Sega');

create table if not exists isPlayedOn
(
game_ID int,
platform_ID int,
primary key(game_ID,platform_ID),
foreign key(game_ID) references Game(game_ID)
on update cascade
on delete no action,
foreign key(platform_ID) references Platform(platform_ID)
on update cascade
on delete no action
);

INSERT INTO isPlayedOn (game_ID, platform_ID) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 1),
(6, 2),
(7, 3),
(8, 4),
(9, 1),
(10, 2),
(11, 3),
(12, 4),
(13, 1),
(14, 2),
(15, 3),
(16, 4),
(17, 1),
(18, 2),
(19, 3),
(20, 4);

create table if not exists GameVersion
(
version_ID int auto_increment not null,
version_number int,
game_ID int,
version_date date,
primary key(version_ID),
foreign key(game_ID) references Game(game_ID)
on update cascade
on delete no action
);

INSERT INTO GameVersion (version_number, game_ID, version_date) VALUES
(1, 1, '2023-01-15'),
(1, 2, '2023-02-10'),
(2, 3, '2023-03-05'),
(1, 4, '2023-04-12'),
(4, 5, '2023-05-20'),
(1, 6, '2023-06-15'),
(1, 7, '2023-07-01'),
(3, 8, '2023-08-10'),
(1, 9, '2023-09-05'),
(1, 10, '2023-10-12'),
(6, 11, '2023-11-18'),
(1, 12, '2023-12-05'),
(5, 13, '2024-01-10'),
(1, 14, '2024-02-15'),
(9, 15, '2024-03-12'),
(1, 16, '2024-04-08'),
(3, 17, '2024-05-20'),
(1, 18, '2024-06-25'),
(4, 19, '2024-07-30'),
(1, 20, '2024-08-15');

create table if not exists PatchNotes
(
version_ID int auto_increment not null,
title varchar(20),
summary varchar(500),
detailed_notes varchar(10000),
author varchar(50),
date_changed date,
primary key(version_ID,title),
foreign key(version_ID) references GameVersion(version_ID)
on update cascade
on delete no action
);
INSERT INTO PatchNotes (version_ID, title, summary, detailed_notes, author, date_changed) VALUES
(1, 'Bug Fix 1', 'Fixed minor crash on startup.', 'Resolved a rare crash occurring during launch on certain hardware configurations.', 'DevTeam Alpha', '2023-01-20'),
(2, 'Balance Update', 'Adjusted character stats.', 'Reduced cooldown on abilities and increased defense values for certain characters.', 'DevTeam Alpha', '2023-03-12'),
(3, 'Patch 1.0', 'Initial patch for launch.', 'Implemented bug fixes, optimized performance, and improved UI responsiveness.', 'DevTeam Beta', '2023-02-15'),
(4, 'Graphics Fix', 'Resolved rendering issues.', 'Fixed texture loading problems and improved frame rate on mid-range systems.', 'Graphics Team', '2023-04-18'),
(5, 'Audio Update', 'Improved audio clarity.', 'Corrected volume imbalances and added new sound effects for in-game events.', 'Audio Team', '2023-05-25'),
(6, 'Gameplay Tweak', 'Enhanced combat mechanics.', 'Adjusted hit detection and AI behavior for better game balance.', 'Gameplay Team', '2023-06-20'),
(7, 'Patch 1.1', 'Minor bug fixes.', 'Fixed several stability issues and UI glitches reported by players.', 'DevTeam Alpha', '2023-07-10'),
(8, 'New Features', 'Added new platform support.', 'Integrated game support for additional consoles and improved cross-platform functionality.', 'DevTeam Beta', '2023-08-15'),
(9, 'Optimization', 'Performance improvements.', 'Optimized memory usage and reduced load times across all levels.', 'Optimization Team', '2023-09-12'),
(10, 'Balance Patch', 'Adjusted difficulty.', 'Tweaked enemy AI, resource availability, and skill progression.', 'Gameplay Team', '2023-10-18'),
(11, 'Bug Fix 2', 'Resolved multiplayer sync issues.', 'Fixed desync problems in online matches and improved network stability.', 'Network Team', '2023-11-22'),
(12, 'UI Update', 'Improved interface.', 'Redesigned menus and HUD elements for better accessibility.', 'UI Team', '2023-12-08'),
(13, 'Patch 1.2', 'Minor updates.', 'Fixed localization errors and improved tutorial guidance.', 'DevTeam Gamma', '2024-01-15'),
(14, 'Graphics Upgrade', 'Enhanced visuals.', 'Updated shaders, textures, and lighting for higher visual fidelity.', 'Graphics Team', '2024-02-20'),
(15, 'Patch 2.0', 'Major update.', 'Added new levels, characters, and reworked progression system.', 'DevTeam Alpha', '2024-03-18'),
(16, 'Stability Patch', 'Fixed crash issues.', 'Resolved several memory leaks and rare crashes during gameplay.', 'DevTeam Beta', '2024-04-10'),
(17, 'Bug Fix 3', 'Corrected AI behavior.', 'Addressed pathfinding issues and improved NPC decision-making.', 'Gameplay Team', '2024-05-25'),
(18, 'New Content', 'Added seasonal events.', 'Introduced limited-time challenges, rewards, and new story quests.', 'Content Team', '2024-06-30'),
(19, 'Patch 2.1', 'Minor fixes.', 'Resolved issues reported by players after recent update.', 'DevTeam Alpha', '2024-07-28'),
(20, 'Performance Patch', 'Optimized load times.', 'Reduced level loading times and improved frame rates on older hardware.', 'Optimization Team', '2024-08-15');
