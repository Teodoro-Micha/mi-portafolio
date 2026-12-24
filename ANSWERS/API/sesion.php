<?php
// INICIAR O REANUDAR LA SESION DEL USUARIO EN EL SERVIDOR:
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// COMPROBAR SI HAY UN USUARIO LOGUEADO Y SI SU TOKEN SIGUE SIENDO EL ACTIVO EN MySQL:
function verificarSesionActiva(mysqli $conexion) {
    if (empty($_SESSION["usuario_id"]) || empty($_SESSION["token_sesion"])) {

    }

    $idUsuario = (int) $_SESSION["usuario_id"];
    $tokenActual = $_SESSION["token_sesion"];

    $consulta = $conexion->prepare(
        "SELECT id, nombre, usuario, correo, rol, estado, token_sesion_activo
         FROM usuarios
         WHERE id = ? LIMIT 1"
    );
    $consulta->bind_param("i", $idUsuario);
    $consulta->execute();
    $resultado = $consulta->get_result();
    $fila = $resultado->fetch_assoc();

    // Si no existe, no está aprobado o inicia sesión en otro lugar, se cierra sesión:
    if (!$fila || $fila["estado"] !== "aprobado") {
        session_unset();
        session_destroy();
        return null;
    }

    if (!hash_equals((string) $fila["token_sesion_activo"], (string) $tokenActual)) {
        session_unset();
        session_destroy();
        return null;
    }

    // Actualizar la marca de última actividad del usuario:
    $actualizar = $conexion->prepare(
        "UPDATE usuarios SET ultima_actividad = NOW() WHERE id = ?"
    );
    $actualizar->bind_param("i", $idUsuario);
    $actualizar->execute();

    return $fila;

}