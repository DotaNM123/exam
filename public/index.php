<?php
require '../vendor/autoload.php';
$dbConfig = require '../app/config/database.php';

Flight::register('db','PDO',[
    "mysql:host={$dbConfig['host']};dbname={$dbConfig['dbname']};charset=utf8",
    $dbConfig['user'],
    $dbConfig['password'],
    [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]
]);
Flight::route('/', function () {
    try {
        $db=Flight::db();
        echo "Connexion reussie!";
    } catch (PDOException $e){
        echo 'Erreur de connexion : '.$e->getMessage();
    }
});

Flight::start();