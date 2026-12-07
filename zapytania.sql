USE lotnisko;

UPDATE Pasazerowie
SET email = 'anna.nowy@example.com'
WHERE id_pasazera = 1;

UPDATE Loty
SET cena = 950.00, dokad = 'Madryt'
WHERE id_lotu = 7;

SELECT imie, nazwisko
FROM Pasazerowie
WHERE imie LIKE 'A%' OR nazwisko LIKE '%ski';

SELECT numer_lotu, cena
FROM Loty
WHERE cena BETWEEN 300 AND 1200 AND skad = 'Warszawa';

SELECT *
FROM Bilety
WHERE id_pasazera = 1 AND klasa = 'Biznes';

SELECT b.id_biletu, COUNT(g.id_bagazu) AS liczba_bagazy
FROM Bilety b
LEFT JOIN Bagaze g ON b.id_biletu = g.id_biletu
GROUP BY b.id_biletu;

SELECT l.numer_lotu, ROUND(AVG(g.waga), 2) AS srednia_waga
FROM Loty l
JOIN Bilety b ON l.id_lotu = b.id_lotu
JOIN Bagaze g ON b.id_biletu = g.id_biletu
GROUP BY l.id_lotu, l.numer_lotu
ORDER BY srednia_waga DESC;

SELECT *
FROM Loty
ORDER BY dokad ASC, cena DESC;

SELECT DISTINCT p.*
FROM Pasazerowie p
JOIN Bilety b ON p.id_pasazera = b.id_pasazera
JOIN Loty l ON b.id_lotu = l.id_lotu
WHERE l.status_lotu = 'Dostepny'
	AND l.cena = (
	SELECT MAX(cena)
	FROM Loty
	WHERE status_lotu = 'Dostepny'
	);

SELECT p.imie, p.nazwisko, b.id_biletu, l.numer_lotu
FROM Pasazerowie p
JOIN Bilety b ON p.id_pasazera = b.id_pasazera
JOIN Loty l ON b.id_lotu = l.id_lotu;

CREATE VIEW v_aktywne_rezerwacje AS
SELECT r.id_rezerwacji, r.data_rezerwacji, r.status,
	b.id_biletu, p.imie, p.nazwisko, p.email, l.numer_lotu
FROM Rezerwacje r
JOIN Bilety b ON r.id_biletu = b.id_biletu
JOIN Pasazerowie p ON b.id_pasazera = p.id_pasazera
JOIN Loty l ON b.id_lotu = l.id_lotu
WHERE r.status = 'Oplacona';

CREATE TABLE archiwum_biletow AS
SELECT b.*, l.numer_lotu, l.data_wylotu
FROM Bilety b
JOIN Loty l ON b.id_lotu = l.id_lotu
WHERE l.data_wylotu < '2026-01-01'
	AND l.status_lotu = 'Zakonczony';

SELECT *
FROM v_aktywne_rezerwacje
WHERE data_rezerwacji >= '2026-11-01';

UPDATE Rezerwacje
SET status = 'Anulowana'
WHERE data_rezerwacji BETWEEN '2026-11-22' AND '2026-11-23';

DELETE FROM Bagaze
WHERE waga < 5.00;

SELECT p.imie, p.nazwisko, l.numer_lotu,
	CONCAT(l.skad, ' - ', l.dokad) AS trasa, b.klasa
FROM Pasazerowie p
INNER JOIN Bilety b ON p.id_pasazera = b.id_pasazera
INNER JOIN Loty l ON b.id_lotu = l.id_lotu;

SELECT MIN(cena) AS najnizsza_cena, MAX(cena) AS najwyzsza_cena
FROM Loty;

SELECT COUNT(imie) AS liczba_pasazerow
FROM Pasazerowie;

SELECT numer_lotu, cena,
	CASE
		WHEN cena > 1000 THEN 'Lot dalekobieżny/Drogi'
		ELSE 'Lot standardowy'
	END AS kategoria
FROM Loty;

SELECT DISTINCT dokad
FROM Loty;

SELECT *
FROM Pasazerowie
WHERE id_pasazera IN (
	SELECT b.id_pasazera
	FROM Rezerwacje r
	JOIN Bilety b ON r.id_biletu = b.id_biletu
);

DELETE FROM Rezerwacje
WHERE status = 'Anulowana';

CREATE TABLE pomocnicza_loty AS
SELECT id_lotu, numer_lotu FROM Loty;
DROP TABLE pomocnicza_loty;

DROP VIEW v_aktywne_rezerwacje;

SELECT b.id_biletu, COALESCE(SUM(g.waga), 0) AS laczna_waga
FROM Bilety b
LEFT JOIN Bagaze g ON b.id_biletu = g.id_biletu
GROUP BY b.id_biletu;
