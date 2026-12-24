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

$entrada = json_decode(file_get_contents("php://input"), true) ?? [];
$idObjetivo = (int) ($entrada["id"] ?? 0);
$nuevoEstado = $entrada["estado"] ?? "";

if ($idObjetivo <= 0 || !in_array($nuevoEstado, ["aprobado", "rechazado"], true)) {
    http_response_code(400);
    echo json_encode(["ok" => false, "mensaje" => "Datos no válidos, Verifica si has puesto el correo correcto y si la contraseña tiene 6 caracteres."], JSON_UNESCAPED_UNICODE);
    exit;
}

if ($idObjetivo === (int) $usuarioActivo["id"]) {
    http_response_code(400);
    echo json_encode(["ok" => false, "mensaje" => "No puedes cambiar el estado de tu propia cuenta, contacta con DJÁRDEL +212 622 917 139."], JSON_UNESCAPED_UNICODE);
    exit;
}


// Si rechazo o revoco a un agente, se limpia su token_sesion_activo y su sesión quede cortada en el siguiente ciclo de comprobación:
if ($nuevoEstado === "rechazado") {
    $consulta = $conexion->prepare(
        "UPDATE usuarios SET estado = ?, token_sesion_activo = NULL WHERE id = ?"
    );
    $consulta->bind_param("si", $nuevoEstado, $idObjetivo);
} else {
    $consulta = $conexion->prepare(
        "UPDATE usuarios SET estado = ? WHERE id = ?"
    );
    $consulta->bind_param("si", $nuevoEstado, $idObjetivo);
}

if ($consulta->execute()) {
    echo json_encode(
        ["ok" => true, "mensaje" => "Estado actualizado a " . $nuevoEstado . "."],
        JSON_UNESCAPED_UNICODE
    );
} else {
    http_response_code(500);
    echo json_encode(
        ["ok" => false, "mensaje" => "Error al actualizar en MySQL."],
        JSON_UNESCAPED_UNICODE
    );
}


// Justo al cambiar el estado a rechazado se borra su token_sesion_activo para invalidar cualquier sesión activa que tuviera en ese momento:
if ($nuevoEstado === "rechazado") {
    $limpiar = $conexion->prepare("UPDATE usuarios SET estado = ?, token_sesion_activo = NULL WHERE id = ?");
    $limpiar->bind_param("si", $nuevoEstado, $idObjetivo);
    $ok = $limpiar->execute();
} else {
    $consulta = $conexion->prepare("UPDATE usuarios SET estado = ? WHERE id = ?");
    $consulta->bind_param("si", $nuevoEstado, $idObjetivo);
    $ok = $consulta->execute();
}


// Recibir una contraseña nueva (o generar una temporal) y actualizae usuarios:
// $hash = password_hash($nuevaClave, PASSWORD_DEFAULT);
// $stmt = $conexion->prepare(
//     "UPDATE usuarios SET password_hash = ?, token_sesion_activo = NULL WHERE id = ?"
// );
// $stmt->bind_param("si", $hash, $idObjetivo);
// $stmt->execute();