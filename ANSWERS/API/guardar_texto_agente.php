<?php
require_once __DIR__ . "/conexion.php";
require_once __DIR__ . "/sesion.php";

$usuarioActivo = verificarSesionActiva($conexion);
if (!$usuarioActivo) {
    http_response_code(401);
    echo json_encode(["ok" => false, "mensaje" => "Sesión no válida, llama a Djárdel: +212 622 917 139"]);
    exit;
}

$entrada = json_decode(file_get_contents("php://input"), true) ?? [];
$idTextoBase = (int) ($entrada["id_texto_base"] ?? 0);
$contenidoPersonalizado = trim($entrada["contenido"] ?? "");
$idUsuario = (int) $usuarioActivo["id"];

if ($idTextoBase <= 0 || $contenidoPersonalizado === "") {
    http_response_code(400);
    echo json_encode(["ok" => false, "mensaje" => "Faltan datos del texto a guardar, debe haber almenos un carácter"]);
    exit;
}

$consulta = $conexion->prepare(
    "INSERT INTO textos_agente (usuario_id, texto_base_id, contenido_personalizado)
     VALUES (?, ?, ?)
     ON DUPLICATE KEY UPDATE contenido_personalizado = VALUES(contenido_personalizado)"
);
$consulta->bind_param("iis", $idUsuario, $idTextoBase, $contenidoPersonalizado);

if ($consulta->execute()) {
    echo json_encode(["ok" => true, "mensaje" => "Texto guardado, MUY BIEN."], JSON_UNESCAPED_UNICODE);
} else {
    http_response_code(500);
    echo json_encode(["ok" => false, "mensaje" => "No se pudo guardar."], JSON_UNESCAPED_UNICODE);
}