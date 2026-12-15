<?php
class Database {
    private $host     = "localhost";
    private $db_name  = "csamz_db";
    private $username = "root";
    private $password = ""; // XAMPP default is empty; use "root" for MAMP

    public function connect() {
        try {
            return new PDO(
                "mysql:host={$this->host};dbname={$this->db_name};charset=utf8mb4",
                $this->username,
                $this->password,
                [
                    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
                    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                    PDO::ATTR_EMULATE_PREPARES   => false,
                ]
            );
        } catch (PDOException $e) {
            http_response_code(500);
            header("Content-Type: application/json; charset=utf-8");
            echo json_encode(["message" => "DB connection failed: " . $e->getMessage()]);
            exit;
        }
    }
}