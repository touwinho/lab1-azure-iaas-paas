<?php
// Prosta strona odczytujaca dane z bazy. Dane dostepowe WYLACZNIE ze zmiennych srodowiskowych.
$dsn   = getenv('DB_DSN');
$user  = getenv('DB_USER') ?: null;
$pass  = getenv('DB_PASS') ?: null;
$model = getenv('APP_MODEL') ?: 'nieznany';
$rows = []; $err = null;
try {
    $pdo  = new PDO($dsn, $user, $pass, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
    $rows = $pdo->query('SELECT id, model, opis, przyklad FROM modele_uslug ORDER BY id')->fetchAll(PDO::FETCH_ASSOC);
    $drv  = $pdo->getAttribute(PDO::ATTR_DRIVER_NAME);
} catch (Throwable $e) { $err = $e->getMessage(); }
?>
<!doctype html>
<html lang="pl"><head><meta charset="utf-8"><title>Lab 1 - modele uslug</title>
<style>body{font-family:sans-serif;margin:2em}table{border-collapse:collapse}td,th{border:1px solid #999;padding:4px 8px}th{background:#dde}</style></head>
<body>
<h1>Laboratorium 1 &ndash; modele uslug chmurowych</h1>
<p>Model wdrozenia: <b><?= htmlspecialchars($model) ?></b> | host: <b><?= htmlspecialchars(gethostname()) ?></b> | baza: <b><?= htmlspecialchars($drv ?? '-') ?></b> | czas: <?= date('Y-m-d H:i:s') ?></p>
<?php if ($err): ?><p style="color:red">Blad polaczenia z baza: <?= htmlspecialchars($err) ?></p><?php else: ?>
<table><tr><th>ID</th><th>Model</th><th>Opis</th><th>Przyklad</th></tr>
<?php foreach ($rows as $r): ?><tr><td><?= $r['id'] ?></td><td><?= htmlspecialchars($r['model']) ?></td><td><?= htmlspecialchars($r['opis']) ?></td><td><?= htmlspecialchars($r['przyklad']) ?></td></tr><?php endforeach; ?>
</table><p>Liczba rekordow odczytanych z bazy: <?= count($rows) ?></p><?php endif; ?>
</body></html>
