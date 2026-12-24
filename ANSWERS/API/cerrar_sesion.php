<?php
header("Content-Type: application/json; charset=utf-8");
require_once __DIR__ . "/conexion.php";
require_once __DIR__ . "/sesion.php";

if (!empty($_SESSION["usuario_id"])) {
    $idUsuario = (int) $_SESSION["usuario_id"];
    $limpiar = $conexion->prepare("UPDATE usuarios SET token_sesion_activo = NULL WHERE id = ?");
    $limpiar->bind_param("i", $idUsuario);
    $limpiar->execute();
}

session_unset();
session_destroy();

echo json_encode(["ok" => true], JSON_UNESCAPED_UNICODE);