<?php
header("Content-Type: application/json; charset=utf-8");
require_once __DIR__ . "/CONEXION.php";

$entrada = json_decode(file_get_contents("php://input"), true) ?? [];
$nombre = trim($entrada["nombre"] ?? "");
$usuario = trim($entrada["usuario"] ?? "");
$correo = trim($entrada["correo"] ?? "");
$contrasena = $entrada["contrasena"] ?? "";

if ($nombre === "" || $usuario === "" || $correo === "" || strlen($contrasena) < 6) {
    http_response_code(400);
    echo json_encode([
        "ok" => false,
        "mensaje" => "Completa todos los campos. La contraseña debe tener al menos 6 caracteres."
    ]);
    exit;
}

// Comprobar si ya existe el usuario o el correo:
$revisar = $conexion->prepare(
    "SELECT id FROM usuarios WHERE usuario = ? OR correo = ? LIMIT 1"
);
$revisar->bind_param("ss", $usuario, $correo);
$revisar->execute();
if ($revisar->get_result()->num_rows > 0) {
    http_response_code(409);
    echo json_encode(["ok" => false, "mensaje" => "Ese usuario o correo ya está registrado, BIENVENIDO a DJÁRDEL GROUP"]);
    exit;
}

$hash = password_hash($contrasena, PASSWORD_DEFAULT);

$insertar = $conexion->prepare(
    "INSERT INTO usuarios (nombre, usuario, correo, contrasena_hash, rol, estado)
     VALUES (?, ?, ?, ?, 'agente', 'pendiente')"
);
$insertar->bind_param("ssss", $nombre, $usuario, $correo, $hash);

if ($insertar->execute()) {
    echo json_encode([
        "ok" => true,
        "mensaje" => "Registro enviado. DJÁRDEL debe aprobar tu cuenta antes de entrar."
    ], JSON_UNESCAPED_UNICODE);
} else {
    http_response_code(500);
    echo json_encode(["ok" => false, "mensaje" => "No se pudo completar el registro, contacta con DJÁRDEL +212 622 917 139"]);
}