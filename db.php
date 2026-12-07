<?php
$host = 'localhost';
$user = 'root';
$password = '';
$database = 'lotnisko';

mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
try {
	$conn = new mysqli($host, $user, $password, $database);
	$conn->set_charset('utf8mb4');
} catch (mysqli_sql_exception $e) {
	http_response_code(503);
	exit('Brak połączenia z bazą. Uruchom MySQL, zaimportuj baza.sql i sprawdź db.php.');
}
