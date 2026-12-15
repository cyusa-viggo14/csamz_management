<?php
require_once __DIR__ . '/../models/User.php';

class UserController {
    private $user;

    public function __construct($db) {
        $this->user = new User($db);
    }

    public function handle($method, $id = null) {
        try {
            switch ($method) {
                case 'GET':
                    if ($id) {
                        $row = $this->user->getById($id);
                        if (!$row) return $this->fail(404, "User not found");
                        return $this->ok($row);
                    }
                    return $this->ok($this->user->getAll());

                case 'POST':
                    $b = $this->body();
                    if (empty($b['name']) || empty($b['email'])) {
                        return $this->fail(400, "name and email are required");
                    }
                    return $this->ok($this->user->create($b['name'], $b['email']), 201);

                case 'PUT':
                    if (!$id) return $this->fail(400, "id is required");
                    $b = $this->body();
                    if (empty($b['name']) || empty($b['email'])) {
                        return $this->fail(400, "name and email are required for PUT");
                    }
                    return $this->ok($this->user->update($id, $b['name'], $b['email']));

                case 'PATCH':
                    if (!$id) return $this->fail(400, "id is required");
                    return $this->ok($this->user->patch($id, $this->body()));

                case 'DELETE':
                    if (!$id) return $this->fail(400, "id is required");
                    $this->user->delete($id);
                    return $this->ok(["deleted" => true, "id" => $id]);

                default:
                    return $this->fail(405, "Method not allowed");
            }
        } catch (PDOException $e) {
            return $this->fail(400, $e->getMessage());
        }
    }

    private function body() {
        $raw = file_get_contents("php://input");
        return json_decode($raw, true) ?: [];
    }

    private function ok($data, $code = 200) {
        http_response_code($code);
        echo json_encode($data);
    }

    private function fail($code, $msg) {
        http_response_code($code);
        echo json_encode(["message" => $msg]);
    }
}