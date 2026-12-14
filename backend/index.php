<?php
session_start();
require_once __DIR__ . '/../config/database.php';
function e(string $v): string { return htmlspecialchars($v, ENT_QUOTES, 'UTF-8'); }
$notice = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['login'])) {
    $stmt = $pdo->prepare('SELECT id,name,email,password_hash,role FROM users WHERE email = ? LIMIT 1');
    $stmt->execute([trim($_POST['email'] ?? '')]);
    $account = $stmt->fetch();
    if ($account && password_verify($_POST['password'] ?? '', $account['password_hash'])) {
        session_regenerate_id(true);
        $_SESSION['user'] = ['id'=>$account['id'],'name'=>$account['name'],'email'=>$account['email'],'role'=>$account['role']];
        header('Location: index.php'); exit;
    }
    $notice = 'Email atau password tidak sesuai.';
}
if (isset($_GET['logout'])) { $_SESSION = []; session_destroy(); header('Location: index.php'); exit; }
$user = $_SESSION['user'] ?? null;
$services = $pdo->query("SELECT s.*, c.name AS category_name FROM services s LEFT JOIN categories c ON c.id=s.category_id WHERE s.is_active=1 ORDER BY s.created_at DESC")->fetchAll();
?>
<!doctype html><html lang="id"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>WEBNEXA PHP</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"></head>
<body class="bg-light"><nav class="navbar navbar-dark" style="background:#101d45"><div class="container"><a class="navbar-brand fw-bold" href="#">WEBNEXA</a><span class="text-white small"><?= $user ? 'Halo, '.e($user['name']).' · '.e($user['role']) : 'PHP + MySQL starter' ?></span><?php if($user): ?><a class="btn btn-sm btn-outline-light" href="?logout=1">Keluar</a><?php endif; ?></div></nav>
<main class="container py-5"><div class="p-4 p-md-5 bg-white rounded-4 shadow-sm mb-4"><h1 class="fw-bold">Marketplace jasa digital</h1><p class="text-secondary">Versi backend PHP + MySQL WEBNEXA. Data katalog dibaca dari database.</p>
<?php if($notice): ?><div class="alert alert-danger"><?= e($notice) ?></div><?php endif; ?>
<?php if(!$user): ?><form method="post" class="row g-2" style="max-width:520px"><input type="hidden" name="login" value="1"><div class="col-12"><label class="form-label">Email admin</label><input class="form-control" type="email" name="email" required></div><div class="col-12"><label class="form-label">Password</label><input class="form-control" type="password" name="password" required></div><div class="col-12"><button class="btn btn-primary">Masuk</button></div></form><?php else: ?><div class="alert alert-success">Autentikasi berhasil. Role akun: <?= e($user['role']) ?>.</div><?php endif; ?></div>
<h2 class="h4 fw-bold mb-3">Katalog layanan</h2><div class="row g-3"><?php foreach($services as $s): ?><div class="col-md-4"><article class="card h-100 border-0 shadow-sm"><div class="card-body"><span class="badge text-bg-primary"><?= e($s['category_name'] ?? 'Layanan') ?></span><h3 class="h5 mt-3"><?= e($s['name']) ?></h3><p class="text-secondary small"><?= e($s['description']) ?></p><strong>Rp<?= number_format((int)$s['base_price'],0,',','.') ?></strong></div></article></div><?php endforeach; ?></div>
</main></body></html>
