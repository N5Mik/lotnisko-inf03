<?php
require 'db.php';

$komunikat = '';

if (isset($_POST['dodaj'])) {
	$imie = trim($_POST['imie']);
	$nazwisko = trim($_POST['nazwisko']);
	$email = trim($_POST['email']);
	$dokument = trim($_POST['dokument']);

	if (
		$imie == '' ||
		$nazwisko == '' ||
		$dokument == '' ||
		!filter_var($email, FILTER_VALIDATE_EMAIL)
	) {
		$komunikat = 'Wypełnij poprawnie dane.';
	} else {
		try {
			$sql = "INSERT INTO Pasazerowie
				(imie, nazwisko, email, nr_dokumentu)
				VALUES (?, ?, ?, ?)";

			$stmt = $conn->prepare($sql);
			$stmt->bind_param("ssss", $imie, $nazwisko, $email, $dokument);
			$stmt->execute();

			$komunikat = 'Dodano pasażera.';
		} catch (mysqli_sql_exception $e) {
			$komunikat = 'Nie dodano pasażera. Sprawdź dane i ich unikatowość.';
		}
	}
}

function tabela($conn, $sql, $naglowki) {
	$wynik = $conn->query($sql);
	?>
	<table>
		<thead>
			<tr>
				<?php foreach ($naglowki as $nazwa): ?>
					<th><?= htmlspecialchars($nazwa) ?></th>
				<?php endforeach; ?>
			</tr>
		</thead>
		<tbody>
			<?php while ($wiersz = $wynik->fetch_row()): ?>
				<tr>
					<?php foreach ($wiersz as $wartosc): ?>
						<td><?= htmlspecialchars($wartosc) ?></td>
					<?php endforeach; ?>
				</tr>
			<?php endwhile; ?>
		</tbody>
	</table>
	<?php
}
?>
<!DOCTYPE html>
<html lang="pl">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>Lotnisko</title>
	<link rel="stylesheet" href="style.css">
</head>
<body>
	<header>
		<h1>System obsługi lotniska</h1>
		<p>Baza danych lotniska</p>
	</header>

	<nav>
		<a href="#loty">Loty</a>
		<a href="#pasazerowie">Pasażerowie</a>
		<a href="#bilety">Bilety</a>
		<a href="#bagaze">Bagaże</a>
		<a href="#rezerwacje">Rezerwacje</a>
	</nav>

	<main>
		<section id="loty">
			<h2>Lista lotów</h2>

			<?php
			$sql = "SELECT numer_lotu, skad, dokad, data_wylotu, cena, status_lotu
				FROM Loty";

			tabela($conn, $sql, [
				"Numer",
				"Skąd",
				"Dokąd",
				"Data wylotu",
				"Cena (zł)",
				"Status"
			]);
			?>
		</section>

		<section id="pasazerowie">
			<h2>Pasażerowie</h2>

			<?php
			$sql = "SELECT id_pasazera, imie, nazwisko, email, nr_dokumentu
				FROM Pasazerowie";

			tabela($conn, $sql, [
				"ID",
				"Imię",
				"Nazwisko",
				"E-mail",
				"Numer dokumentu"
			]);
			?>

			<h3>Dodaj pasażera</h3>

			<form method="post" action="#pasazerowie">
				<label>
					Imię:
					<input type="text" name="imie" maxlength="50" required>
				</label>
				<br>

				<label>
					Nazwisko:
					<input type="text" name="nazwisko" maxlength="80" required>
				</label>
				<br>

				<label>
					E-mail:
					<input type="email" name="email" maxlength="120" required>
				</label>
				<br>

				<label>
					Numer dokumentu:
					<input type="text" name="dokument" maxlength="20" required>
				</label>
				<br>

				<button type="submit" name="dodaj">Dodaj</button>
			</form>

			<p><?= htmlspecialchars($komunikat) ?></p>
		</section>

		<section id="bilety">
			<h2>Bilety</h2>

			<?php
			$sql = "SELECT b.id_biletu, p.imie, p.nazwisko,
					l.numer_lotu, b.klasa, b.miejsce
				FROM Bilety b
				JOIN Pasazerowie p ON b.id_pasazera = p.id_pasazera
				JOIN Loty l ON b.id_lotu = l.id_lotu";

			tabela($conn, $sql, [
				"ID",
				"Imię",
				"Nazwisko",
				"Lot",
				"Klasa",
				"Miejsce"
			]);
			?>
		</section>

		<section id="bagaze">
			<h2>Bagaże</h2>

			<?php
			$sql = "SELECT id_bagazu, id_biletu, waga, typ
				FROM Bagaze";

			tabela($conn, $sql, [
				"ID",
				"ID biletu",
				"Waga (kg)",
				"Typ"
			]);
			?>
		</section>

		<section id="rezerwacje">
			<h2>Rezerwacje</h2>

			<?php
			$sql = "SELECT id_rezerwacji, id_biletu, data_rezerwacji, status
				FROM Rezerwacje";

			tabela($conn, $sql, [
				"ID",
				"ID biletu",
				"Data rezerwacji",
				"Status"
			]);
			?>
		</section>
	</main>

	<footer>
		Projekt szkolny INF.03
	</footer>
</body>
</html>
