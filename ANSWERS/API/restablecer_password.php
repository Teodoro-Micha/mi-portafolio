<?php
header("Content-Type: application/json; charset=utf-8");
require_once __DIR__ . "/conexion.php";

$entrada = json_decode(file_get_contents("php://input"), true) ?? [];
$token = trim($entrada["token"] ?? "");
$nuevaClave = (string) ($entrada["password"] ?? "");

// Si el usuario pone contraseña corta:
if ($token === "" || strlen($nuevaClave) < 6) {
    http_response_code(400);
    echo json_encode(["ok" => false, "mensaje" => "Token inválido o contraseña muy corta (mínimo 6 caracteres)."], JSON_UNESCAPED_UNICODE);
    exit;
}

$tokenHash = hash("sha256", $token);

$stmt = $conexion->prepare(
    "SELECT id, usuario_id
     FROM recuperacion_password
     WHERE token_hash = ? AND usado = 0 AND expira_en > NOW()
     LIMIT 1"
);

$stmt->bind_param("s", $tokenHash);
$stmt->execute();
$fila = $stmt->get_result()->fetch_assoc();

// Si el usuario no restablece la contraseña pronto:
if (!$fila) {
    http_response_code(400);
    echo json_encode(["ok" => false, "mensaje" => "El enlace ha caducado o ya se usó."], JSON_UNESCAPED_UNICODE);
    exit;
}

$hashClave = password_hash($nuevaClave, PASSWORD_DEFAULT);
$usuarioId = (int) $fila["usuario_id"];
$tokenId = (int) $fila["id"];

$upd = $conexion->prepare(
    "UPDATE usuarios SET contrasena_hash = ?, token_sesion_activo = NULL WHERE id = ?"
);
$upd->bind_param("si", $hashClave, $usuarioId);
$upd->execute();

$marcar = $conexion->prepare("UPDATE recuperacion_password SET usado = 1 WHERE id = ?");
$marcar->bind_param("i", $tokenId);
$marcar->execute();

echo json_encode(["ok" => true, "mensaje" => "Contraseña actualizada. Ya puedes iniciar sesión."], JSON_UNESCAPED_UNICODE);