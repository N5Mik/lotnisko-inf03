CREATE DATABASE IF NOT EXISTS lotnisko
	CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE lotnisko;

CREATE TABLE Pasazerowie (
	id_pasazera INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	imie VARCHAR(50) NOT NULL,
	nazwisko VARCHAR(80) NOT NULL,
	email VARCHAR(120) NOT NULL UNIQUE,
	nr_dokumentu VARCHAR(20) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Loty (
	id_lotu INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	numer_lotu VARCHAR(10) NOT NULL UNIQUE,
	skad VARCHAR(60) NOT NULL,
	dokad VARCHAR(60) NOT NULL,
	data_wylotu DATETIME NOT NULL,
	cena DECIMAL(10,2) NOT NULL CHECK (cena >= 0),
	status_lotu ENUM('Dostepny', 'Zakonczony', 'Odwolany') NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Bilety (
	id_biletu INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	id_pasazera INT UNSIGNED NOT NULL,
	id_lotu INT UNSIGNED NOT NULL,
	klasa ENUM('Ekonomiczna', 'Biznes') NOT NULL,
	miejsce VARCHAR(5) NOT NULL,
	UNIQUE (id_pasazera, id_lotu),
	UNIQUE (id_lotu, miejsce),
	FOREIGN KEY (id_pasazera) REFERENCES Pasazerowie(id_pasazera),
	FOREIGN KEY (id_lotu) REFERENCES Loty(id_lotu)
) ENGINE=InnoDB;

CREATE TABLE Bagaze (
	id_bagazu INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	id_biletu INT UNSIGNED NOT NULL,
	waga DECIMAL(5,2) NOT NULL CHECK (waga > 0),
	typ ENUM('Podreczny', 'Rejestrowany') NOT NULL,
	FOREIGN KEY (id_biletu) REFERENCES Bilety(id_biletu)
) ENGINE=InnoDB;

CREATE TABLE Rezerwacje (
	id_rezerwacji INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	id_biletu INT UNSIGNED NOT NULL UNIQUE,
	data_rezerwacji DATE NOT NULL,
	status ENUM('Oplacona', 'Oczekujaca', 'Anulowana') NOT NULL,
	FOREIGN KEY (id_biletu) REFERENCES Bilety(id_biletu)
) ENGINE=InnoDB;

INSERT INTO Pasazerowie (imie, nazwisko, email, nr_dokumentu) VALUES
('Anna', 'Kowalska', 'anna@example.com', 'DEMO001'),
('Adam', 'Nowak', 'adam@example.com', 'DEMO002'),
('Piotr', 'Zielinski', 'piotr@example.com', 'DEMO003'),
('Maria', 'Wisniewska', 'maria@example.com', 'DEMO004'),
('Jakub', 'Lewandowski', 'jakub@example.com', 'DEMO005'),
('Oliwia', 'Wojcik', 'oliwia@example.com', 'DEMO006'),
('Kacper', 'Kaminski', 'kacper@example.com', 'DEMO007');

INSERT INTO Loty (numer_lotu, skad, dokad, data_wylotu, cena, status_lotu) VALUES
('LO101', 'Warszawa', 'Londyn', '2026-12-15 09:30:00', 550.00, 'Dostepny'),
('LO202', 'Warszawa', 'Paryz', '2026-12-16 13:15:00', 880.00, 'Dostepny'),
('LO303', 'Gdansk', 'Rzym', '2026-12-17 10:00:00', 720.00, 'Dostepny'),
('LO404', 'Warszawa', 'Nowy Jork', '2026-12-18 16:20:00', 2600.00, 'Dostepny'),
('LO505', 'Krakow', 'Londyn', '2026-12-19 07:45:00', 450.00, 'Dostepny'),
('LO606', 'Warszawa', 'Berlin', '2025-11-20 11:00:00', 250.00, 'Zakonczony'),
('LO707', 'Gdansk', 'Barcelona', '2026-12-20 14:00:00', 1100.00, 'Dostepny');

INSERT INTO Bilety (id_pasazera, id_lotu, klasa, miejsce) VALUES
(1, 1, 'Biznes', '2A'),
(2, 2, 'Ekonomiczna', '12B'),
(3, 3, 'Ekonomiczna', '14C'),
(4, 4, 'Biznes', '1A'),
(5, 4, 'Ekonomiczna', '18D'),
(6, 5, 'Ekonomiczna', '10A'),
(1, 6, 'Ekonomiczna', '9B'),
(2, 7, 'Biznes', '3A');

INSERT INTO Bagaze (id_biletu, waga, typ) VALUES
(1, 22.50, 'Rejestrowany'),
(1, 7.00, 'Podreczny'),
(2, 18.00, 'Rejestrowany'),
(3, 12.50, 'Rejestrowany'),
(4, 29.00, 'Rejestrowany'),
(4, 9.00, 'Podreczny'),
(5, 24.00, 'Rejestrowany'),
(6, 3.00, 'Podreczny'),
(7, 15.00, 'Rejestrowany');

INSERT INTO Rezerwacje (id_biletu, data_rezerwacji, status) VALUES
(1, '2026-11-20', 'Oplacona'),
(2, '2026-11-21', 'Oplacona'),
(3, '2026-11-22', 'Oczekujaca'),
(4, '2026-11-23', 'Oplacona'),
(5, '2026-11-24', 'Oplacona'),
(6, '2026-11-25', 'Anulowana'),
(7, '2025-11-01', 'Oplacona');
