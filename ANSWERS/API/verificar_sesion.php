<?php
header("Content-Type: application/json; charset=utf-8");
require_once __DIR__ . "/conexion.php";
require_once __DIR__ . "/sesion.php";

$usuarioActivo = verificarSesionActiva($conexion);

if (!$usuarioActivo) {
    http_response_code(401);
    echo json_encode(["ok" => false], JSON_UNESCAPED_UNICODE);
    exit;
}

echo json_encode([
    "ok" => true,
    "usuario" => [
        "id" => (int) $usuarioActivo["id"],
        "nombre" => $usuarioActivo["nombre"],
        "usuario" => $usuarioActivo["usuario"],
        "rol" => $usuarioActivo["rol"]
    ]
], JSON_UNESCAPED_UNICODE);