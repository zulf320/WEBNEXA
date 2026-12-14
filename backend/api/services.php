<?php
declare(strict_types=1);
session_start();
require_once __DIR__ . '/../../config/database.php';
header('Content-Type: application/json; charset=utf-8');
function admin_only(): void {
    if (($_SESSION['user']['role'] ?? '') !== 'admin') {
        http_response_code(403); echo json_encode(['error'=>'Akses admin diperlukan']); exit;
    }
}
$method = $_SERVER['REQUEST_METHOD'];
if ($method === 'GET') {
    echo json_encode($pdo->query('SELECT id,category_id,name,slug,description,base_price,estimated_days,is_active FROM services ORDER BY id DESC')->fetchAll());
    exit;
}
admin_only();
$input = json_decode(file_get_contents('php://input'), true) ?? $_POST;
if ($method === 'POST') {
    $q=$pdo->prepare('INSERT INTO services(category_id,name,slug,description,base_price,estimated_days,is_active) VALUES(?,?,?,?,?,?,1)');
    $q->execute([(int)$input['category_id'],trim($input['name']),trim($input['slug']),trim($input['description'] ?? ''),(int)$input['base_price'],(int)($input['estimated_days'] ?? 7)]);
    http_response_code(201); echo json_encode(['id'=>(int)$pdo->lastInsertId(),'message'=>'Layanan ditambahkan']); exit;
}
if ($method === 'PUT') {
    $q=$pdo->prepare('UPDATE services SET category_id=?,name=?,slug=?,description=?,base_price=?,estimated_days=? WHERE id=?');
    $q->execute([(int)$input['category_id'],trim($input['name']),trim($input['slug']),trim($input['description'] ?? ''),(int)$input['base_price'],(int)($input['estimated_days'] ?? 7),(int)$input['id']]);
    echo json_encode(['message'=>'Layanan diperbarui']); exit;
}
if ($method === 'DELETE') {
    $q=$pdo->prepare('DELETE FROM services WHERE id=?'); $q->execute([(int)($input['id'] ?? 0)]);
    echo json_encode(['message'=>'Layanan dihapus']); exit;
}
http_response_code(405); echo json_encode(['error'=>'Method tidak didukung']);
