<?php
class User {
    private $conn;
    private $table = "users";

    public function __construct($db) {
        $this->conn = $db;
    }

    public function getAll() {
        $stmt = $this->conn->query("SELECT id, name, email, created_at, updated_at FROM {$this->table} ORDER BY id DESC");
        return $stmt->fetchAll();
    }

    public function getById($id) {
        $stmt = $this->conn->prepare("SELECT id, name, email, created_at, updated_at FROM {$this->table} WHERE id = ?");
        $stmt->execute([$id]);
        return $stmt->fetch();
    }

    public function create($name, $email) {
        $stmt = $this->conn->prepare("INSERT INTO {$this->table} (name, email) VALUES (?, ?)");
        $stmt->execute([$name, $email]);
        return $this->getById($this->conn->lastInsertId());
    }

    public function update($id, $name, $email) {
        $stmt = $this->conn->prepare("UPDATE {$this->table} SET name = ?, email = ? WHERE id = ?");
        $stmt->execute([$name, $email, $id]);
        return $this->getById($id);
    }

    public function patch($id, array $fields) {
        $set  = [];
        $vals = [];
        foreach (['name', 'email'] as $col) {
            if (array_key_exists($col, $fields) && $fields[$col] !== null) {
                $set[]  = "$col = ?";
                $vals[] = $fields[$col];
            }
        }
        if (empty($set)) return $this->getById($id);

        $vals[] = $id;
        $sql = "UPDATE {$this->table} SET " . implode(',', $set) . " WHERE id = ?";
        $stmt = $this->conn->prepare($sql);
        $stmt->execute($vals);
        return $this->getById($id);
    }

    public function delete($id) {
        $stmt = $this->conn->prepare("DELETE FROM {$this->table} WHERE id = ?");
        return $stmt->execute([$id]);
    }
}