<?php
/**
 * Health Check Endpoint
 * Tests database connectivity (SELECT 1) without leaking credentials
 * Usage: GET /health.php
 * Returns JSON: { status: "ok"|"error", latency_ms: number, driver: "pgsql"|"sqlite", timestamp: string }
 */

require_once __DIR__ . '/includes/Database.php';

header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store, no-cache, must-revalidate, max-age=0');
header('Pragma: no-cache');

// Debug: show DSN being used (masked)
$config = Database::getConfig();
$debugDsn = $config['dsn'];
if (str_contains($debugDsn, 'password=')) {
    $debugDsn = preg_replace('/password=[^;]+/', 'password=***', $debugDsn);
}
if (str_contains($debugDsn, 'user=')) {
    $debugDsn = preg_replace('/user=[^;]+/', 'user=***', $debugDsn);
}

$result = Database::healthCheck();
$result['timestamp'] = date('c');
$result['dsn_used'] = $debugDsn;
$result['pdo_drivers'] = PDO::getAvailableDrivers();

$statusCode = $result['status'] === 'ok' ? 200 : 503;
http_response_code($statusCode);

echo json_encode($result, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);