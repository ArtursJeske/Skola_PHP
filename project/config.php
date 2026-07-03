<?php
function getConn() {
    
    $conn = new mysqli("DB_HOST", "DB_USER", "DB_PASS", "DB_NAME");
    if ($conn->connect_error) {
        die("Savienojuma kļūda: " . $conn->connect_error);
    }
    return $conn;
}