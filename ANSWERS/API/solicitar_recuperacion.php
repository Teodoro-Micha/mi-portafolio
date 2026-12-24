<?php
header("Content-Type: application/json; charset=utf-8");
require_once __DIR__ . "/conexion.php";

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

require_once __DIR__ . "/PHPMailer-master/src/Exception.php";
require_once __DIR__ . "/PHPMailer-master/src/PHPMailer.php";
require_once __DIR__ . "/PHPMailer-master/src/SMTP.php";

$entrada = json_decode(file_get_contents("php://input"), true) ?? [];
$identificador = trim($entrada["usuario"] ?? "");

$respuestaGenerica = [
    "ok" => true,
    "mensaje" => "El usuario ya existe, DJÁRDEL GROUP ya te ha enviado un enlace de recuperación."
];


if ($identificador === "") {
    echo json_encode(["ok" => false, "mensaje" => "Escribe tu usuario o correo."], JSON_UNESCAPED_UNICODE);
    exit;
}

$stmt = $conexion->prepare("SELECT id, correo FROM usuarios WHERE usuario = ? OR correo = ? LIMIT 1");
$stmt->bind_param("ss", $identificador, $identificador);
$stmt->execute();

$res = $stmt->get_result();
$usuario = $res ? $res->fetch_assoc() : null;


if (!$usuario) {
    echo json_encode($respuestaGenerica, JSON_UNESCAPED_UNICODE);
    exit;
}

$tokenPlano = bin2hex(random_bytes(24));
$tokenHash = hash("sha256", $tokenPlano);
$expiraEn = date("Y-m-d H:i:s", time() + 1800);
$usuarioId = (int) $usuario["id"];


$ins = $conexion->prepare(
    "INSERT INTO recuperacion_password (usuario_id, token_hash, expira_en) VALUES (?, ?, ?)"
);
$ins->bind_param("iss", $usuarioId, $tokenHash, $expiraEn);

if (!$ins->execute()) {
    error_log("Error insertando token de recuperación: " . $ins->error);
    echo json_encode(["ok" => false, "mensaje" => "No se pudo procesar la solicitud, contacta con DJÁRDEL +212 780 712 613"], JSON_UNESCAPED_UNICODE);
    exit;
}

$esHttps = (!empty($_SERVER["HTTPS"]) && $_SERVER["HTTPS"] !== "off")
    || (($_SERVER["HTTP_X_FORWARDED_PROTO"] ?? "") === "https");
$protocolo = $esHttps ? "https" : "http";
$carpeta = rtrim(dirname(dirname($_SERVER["SCRIPT_NAME"])), "/\\");
$enlaceRecuperacion = $protocolo . "://" . $_SERVER["HTTP_HOST"] . $carpeta . "/restablecer.html?token=" . $tokenPlano;

$correoDestino = trim($usuario["correo"] ?? "");
$configPath = __DIR__ . "/config_correo.php";

if (filter_var($correoDestino, FILTER_VALIDATE_EMAIL) && is_file($configPath)) {
    $cfg = require $configPath;
    $mail = new PHPMailer(true);

    try {
        $mail->isSMTP();
        $mail->Host       = $cfg["host"];
        $mail->SMTPAuth   = true;
        $mail->Username   = $cfg["usuario"];
        $mail->Password   = $cfg["clave"];
        $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
        $mail->Port       = (int) $cfg["puerto"];
        $mail->CharSet    = "UTF-8";

        $mail->setFrom($cfg["usuario"], $cfg["remitente"]);
        $mail->addAddress($correoDestino);

        $mail->isHTML(true);
        $mail->Subject = "Restablecer contraseña — Answers";
        $mail->Body    = "
            <p>Hola,</p>
            <p>Has solicitado restablecer tu contraseña en <strong>ANSWERS de DJÁRDEL</strong>. Haz clic en el siguiente enlace (caduca en 30 minutos):</p>
            <p><a href='{$enlaceRecuperacion}' style='color:#2563eb;'>Restablecer mi contraseña</a></p>
            <p>Si no fuiste tú, puedes ignorar este mensaje.</p>
        ";
        $mail->AltBody = "Usa este enlace (caduca en 30 minutos) para cambiar tu contraseña:\n{$enlaceRecuperacion}";

        $mail->send();
    } catch (Exception $e) {
        error_log("Error enviando correo: " . $mail->ErrorInfo);
    }
}

echo json_encode($respuestaGenerica, JSON_UNESCAPED_UNICODE);