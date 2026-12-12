<?php


$host     = "localhost";
$port     = "5432";                 // PostgreSQL er default port
$dbname   = "mosque_db";           
$user     = "postgres";             // default user
$password = "123456";   


try {
    $pdo = new PDO(
        "pgsql:host=$host;port=$port;dbname=$dbname",
        $user,
        $password,
        [
            PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,  
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,        
        ]
    );
} catch (PDOException $ex) {
    die("Database er sathe connect hocche na: " . $ex->getMessage());
}


function e($text) {
    return htmlspecialchars((string)$text);
}
