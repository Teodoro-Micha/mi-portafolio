<?php
header("Content-Type: application/json; charset=utf-8");
require_once __DIR__ . "/conexion.php";
require_once __DIR__ . "/sesion.php";

$usuarioActivo = verificarSesionActiva($conexion);
if (!$usuarioActivo) {
    http_response_code(401);
    echo json_encode(["ok" => false, "mensaje" => "Sesión no válida."]);
    exit;
}

$idUsuario = (int) $usuarioActivo["id"];
$consulta = $conexion->prepare(
    "SELECT texto_base_id, contenido_personalizado
     FROM textos_agente
     WHERE usuario_id = ?"
);
$consulta->bind_param("i", $idUsuario);
$consulta->execute();
$resultado = $consulta->get_result();

$textos = [];
while ($fila = $resultado->fetch_assoc()) {
    $textos[(int) $fila["texto_base_id"]] = $fila["contenido_personalizado"];
}

echo json_encode(["ok" => true, "textos" => $textos], JSON_UNESCAPED_UNICODE);