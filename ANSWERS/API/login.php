<?php
header("Content-Type: application/json; charset=utf-8");
require_once __DIR__ . "/conexion.php";
require_once __DIR__ . "/sesion.php";

$entrada = json_decode(file_get_contents("php://input"), true) ?? [];
$identificador = trim($entrada["usuario"] ?? "");
$contrasena = $entrada["contrasena"] ?? "";

if ($identificador === "" || $contrasena === "") {
    http_response_code(400);
    echo json_encode(["ok" => false, "mensaje" => "Completa tu usuario/correo y contraseña."]);
    exit;
}



// Buscar por nombre de usuario o por correo electrónico:
$consulta = $conexion->prepare(
    "SELECT id, nombre, usuario, correo, contrasena_hash, rol, estado
     FROM usuarios
     WHERE usuario = ? OR correo = ?
     LIMIT 1"
);
$consulta->bind_param("ss", $identificador, $identificador);
$consulta->execute();
$usuarioBD = $consulta->get_result()->fetch_assoc();

if (!$usuarioBD || !password_verify($contrasena, $usuarioBD["contrasena_hash"])) {
    http_response_code(401);
    echo json_encode(["ok" => false, "mensaje" => "Credenciales incorrectas."]);
    exit;
}

if ($usuarioBD["estado"] !== "aprobado") {
    http_response_code(403);
    echo json_encode([
        "ok" => false,
        "mensaje" => "Tu cuenta está en estado '" . $usuarioBD["estado"] . "'. Espera la aprobación de un administrador."
    ]);
    exit;
}


// Generar un token único: cualquier sesión previa con otro token quedará invalidada:
$nuevoToken = bin2hex(random_bytes(32));
$idUsuario = (int) $usuarioBD["id"];

$guardarToken = $conexion->prepare(
    "UPDATE usuarios SET token_sesion_activo = ?, ultima_actividad = NOW() WHERE id = ?"
);

$guardarToken->bind_param("si", $nuevoToken, $idUsuario);
$guardarToken->execute();

$_SESSION["usuario_id"] = $idUsuario;
$_SESSION["token_sesion"] = $nuevoToken;

echo json_encode([
    "ok" => true,
    "usuario" => [
        "id" => $idUsuario,
        "nombre" => $usuarioBD["nombre"],
        "usuario" => $usuarioBD["usuario"],
        "rol" => $usuarioBD["rol"]
    ]
], JSON_UNESCAPED_UNICODE);