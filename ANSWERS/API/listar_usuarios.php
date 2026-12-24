<?php
header("Content-Type: application/json; charset=utf-8");
require_once __DIR__ . "/conexion.php";
require_once __DIR__ . "/sesion.php";

$usuarioActivo = verificarSesionActiva($conexion);
if (!$usuarioActivo || ($usuarioActivo["rol"] ?? "") !== "admin") {
    http_response_code(403);
    echo json_encode(["ok" => false, "mensaje" => "Acceso solo para administradores."], JSON_UNESCAPED_UNICODE);
    exit;
}

$resultado = $conexion->query(
    "SELECT id, nombre, usuario, rol, estado
     FROM usuarios
     ORDER BY FIELD(estado, 'pendiente', 'aprobado', 'rechazado'), id DESC"
);

$usuarios = [];
if ($resultado) {
    while ($fila = $resultado->fetch_assoc()) {
        $usuarios[] = $fila;
    }
}

echo json_encode(["ok" => true, "usuarios" => $usuarios], JSON_UNESCAPED_UNICODE);