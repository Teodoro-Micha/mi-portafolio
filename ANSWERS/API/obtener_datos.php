<?php
// Indica al navegador o al JavaScript que la respuesta será texto estructurado en formato JSON.
header("Content-Type: application/json; charset=utf-8");

// Reutiliza la conexión creada en conexion.php para no repetir credenciales.
require_once __DIR__ . "/conexion.php";

// Consulta las secciones activas de la barra superior en su orden visual.
$secciones = [];
$res = $conexion->query("SELECT * FROM secciones WHERE activa = 1 ORDER BY orden_visual ASC");
while ($fila = $res->fetch_assoc()) {
    $secciones[] = $fila;
}

// Consulta las columnas de cada sección (por ejemplo: Llamaya, Común, Lebara).
$columnas = [];
$res = $conexion->query("SELECT * FROM columnas ORDER BY orden_visual ASC");
while ($fila = $res->fetch_assoc()) {
    $columnas[] = $fila;
}

// Consulta los subtítulos o bloques agrupados dentro de cada columna.
$grupos = [];
$res = $conexion->query("SELECT * FROM grupos_subtitulo ORDER BY orden_visual ASC");
while ($fila = $res->fetch_assoc()) {
    $grupos[] = $fila;
}

// Consulta los textos base oficiales que verá cada agente.
$textos_base = [];
$res = $conexion->query("SELECT * FROM textos_base ORDER BY orden_visual ASC");
while ($fila = $res->fetch_assoc()) {
    $textos_base[] = $fila;
}

// Consulta las herramientas externas activas para mostrarlas en su pestaña.
$herramientas = [];
$res = $conexion->query("SELECT * FROM herramientas WHERE activa = 1 ORDER BY orden_visual ASC");
while ($fila = $res->fetch_assoc()) {
    $herramientas[] = $fila;
}

// Junta todos los datos en un solo paquete JSON para que tu frontend los pinte en pantalla.
echo json_encode([
    "secciones" => $secciones,
    "columnas" => $columnas,
    "grupos" => $grupos,
    "textos_base" => $textos_base,
    "herramientas" => $herramientas
], JSON_UNESCAPED_UNICODE);