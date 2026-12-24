<?php
// Datos de acceso al servidor local de MySQL (configuración estándar de XAMPP).
$servidor = "127.0.0.1";
$usuario_bd = "root";
$contrasena_bd = "";
$nombre_bd = "answers_db";

// Abre la conexión entre PHP y la base de datos answers_db.
$conexion = new mysqli($servidor, $usuario_bd, $contrasena_bd, $nombre_bd);

// Si hay un fallo al conectar, detiene la ejecución y avisa con el error.
if ($conexion->connect_error) {
    http_response_code(500);
    die("Error de conexion a la base de datos: " . $conexion->connect_error);
}

// Configura UTF-8 para que tildes, ñ y caracteres especiales se lean y guarden bien.
$conexion->set_charset("utf8mb4");