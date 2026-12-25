-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 24-12-2026 a las 19:01:06
-- Versión del servidor: 10.11.16-MariaDB
-- Versión de PHP: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `answers_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `columnas`
--

CREATE TABLE `columnas` (
  `id` int(10) UNSIGNED NOT NULL,
  `seccion_id` int(10) UNSIGNED NOT NULL,
  `titulo` varchar(100) NOT NULL,
  `orden_visual` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `columnas`
--

INSERT INTO `columnas` (`id`, `seccion_id`, `titulo`, `orden_visual`) VALUES
(1, 1, 'Llamaya', 1),
(2, 1, 'Común', 2),
(3, 1, 'Lebara', 3),
(4, 2, 'Llamaya', 1),
(5, 2, 'Lebara', 3),
(6, 4, 'A', 1),
(7, 4, 'B', 2),
(8, 4, 'C', 3),
(9, 2, 'Común', 2),
(10, 5, 'D', 1),
(11, 5, 'E', 2),
(12, 5, 'F', 3),
(13, 6, 'G', 1),
(14, 6, 'H', 2),
(15, 6, 'I', 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `grupos_subtitulo`
--

CREATE TABLE `grupos_subtitulo` (
  `id` int(10) UNSIGNED NOT NULL,
  `columna_id` int(10) UNSIGNED NOT NULL,
  `subtitulo` varchar(100) NOT NULL,
  `mostrar_subtitulo` tinyint(1) NOT NULL DEFAULT 1,
  `orden_visual` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `grupos_subtitulo`
--

INSERT INTO `grupos_subtitulo` (`id`, `columna_id`, `subtitulo`, `mostrar_subtitulo`, `orden_visual`) VALUES
(1, 1, 'Bienvenida', 1, 1),
(2, 1, 'DESPEDIDA\r\n', 1, 2),
(3, 2, 'DPA', 1, 1),
(4, 2, 'DPA 2', 1, 2),
(5, 3, 'Bienvenida', 1, 1),
(6, 4, 'ROAMING', 1, 1),
(7, 5, 'ROAMING', 1, 1),
(9, 3, 'CORTESÍA', 1, 3),
(11, 3, 'REFORMULAR', 1, 3),
(15, 9, 'ANTICIPO', 1, 1),
(16, 9, 'ROAMING', 1, 2),
(17, 9, 'DIF ENTRE SALDO Y BONO', 1, 3),
(18, 5, 'LLAMAYA MORADO', 1, 3),
(19, 6, 'GIGAS', 1, 1),
(20, 4, 'BONOS DE LLAMAYA', 1, 3),
(21, 5, 'BONOS LEBARA', 1, 3),
(22, 6, 'VIDA DE LAS LINEAS', 1, 3),
(23, 6, 'TERCEROS', 1, 3),
(24, 7, 'MARKETPLACE', 1, 3),
(25, 7, 'REGISTROS', 1, 3),
(26, 8, 'FACTURAS', 1, 3),
(27, 8, 'QUEJA', 1, 3),
(28, 10, 'DUPLICADO', 1, 3),
(29, 10, 'DUPLICADO E-SIM', 1, 3),
(30, 11, 'SIM A CASA', 1, 3),
(31, 11, 'PORTABILIDAD - ALTA', 1, 3),
(32, 12, 'PLANTILLAS TICKETS', 1, 3),
(33, 12, 'SOLUCION DADA TICKETS', 1, 3),
(34, 13, 'E-SIM', 1, 3),
(35, 13, 'PIN y PUK', 1, 3),
(36, 13, 'Cambio titularidad', 1, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `herramientas`
--

CREATE TABLE `herramientas` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `enlace` varchar(255) NOT NULL,
  `orden_visual` int(11) NOT NULL DEFAULT 1,
  `activa` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `herramientas`
--

INSERT INTO `herramientas` (`id`, `nombre`, `enlace`, `orden_visual`, `activa`) VALUES
(1, 'Adyen', 'https://lyca.link/Adyen', 1, 1),
(2, 'Sherlok', 'https://yoigo.link/Sherlok', 2, 1),
(3, 'Live Person', 'https://euwe1.le.liveperson.net/a/v2/88892211/#/aw/my-connections/76a6b886-514e-46f4-bee1-880f9286bede', 3, 1),
(4, 'Genesys', 'https://ejemplo.com/facturacion', 4, 1),
(5, 'Qvantel', 'https://ejemplo.com/soporte', 5, 1),
(6, 'Schaman', 'https://ejemplo.com/soporte', 6, 1),
(7, 'Timón', 'https://ejemplo.com/soporte', 7, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recuperacion_password`
--

CREATE TABLE `recuperacion_password` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `token_hash` varchar(255) NOT NULL,
  `expira_en` datetime NOT NULL,
  `usado` tinyint(1) DEFAULT 0,
  `creado_en` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `recuperacion_password`
--

INSERT INTO `recuperacion_password` (`id`, `usuario_id`, `token_hash`, `expira_en`, `usado`, `creado_en`) VALUES
(1, 2, '322d624f638350a8db1e9f2e088fb04c5066730e398195fdd8ef13134f900487', '2026-12-19 10:29:40', 1, '2026-12-19 08:59:40'),
(2, 2, '9ff4fe62ab0a4b64fe70d1081d540700548c279fdabb4f351dd120d04cc6c298', '2026-12-19 13:15:36', 0, '2026-12-19 11:45:36'),
(3, 2, '1c280bbac2513215ba0afe8aad74f67a85197da352f96855105fcb0baffd3bc0', '2026-12-19 13:18:36', 1, '2026-12-19 11:48:36'),
(4, 2, '650d5932a0e83dd7ca5036309bb9390b070a9c0cecb5e86360dd0c8b93bd0948', '2026-12-19 13:20:48', 0, '2026-12-19 11:50:48'),
(5, 2, '6108f97f96354de8394f2d7d18c9d832ff89292bf6141e1b4cb276ba1ca918ec', '2026-12-19 13:25:15', 0, '2026-12-19 11:55:15'),
(6, 2, 'b6978e88449230105ec887d6771d136d9ddca31b15adaad6ddf84f6005711250', '2026-12-19 13:48:42', 0, '2026-12-19 12:18:42');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `secciones`
--

CREATE TABLE `secciones` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `num_columnas` tinyint(3) UNSIGNED NOT NULL DEFAULT 3,
  `es_herramientas` tinyint(1) NOT NULL DEFAULT 0,
  `orden_visual` int(11) NOT NULL DEFAULT 1,
  `activa` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `secciones`
--

INSERT INTO `secciones` (`id`, `nombre`, `num_columnas`, `es_herramientas`, `orden_visual`, `activa`) VALUES
(1, 'Bienvenida', 3, 0, 1, 1),
(2, 'General', 3, 0, 2, 1),
(3, 'Herramientas', 1, 1, 3, 1),
(4, 'Información', 3, 0, 4, 1),
(5, 'PrePago', 3, 0, 3, 1),
(6, 'Fallos', 3, 0, 3, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `textos_agente`
--

CREATE TABLE `textos_agente` (
  `id` int(10) UNSIGNED NOT NULL,
  `usuario_id` int(10) UNSIGNED NOT NULL,
  `texto_base_id` int(10) UNSIGNED NOT NULL,
  `contenido_personalizado` text NOT NULL,
  `actualizado_en` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `textos_agente`
--

INSERT INTO `textos_agente` (`id`, `usuario_id`, `texto_base_id`, `contenido_personalizado`, `actualizado_en`) VALUES
(1, 1, 1, 'Bienvenido a Llamaya. Mi nombre es XXXXXXXX ¿En qué te puedo ayudar por favor?\r\n\r\n', '2026-12-19 15:20:08');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `textos_base`
--

CREATE TABLE `textos_base` (
  `id` int(10) UNSIGNED NOT NULL,
  `grupo_id` int(10) UNSIGNED NOT NULL,
  `resumen` varchar(160) NOT NULL,
  `contenido` text NOT NULL,
  `orden_visual` int(11) NOT NULL DEFAULT 1,
  `actualizado_en` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `textos_base`
--

INSERT INTO `textos_base` (`id`, `grupo_id`, `resumen`, `contenido`, `orden_visual`, `actualizado_en`) VALUES
(1, 1, 'Bienvenido a Llamaya Mi nombre es.....', 'Bienvenido a Llamaya. Mi nombre es Teodoro M.. ¿En qué te puedo ayudar por favor?\r\n\r\n', 1, '2026-12-19 15:23:14'),
(2, 2, 'Aunque la solución defintiva esté pendiente, ¿te ha quedado claro cómo vamos a gestionar la resolución de tu caso?\r\n\r\n', 'Aunque la solución defintiva esté pendiente, ¿te ha quedado claro cómo vamos a gestionar la resolución de tu caso?\r\n\r\n\r\n', 1, '2026-12-19 16:52:30'),
(3, 3, 'Linea no registrada con este nombre', 'Te informo de que la línea no está registrada a nombre de XXXXXXXXXXXXX. \r\n\r\n\r\n', 1, '2026-12-19 17:08:28'),
(4, 4, 'Seguridad nivel 2', 'Adicionalmente, por motivos de seguridad, necesito que respondas a estas preguntas:\r\n\r\n   - ¿Eres el titular de la línea?\r\n\r\n   - ¿Has usado la línea de forma normal fuera de España, durante los últimos 7 o 15 días?\r\n\r\n   - ¿Has realizado llamadas internacionales de forma normal en los últimos 30 días? En caso afirmativo, ¿puedes indicarme un número internacional al que has llamado? Las preguntas se refieren a llamadas directas, no a través de WhatsApp u otras aplicaciones.\r\n\r\n   - ¿Has realizado llamadas nacionales con normalidad en los últimos 15 días? Si es así, facilítame un número nacional al que hayas llamado. Llamadas directas.\r\n\r\n   - ¿podrías indicarme el importe de tu última recarga?\r\n\r\n   - ¿Dónde realizaste la última recarga?: ¿en un punto de venta, en la aplicación o en la web?, XXXXXXXX.', 1, '2026-12-19 17:23:37'),
(5, 5, 'Bienvenido a Lebara. Mi nombre es XXXXXXXX ¿En qué te puedo ayudar por favor?\r\n\r\n', 'Bienvenido a Lebara. Mi nombre es XXXXXXXX ¿En qué te puedo ayudar por favor?\r\n\r\n', 1, '2026-12-19 17:58:11'),
(6, 6, 'Bonos en UE, fuera de España', 'XXXXX, te informo de que fuera de España; en la Unión Europea no puedes usar todos los gigas del bono, solo puedes usar:\r\n        \r\nTARIFAS DEL ROAMING.\r\n- BONO 5:  7.5 GB Roaming. 5€\r\n- BONO 10: 16.5 GB Roaming. 10€.\r\n- BONO 15: 24.8 GB Roaming. 15€\r\n- BONO 20: 33.10 GB Roaming. 20€', 1, '2026-12-21 21:45:03'),
(7, 7, 'Bonos en UE, fuera de España', 'XXXXX, te informo de que fuera de España; en la Unión Europea no puedes usar todos los gigas del bono, solo puedes usar:\r\n\r\nTARIFAS DEL ROAMING.\r\n- TODO INCLUIDO 7: 7 GB roaming. 7.00€. \r\n- TODO INCLUIDO 10: 16.5 GB roaming. 10.00€.\r\n- TODO INCLUIDO 15: 24.8 GB roaming. 15.00€. \r\n- TODO INCLUIDO 20: 33.10 GB roaming. 20.00€.\r\n- TODO INCLUIDO 30: 45.01 GB GB en roaming. 30.00€.\r\n', 1, '2026-12-21 21:39:52'),
(13, 1, 'Bienvenida sin pregunta\r\n', 'Bienvenido a Llamaya. Mi nombre es XXXXXXXX.\r\n\r\n', 1, '2026-12-21 19:36:13'),
(23, 2, 'Ha sido un placer. ¿Tienes alguna otra consulta en la que pueda ayudarte?', 'Ha sido un placer. ¿Tienes alguna otra consulta en la que pueda ayudarte?', 1, '2026-12-19 16:53:46'),
(24, 2, 'XXXX, ¿Puedo ayudarte con algo más?', 'XXXX, ¿Puedo ayudarte con algo más?\r\n', 1, '2026-12-19 16:55:45'),
(25, 2, '¿Se ha resuelto tu consulta?', '¿Se ha resuelto tu consulta?', 1, '2026-12-19 16:56:55'),
(26, 2, 'Me alegra haberte ayudado. Como no tienes ninguna otra consulta, te agradecería que respondieras a la siguiente encuesta. Que tengas una feliz tarde:', 'Me alegra haberte ayudado. Como no tienes ninguna otra consulta, te agradecería que respondieras a la siguiente encuesta. Que tengas una feliz tarde:', 1, '2026-12-19 16:58:19'),
(27, 3, 'Linea no registrada con este documento', 'Te informo de que la línea no está registrada con el documento XXXXXXXX.', 1, '2026-12-19 17:08:08'),
(29, 3, 'Necesito nombre y documento del titular', 'Necesito que me indique por favor:\r\n	- Nombre completo del titular.\r\n	- Número del documento con el que el titular compró la tarjeta SIM por favor.', 1, '2026-12-19 17:11:51'),
(30, 3, 'Necesito numero del documento registrado en la linea', 'Indícame el número del documento con el que compraste la línea, si has solicitado cambio de documento, indicame el registrado en la misma, por favor', 1, '2026-12-19 17:15:08'),
(31, 3, 'Tu nombre para dirigirme a ti', 'Por favor, indícame tu nombre para dirigirme a ti.', 1, '2026-12-19 17:18:36'),
(32, 4, 'Debe contactarnos el titular de la linea', 'Para realizar esta gestión, es necesario que contacte con nosotros el titular de la linea. Por la ley de protección de datos, solo podemos gestionar lo que nos pides con el titular de la línea.\r\n', 1, '2026-12-19 17:24:30'),
(33, 4, 'Este número no aparece en tu registro de llamadas', 'El número XXXXXXXXX no aparece en tu historial de llamadas normales de los últimos XXXXX días.', 1, '2026-12-19 17:29:49'),
(34, 4, 'En tu registro aparecen llamadas nacionales', 'En tu registro de llamadas de los últimos 15 días, aparecen llamadas nacionales realizadas de forma normal-directa.', 1, '2026-12-19 17:33:36'),
(36, 4, 'Aparecen llamadas internacionales en tu registro', 'En tu registro de llamadas de los últimos 30 días, aparecen llamadas internacionales realizadas de forma normal-directa.\r\n', 1, '2026-12-19 17:36:12'),
(37, 4, 'Sin ese dato no puedo gestionar tu consulta. Lo siento, pero así lo exige la ley.', 'Sin ese dato no puedo gestionar tu consulta. Lo siento, pero así lo exige la ley.', 1, '2026-12-19 17:39:12'),
(38, 4, 'XXXXXXX, si no respondes correctamente a todas las preguntas de seguridad, no puedo gestionar tu consulta. Lo exige la ley de protección de datos.', 'XXXXXXX, si no respondes correctamente a todas las preguntas de seguridad, no puedo gestionar tu consulta. Lo exige la ley de protección de datos.', 1, '2026-12-19 17:40:16'),
(39, 9, 'Gracias por tu amable espera.', 'Gracias por tu amable espera.', 1, '2026-12-19 17:44:18'),
(40, 9, 'Gracias por tu colaboración.', 'Gracias por tu colaboración.', 1, '2026-12-19 17:45:14'),
(41, 9, 'Un momento por favor', 'Un momento por favor', 1, '2026-12-19 17:47:23'),
(42, 9, 'Lo siento mucho', 'Lo siento mucho', 1, '2026-12-19 17:48:13'),
(48, 1, 'Petición sin numero', 'Para tramitar tu consulta, necesito que me indiques nombre completo y documento de identidad del titular, por favor. \r\n', 1, '2026-12-21 19:37:47'),
(49, 1, 'Para tramitar tu consulta, necesito que me indiques número de teléfono, nombre completo y documento de identidad del titular, por favor.', 'Para tramitar tu consulta, necesito que me indiques número de teléfono, nombre completo y documento de identidad del titular, por favor.', 1, '2026-12-21 19:38:44'),
(52, 5, 'Bienvenida pregunta', 'Bienvenido a Lebara. Mi nombre es XXXXXXXX.', 1, '2026-12-21 19:46:27'),
(53, 11, '¿En qué te puedo ayudar por favor?', 'Gracias por la información, ¿En qué te puedo ayudar por favor?', 1, '2026-12-21 19:50:10'),
(54, 11, '¿A qué te refieres?', '¿A qué te refieres?', 1, '2026-12-21 19:50:34'),
(55, 11, 'Todavía no entiendo tu consulta. ¿Podrías decirme en qué puedo ayudarte por favor?', 'Todavía no entiendo tu consulta. ¿Podrías decirme en qué puedo ayudarte por favor?', 1, '2026-12-21 19:50:54'),
(56, 11, '¿Quieres recargar ahora?', '¿Quieres recargar ahora?', 1, '2026-12-21 19:51:16'),
(57, 11, '¿De cuánto quieres hacer la recarga?', '¿De cuánto quieres hacer la recarga?', 1, '2026-12-21 19:51:40'),
(58, 15, '¿Quieres solicitar un anticipo de saldo?', '¿Quieres solicitar un anticipo de saldo?', 1, '2026-12-21 20:17:44'),
(59, 15, 'Para recibir un anticipo de saldo, es necesario que primero recibas un mensaje con la oferta.', 'XXXXXX, para poder recibir un anticipo de saldo, es necesario que primero recibas un mensaje con la oferta. Este proceso no lo gestionamos directamente desde el área de Atención al Cliente, ya que no somos el departamento encargado de los anticipos. Si no has recibido dicho mensaje, lamentablemente no podemos facilitarte el anticipo desde aquí, ya que solo se concede a través de los mensajes de ofrecimiento. Te recomendamos estar pendiente de tus notificaciones, ya que, si eres elegible, recibirás el mensaje correspondiente con las instrucciones para acceder al anticipo.\r\n\r\n¿Has recibido el mensaje de ofrecimiento de anticipo de saldo?\r\n', 1, '2026-12-21 20:20:03'),
(60, 15, 'Para consultar si eres candidato en solicitar un ANTICIPO de saldo', 'Para consultar si eres candidato en solicitar un ANTICIPO de saldo debes enviar un SMS con la palabra ANTICIPO al 22333.', 1, '2026-12-21 20:21:01'),
(61, 15, 'Evitar volver a recibir mensaje de ofrecimiento', 'XXXXXX, para evitar que se te vuelva a enviar mensajes de ofrecimiento del anticipo solo debes de enviar un SMS con las letras; ST al 22333 para baja del servicio.', 1, '2026-12-21 20:22:32'),
(62, 15, 'Baja anticipo automático', 'XXXXXXX, para dar de baja el servicio de anticipo de saldo automático debes enviar la palabra AUTO*STOP al 22333.', 1, '2026-12-21 20:23:37'),
(63, 16, 'Nuestros bonos no funcionan ahí', 'XXXXXX sí le va a funcionar la línea en XXXXX, pero nuestros bonos no funcionan ahí. Tendrá que disponer de saldo normal para navegar por internet o llamar.', 1, '2026-12-21 21:18:41'),
(64, 16, 'No internet allí, solo llamadas y SMS', 'XXXXXX, te informo de que en XXXXXX no dispones de servicio de datos; solo funcionan las llamadas de voz y los SMS.', 1, '2026-12-21 21:20:45'),
(65, 16, 'Reino Unido', 'XXXX, te informo de que se cambiaron las condiciones del uso del Roaming, es decir que, nuestros bonos ya no funcionan en Reino Unido - Inglaterra, para que te funcione el internet y las llamadas, debes disponer de saldo normal en la línea.\r\n\r\nSe te cobrará 25 euros por giga de internet.\r\n\r\nTambién tenemos bonos que funcionan en Reino Unido: \r\n- El bono diario UK, que cuesta 5 euros y te da 1 giga de internet por día.\r\n- El bono semanal UK, que cuesta 10 euros y te da 7 gigas durante 7 días.\r\n', 1, '2026-12-21 21:23:50'),
(66, 16, 'Activar el Roaming', 'Para activar el Roaming debes activar primero la itinerancia de datos en tu teléfono, así cuando estés a punto de entrar en el país te aparecerá una notificación para activar el Roaming, le das a la notificación, y con eso se activa.\r\n\r\nLa activación no tiene coste adicional.\r\n', 1, '2026-12-21 21:25:06'),
(67, 16, 'Bonos en UE, fuera de España', 'XXXXX, te informo de que fuera de España; en la Unión Europea no puedes usar todos los gigas del bono, solo puedes usar:', 1, '2026-12-21 21:51:07'),
(68, 6, 'BONO 5:  7.5 GB Roaming. 5€', 'BONO 5:  7.5 GB Roaming. 5€', 1, '2026-12-21 21:48:50'),
(69, 6, 'BONO 10: 16.5 GB Roaming. 10.00€.', 'BONO 10: 16.5 GB Roaming. 10.00€.', 1, '2026-12-21 21:43:13'),
(70, 6, 'BONO 15: 24.8 GB Roaming. 15 euros', 'BONO 15: 24.8 GB Roaming. 15 euros', 1, '2026-12-21 21:46:53'),
(71, 6, 'BONO 20: 33.10 GB Roaming. 20 euros', 'BONO 20: 33.10 GB Roaming. 20 euros', 1, '2026-12-21 21:47:27'),
(72, 7, 'TODO INCLUIDO 7: 7 GB roaming. 7.00€. ', 'TODO INCLUIDO 7: 7 GB roaming. 7.00€.', 1, '2026-12-21 21:54:03'),
(73, 7, 'TODO INCLUIDO 10: 16.5 GB roaming. 10.00€.', 'TODO INCLUIDO 10: 16.5 GB roaming. 10.00€.', 1, '2026-12-21 21:54:41'),
(74, 7, 'TODO INCLUIDO 15: 24.8 GB roaming. 15.00€.', 'TODO INCLUIDO 15: 24.8 GB roaming. 15.00€.', 1, '2026-12-21 21:55:08'),
(75, 7, 'TODO INCLUIDO 20: 33.10 GB roaming. 20.00€.', 'TODO INCLUIDO 20: 33.10 GB roaming. 20.00€.', 1, '2026-12-21 21:55:28'),
(76, 7, 'TODO INCLUIDO 30: 45.01 GB GB en roaming. 30.00€.', 'TODO INCLUIDO 30: 45.01 GB GB en roaming. 30.00€.', 1, '2026-12-21 21:55:51'),
(78, 6, 'Ya no tienes gigas para el Roaming, debes recargar y activar otro bono por favor.', 'Ya no tienes gigas para el Roaming, debes recargar y activar otro bono por favor.\r\n\r\nTARIFAS DEL ROAMING.\r\n- BONO 5:  7.5 GB Roaming. 5€\r\n- BONO 10: 16.5 GB Roaming. 10€.\r\n- BONO 15: 24.8 GB Roaming. 15€\r\n- BONO 20: 33.10 GB Roaming. 20€', 1, '2026-12-21 22:01:59'),
(79, 7, 'Ya no tienes gigas para el Roaming, debes recargar y activar otro bono por favor.', 'Ya no tienes gigas para el Roaming, debes recargar y activar otro bono por favor.\r\n\r\nTARIFAS DEL ROAMING.\r\n- TODO INCLUIDO 7: 7 GB roaming. 7.00€. \r\n- TODO INCLUIDO 10: 16.5 GB roaming. 10.00€.\r\n- TODO INCLUIDO 15: 24.8 GB roaming. 15.00€. \r\n- TODO INCLUIDO 20: 33.10 GB roaming. 20.00€.\r\n- TODO INCLUIDO 30: 45.01 GB GB en roaming. 30.00€.', 1, '2026-12-21 22:02:17'),
(80, 16, 'Desde ATC no vemos GB roaming.', 'Desde Atención al Cliente no podemos consultar los megas restantes en roaming. Cuando hayas consumido el 80 % de tu bono disponible, recibirás un SMS de aviso.', 1, '2026-12-21 22:07:31'),
(81, 17, 'La diferencia entre saldo y bono está en que:\r\nSaldo normal', 'La diferencia entre saldo y bono está en que:\r\nSaldo normal, es el dinero que tienes disponible en tu línea. Puedes usarlo para:\r\n- Hacer llamadas nacionales e internacionales.\r\n- Enviar SMS.\r\n- Navegar por internet (sin bono).\r\n- Activar bonos o servicios.\r\n- Usar servicios especiales (por ejemplo, números de tarificación adicional).\r\n\r\nBono, es un paquete que compras con tu saldo y que incluye un servicio específico por un precio fijo, durante un periodo determinado (normalmente 28 días).\r\nPor ejemplo:\r\n- Bono de datos: incluye gigas para navegar.\r\n- Bono de minutos: incluye llamadas nacionales o internacionales.\r\n- Bonos combinados: incluyen datos + minutos.\r\n', 1, '2026-12-21 22:13:29'),
(82, 18, 'Foto de sim o captura de app', '¿Podrías enviarme una foto de la SIM o una captura de la aplicación?', 1, '2026-12-21 22:21:13'),
(83, 18, 'Contactos Llamaya Morado', 'XXXXX, debes contactar con el siguiente departamento para gestionar tu consulta.\r\n91 076 96 51\r\nCliente de contrato: 2376\r\nCliente de prepago: 22955\r\nWhatsApp: 622 277 490\r\nDesde el extranjero: 911 338 944 (coste según tarifa).', 1, '2026-12-21 22:22:14'),
(84, 2, 'Skill de espera si no hay respuesta', 'Veo que en estos momentos no puedes responder, pero no te preocupes, si necesitas nuestra ayuda, no dudes en ponerte en contacto con nosotros', 1, '2026-12-21 22:34:51'),
(85, 19, 'Cómo acumular los gigas', 'Te informo que para acumular los gigas de tu bono, es importante que no actives un bono nuevo al hacer la recarga. Lo que debes hacer es recargar saldo normal antes de la fecha de caducidad del bono actual. De esta forma, el sistema utilizará automáticamente ese saldo para renovar el mismo bono y así se acumularán los gigas que no hayas consumido. Además, recuerda que debes recargar un importe igual o superior al precio del bono que ya tienes activado, para que la renovación se realice correctamente.', 1, '2026-12-22 09:54:04'),
(86, 20, 'En Llamaya tenemos estupendas tarifas y bonos:', 'En Llamaya tenemos estupendas tarifas y bonos:\r\n\r\n- BONO 5: 25GB de ellos 7.5 GB Roaming, 100 minutos nacionales y 100 minutos internacionales.\r\n\r\n- BONO 7: 50GB, 100 minutos nacionales y 100 minutos internacionales.\r\n\r\n- BONO 10: 100GB de ellos 16.5 GB Roaming, llamadas ilimitadas a España y 400 minutos internacionales.\r\n\r\n- BONO 15: 150GB de ellos 24.8 GB Roaming, llamadas ilimitadas a España y 1000 minutos internacionales.\r\n\r\n- BONO 20: 200GB de ello 33.10 GB Roaming, llamadas ilimitadas a España y 1000 minutos internacionales.', 1, '2026-12-22 10:12:10'),
(87, 21, 'En Lebara tenemos estupendas tarifas y bonos:', 'En Lebara tenemos estupendas tarifas y bonos:\r\n- TODO INCLUIDO 7: 7GB de internet, llamadas ilimitadas y 100 minutos internacionales (7.GB roaming). 7.00€. \r\n\r\n- TODO INCLUIDO 10: 60 GB + 40 GB gratis, de internet, llamadas ilimitadas y 500 minutos internacionales (16.5 GB roaming). 10.00€.\r\n\r\n- TODO INCLUIDO 15: 150 GB + 100 GB gratis, de internet, llamadas ilimitadas y 1000 minutos internacionales (24.8 GB roaming). 15.00€.\r\n\r\n- TODO INCLUIDO 20: 200 GB + 100 GB gratis, de internet 200 GB, llamadas ilimitadas y 1000 minutos internacionales (33.10 GB roaming). 20.00€.\r\n\r\n- TODO INCLUIDO 30: 220 GB de internet, llamadas ilimitadas y 2000 minutos internacionales(45.01 GB en roaming). 30.00€.', 1, '2026-12-22 10:10:26'),
(89, 6, 'Bonos diario - semanal', 'XXXXX, te informo que el bono que tienes activado no te permite usar internet allí. Para poder usar internet allí, necesitas tener saldo normal en tu línea.\r\nSe te cobrará 250 euros por cada giga. \r\n\r\nAlternativamente, puedes activar:\r\n- El bono diario por 10 euros, que te ofrece un giga al día.\r\n- El bono semanal por 20 euros, que te proporciona siete gigas durante siete días.', 1, '2026-12-22 10:20:49'),
(90, 22, 'Periodo de vida de 120 días sin recargar', 'XXXXXX, te informo de que nuestras líneas tienen un periodo de vida de 120 días sin recargar.\r\nSi no realizas una recarga durante un periodo prolongado (generalmente 90 días desde la última actividad con saldo), la línea entra en un estado de suspensión temporal.\r\nEn esta etapa, no podrás hacer llamadas ni usar datos, pero sí podrás recibir llamadas por un tiempo limitado.\r\n\r\nSi no se realiza ninguna recarga adicional ni se reactiva la línea durante el periodo de gracia, la SIM se desactivará permanentemente. En ese momento, perderás el número.\r\n\r\nPara evitarlo:\r\n- Tenemos un servicio que mantiene la línea activada durante 31 días. Este servicio cuesta 2 euros de saldo y se renueva automáticamente si tienes 2 euros o más de saldo en la línea.', 1, '2026-12-22 10:27:45'),
(91, 22, 'Keep my number', 'Tenemos un servicio que mantiene la línea activada durante 31 días (Keep my number). Este servicio cuesta 2 euros de saldo y se renueva automáticamente si tienes 2 euros o más de saldo en la línea.', 1, '2026-12-22 10:30:27'),
(92, 22, 'No activar la linea fuera de España', 'XXXXXX, agradecemos tu confianza en nuestros servicios y queremos ofrecerte la mejor experiencia posible.\r\nEs importante que sepas que, para que nuestras líneas funcionen correctamente, debes activarlas estando en España.\r\nSi la activación se realiza fuera del territorio español, lamentablemente la línea no podrá operar.\r\nTe recomendamos que realices este proceso en España, para garantizar así el correcto funcionamiento del servicio.', 1, '2026-12-22 10:33:25'),
(93, 22, 'Cuando estés en España, ponte en contacto con nosotros para activar la línea correctamente.', 'Cuando estés en España, ponte en contacto con nosotros para activar la línea correctamente.', 1, '2026-12-22 10:35:55'),
(94, 23, 'Servicio de terceros, el cual no gestionamos', 'XXXXX, tras revisar el caso que nos has descrito y lamentablemente, parece estar relacionado con un servicio/aplicación de terceros, el cual no gestionamos directamente.\r\n\r\nPara una resolución efectiva, te recomendamos que te comuniques directamente con el soporte del servicio/aplicación en cuestión.\r\n', 1, '2026-12-22 10:41:54'),
(95, 23, 'Correo soporte de Whatsapp', 'Tienes que enviar un correo electrónico a support@support.whatsapp.com', 1, '2026-12-22 10:42:57'),
(96, 24, 'Se te ha cobrado 0.50 Euros de tu saldo por el servicio marketplace', 'XXXXXX, te informo que el XXXXX se te ha cobrado 0.50 Euros de tu saldo por el servicio marketplace al que te suscribiste.', 1, '2026-12-22 10:50:16'),
(97, 24, 'El Marketplace es un servicio de suscripciones, los clientes', 'El Marketplace es un servicio de suscripciones, los clientes pueden realizar suscripciones a servicios de pago independiente al bono que tengan activado, como: contenido de lectura, juegos, etc. \r\nTiene un coste adicional de 0.5 euros tras el periodo gratuito.', 1, '2026-12-22 10:51:56'),
(98, 24, 'Ya te he dado de baja del Marketplace.', 'XXXXX, no te preocupes, ya te he dado de baja del Marketplace.', 1, '2026-12-22 10:54:04'),
(99, 22, 'No tenemos contratos, somos pr-epago', 'Actualmente en nuestra compañía no contamos con el servicio de contrato, somos una empresa de prepago, pero al pertenecer al grupo MasMóvil te facilito el siguiente número de teléfono donde te informarán de las estupendas promociones que tenemos:\r\n900 696 000.', 1, '2026-12-22 10:58:28'),
(100, 25, '¿Quieres cambio de titularidad?', '¿Quieres solicitar el cambio de titularidad?', 1, '2026-12-22 11:05:08'),
(101, 25, '¿Certificado de titularidad?', '¿Quieres el certificado de titularidad?', 1, '2026-12-22 11:06:31'),
(102, 25, '¿Registros de uso de la linea?', '¿Deseas los registros de uso de la linea?', 1, '2026-12-22 11:07:59'),
(103, 25, 'Solo 6 últimos meses', 'Lamentablemente, solo puedo solicitar el registro de los últimos 6 meses.\r\nMe gustaría poder ayudarle más en este caso, pero ese es el límite disponible.', 1, '2026-12-22 11:10:05'),
(104, 25, 'Ya te he enviado el certificado de titularidad', 'XXXXXX, ya te he enviado el certificado de titularidad. Por favor, verifica si lo has recibido.', 1, '2026-12-22 11:11:05'),
(105, 25, 'Ya te he enviado los registros de uso de tu línea', 'Ya te he enviado los registros de uso de tu línea. Durante el día lo irás recibiendo progresivamente.\r\n', 1, '2026-12-22 11:12:48'),
(106, 25, 'Enviado el certificado y registro de uso', 'XXXXXX, ya te he enviado el certificado de titularidad. Por favor, verifica si lo has recibido. Ya te hemos enviado también los registros de uso de tu línea. Durante el resto del día lo irás recibiendo progresivamente.', 1, '2026-12-22 11:13:52'),
(107, 26, '¿Quieres solicitar facturas?', '¿Quieres solicitar las facturas de tus recargas?', 1, '2026-12-22 11:17:27'),
(108, 26, 'Plazo de 30 días - facturas', 'Desde atención al cliente no podemos emitir facturas, solo podemos solicitarlas. El plazo de envío es de 30 días laborales, pero sí te puedo enviar ahora mismo el registro de recargas de los últimos 6 meses.', 1, '2026-12-22 11:19:22'),
(109, 26, '¿Dónde realizaste las recargas cuyas facturas necesitas?', '¿Dónde realizaste las recargas cuyas facturas necesitas? ¿Fue en un punto de venta, en la aplicación o en la web?', 1, '2026-12-22 11:20:23'),
(110, 26, 'Solo facturas de web y app', 'XXXXXX, solo podemos solicitar facturas de recargas realizadas a través de nuestra página web o aplicación. Si realizaste la recarga en un punto de venta, el ticket sirve como factura.\r\n', 1, '2026-12-22 11:22:29'),
(111, 26, 'Datos de las recargas para factura', 'XXXXX, gracias, indicame:\r\n- La dirección completa de tu domicilio incluyendo el código postal.\r\n- Tu correo electrónico.\r\n- Fechas y horas en las que hiciste las recargas cuyas facturas necesitas.\r\n- Los importes de las recargas.\r\n Por favor', 1, '2026-12-22 11:28:15'),
(112, 26, 'Ya he solicitado la factura, la recibirás en un plazo de 30 días laborables.', 'XXXXXX, no te preocupes, ya he solicitado la factura, la recibirás en un plazo de 30 días laborables. El código del trámite es XXXXXXXX.', 1, '2026-12-22 11:30:26'),
(113, 26, 'PLAZO DEL TICKET', 'XXXXX, este es el procedimiento establecido y no es posible realizar excepciones individuales, por lo que es necesario esperar dicho plazo. Gracias por tu comprensión.', 1, '2026-12-22 11:33:22'),
(114, 27, '¿Quieres presentar una queja?', '¿Quieres presentar una queja?', 1, '2026-12-22 11:37:07'),
(115, 27, 'Si deseas presentar una queja, por favor, indica en esta conversación', 'XXXXXX, si deseas presentar una queja, por favor, indica en esta conversación lo que quieres incluir. Lo añadiré a la reclamación y te facilitaré el número de seguimiento correspondiente.', 1, '2026-12-22 11:38:10'),
(116, 27, 'No te preocupes, ya he abierto tu queja', 'XXXXXX, no te preocupes, ya he abierto tu queja. El número de referencia de la misma es XXXXXXXX.', 1, '2026-12-22 11:39:22'),
(117, 27, 'CONTACTO DE GLS', 'XXXXXX, no te preocupes. Debes llamar al +34 91 080 62 29, que es la empresa encargada de los pedidos. La referencia de tu pedido es XXXXXXX.', 1, '2026-12-22 11:42:30'),
(118, 6, '63200121 buzón de voz Roaming', 'El teléfono del buzón de voz en Roaming es 63200121', 1, '2026-12-22 11:48:05'),
(119, 28, '¿Deseas un duplicado de tu tarjeta SIM?', '¿Deseas solicitar un duplicado de tu tarjeta SIM?', 1, '2026-12-22 11:59:47'),
(120, 28, 'Ofrecimiento E-sim', 'XXXXX, si tu móvil es compatible con eSIM, podemos enviarte un código QR para que lo escanees y conviertas tu línea en una eSIM, manteniendo el mismo número y el mismo funcionamiento.\r\n\r\nLa única diferencia es el formato de la tarjeta. Además, la eSIM tiene varias ventajas:\r\n- No necesitas una tarjeta SIM física.\r\n- Puedes instalarla directamente en el móvil.\r\n- Si tu dispositivo permite varias líneas, puedes utilizar la eSIM junto con otra SIM.\r\n\r\nEs una opción más cómoda, rápida y evita tener que manipular o cambiar la tarjeta física.', 1, '2026-12-22 12:02:13'),
(121, 28, 'Para solicitar un duplicado y recuperar tu número de móvil', 'XXXXXXX, te informo de que, para solicitar un duplicado y recuperar tu número de móvil, es necesario que vayas a un locutorio y pidas una tarjeta sin registrar.\r\n- Cuando tengas la tarjeta, vuelve a contactar con nosotros y haremos que funcione con el mismo número.\r\n- Solo se pueden hacer duplicados y recuperar números de teléfono con las tarjetas sin registrar.\r\n- Debes presentar tu número de teléfono y el documento de identidad del titular de la línea, ya que es una gestión exclusiva del mismo.\r\n\r\n¿Tienes ya la tarjeta para hacer el duplicado?', 1, '2026-12-22 12:04:42'),
(122, 28, '¿Ya tienes la tarjeta para hacer el duplicado?', '¿Ya tienes la tarjeta para hacer el duplicado?', 1, '2026-12-22 12:06:02'),
(123, 28, 'Solicitud del ICCID', 'XXXXX, escríbame el número largo (el ICCID) que empieza  en la tarjeta por 8934048..... por favor.\r\n', 1, '2026-12-22 12:07:00'),
(124, 28, 'Djárdel 1', '', 1, '2026-12-22 12:10:42'),
(125, 28, 'Ya puedes introducir tu nueva tarjeta en el dispositivo', 'Estupendo XXXXX, hemos procedido al reemplazo de tu SIM así que ya puedes introducir tu nueva tarjeta en el dispositivo y esperar unos 10 minutos a que se conecte a la red.\r\n- Inserta tu nueva SIM en tu móvil, marca el PIN que aparece en la nueva SIM, y tendrás el mismo número de antes.\r\n- Disfrutarás de las mismas ventajas que tenías. \r\n- Tiene activado el XXXXXXXXXXXXXX, que se caducará el XXXXXXXXX.\r\n\r\n¿Podrías confirmarme si ya dispones de servicio por favor? ', 1, '2026-12-22 12:15:45'),
(126, 9, 'Por favor, hazlo y avísame.', 'Por favor, hazlo y avísame.', 1, '2026-12-22 12:18:21'),
(131, 29, '¿Quieres convertir tu línea en una eSIM?', '¿Quieres convertir tu línea en una eSIM?', 1, '2026-12-22 12:30:50'),
(132, 29, '¿Quieres un nuevo código QR para activar la eSIM?', '¿Quieres que te envíe un nuevo código QR para activar la eSIM?', 1, '2026-12-22 12:31:49'),
(133, 29, 'Indícame el correo donde quieres recibir el QR', 'XXXXX, por favor, indícame el correo electrónico donde quieres recibir el QR.\r\n', 1, '2026-12-22 12:32:37'),
(134, 29, 'Ya te he enviado el QR, escanea lo por favor.', 'Gracias, ya te he enviado el QR, escanea lo por favor.\r\n- Para poder instalar la eSIM es necesario que tu dispositivo tenga conexión a internet. Asegúrate de conectarlo previamente a una red WIFI.\r\n- Recuerda que, por seguridad, solo tienes 24 horas para instalar tu tarjeta virtual y que cada código QR solo vale una vez. Si quieres cambiar tu línea a otro dispositivo con E-SIM y necesitas reactivarla, deberás solicitar un nuevo código contactando nuevamente con atención al cliente.\r\n- Recuerda que al hacer el cambio de SIM a E-SIM se pierde la configuración de APN.\r\n- La ESIM tiene que activarse en territorio español para un correcto funcionamiento.\r\n- Una vez tu E-SIM esté activada, si tenías una SIM física en el teléfono, tendrás que retirarla ya que dejará de ser válida. \r\n\r\nPor favor, hazlo y avísame, XXXXXXXXX.', 1, '2026-12-22 12:33:16'),
(135, 29, 'Djárdel 2', '', 1, '2026-12-22 12:35:21'),
(136, 30, '¿Quieres envío de SIM a tu casa?', '¿Quieres que solicite el envío de la SIM a tu domicilio?', 1, '2026-12-22 13:43:35'),
(137, 30, 'Ya he solicitado el envío de la SIM a tu casa', 'XXXX, gracias, ya he solicitado el envío de la SIM a tu casa, el coste del duplicado es gratuito y, el plazo de entrega es de 3 a 5 días laborables.\r\n- Se te entregará la tarjeta en XXXXXXXXXXXXXXXXXXXXXXXXXX\r\n- La tarjeta SIM se te entregará después de la verificación del Documento de identidad.\r\n- Recibirás la SIM activa, con el bono, saldo que tenga disponible en ese momento.', 1, '2026-12-22 13:47:13'),
(138, 30, 'Djárdel 3', '', 1, '2026-12-22 13:51:18'),
(139, 30, 'Djárdel 4', '', 1, '2026-12-22 13:51:18'),
(140, 31, 'Port entrante - Llamaya', '¡Gracias por tu interés! Para traer tu número con nosotros, debes solicitar la portabilidad a través de nuestra página web: https://www.llamaya.com/contratar/bono100 o en un punto de venta, ya que desde Atención al Cliente no gestionamos este trámite.\r\n\r\nSi te parece bien, indícame tu código postal y te informaré de los puntos de venta disponibles en tu localidad.', 1, '2026-12-22 14:04:49'),
(141, 31, 'Port entrante - Lebara', '¡Gracias por tu interés! Para traer tu número con nosotros, debes solicitar la portabilidad a través de nuestra página web: https://lebaraspain.es/contratar/todo_incluido_10 o en un punto de venta, ya que desde Atención al Cliente no gestionamos este trámite.\r\n\r\nSi te parece bien, indícame tu código postal y te informaré de los puntos de venta disponibles en tu localidad.', 1, '2026-12-22 14:06:37'),
(142, 31, 'Port saliente', 'Puedes solicitar la portabilidad directamente con la nueva compañía. Ellos se encargarán de gestionar el cambio y podrás conservar tu número de teléfono.', 1, '2026-12-22 14:07:38'),
(143, 31, 'Alta nueva Llamaya', '¡Gracias por tu interés! Puedes adquirir una línea nueva a través de nuestra página web: https://www.llamaya.com/contratar/bono100 o en cualquiera de nuestros puntos de venta. Desde Atención al Cliente no gestionamos nuevas altas.\r\n\r\nSi te parece bien, indícame tu código postal y te informaré de los puntos de venta disponibles en tu localidad.', 1, '2026-12-22 14:09:30'),
(144, 31, 'Alta nueva Lebara', '¡Gracias por tu interés! Puedes adquirir una línea nueva a través de nuestra página web: https://lebaraspain.es/contratar/todo_incluido_10 o en cualquiera de nuestros puntos de venta. Desde Atención al Cliente no gestionamos nuevas altas.\r\n        \r\nSi te parece bien, indícame tu código postal y te informaré de los puntos de venta disponibles en tu localidad.', 1, '2026-12-22 14:10:41'),
(145, 31, 'Indícame tu código postal y te informaré de los puntos de venta', 'Si te parece bien, indícame tu código postal y te informaré de los puntos de venta disponibles en tu localidad.\r\n', 1, '2026-12-22 14:14:54'),
(146, 31, 'Tienes puntos de ventas en:', 'Tienes puntos de ventas en:', 1, '2026-12-22 14:15:25'),
(147, 32, 'Error cliente', '* Detalle del problema: \r\n* Solución dada: \r\n* Cliente ha quedado conforme (Sí / No): sí', 1, '2026-12-23 17:36:40'),
(148, 32, 'Bono no deseado', '* Detalle del problema: el cliente no quiere el bono que ha activado o le han activado.\r\n* Bono activado:\r\n* Bono o saldo deseado:\r\n* Solución dada: desactivación del bono\r\n* Cliente ha quedado conforme (Sí / No): sí \r\n', 1, '2026-12-23 17:38:51'),
(149, 32, 'Devoluciones en tarjetas', '* Detalle del problema:\r\n* 4 últimos dígitos de la tarjeta de crédito / débito:\r\n* Fecha y hora de la transacción:\r\n* ID de ADYEN:\r\n* Importa a devolver:\r\n* Solución dada: solicitud de devolución al banco por favor.\r\n* Cliente ha quedado conforme (Sí / No): sí', 1, '2026-12-23 17:55:34'),
(150, 32, 'Linea terminada', '⦁ Detalle: quiere solicitar reactivar línea terminada.\r\n⦁ NOMBRE CLIENTE:\r\n⦁ LINEA QUE DESEA RECUPERAR:\r\n⦁ ICCID:\r\n⦁ FECHA SOLICITUD:\r\n⦁ MARCA:\r\n⦁ ULTIMA RECARGA:\r\n⦁ SOLUCION DADA: solicitud de reactivación de la línea terminada.\r\n⦁ CLIENTE CONFORME: sí.\r\n⦁ CONTACTO:', 1, '2026-12-23 17:55:34'),
(151, 32, 'Cambio de datos', '*ID DE CONVERSACIÓN:\r\n*SI PASA DPA 1 y 2\r\n*NACIONALIDAD (CORREGIR/CORRECTA):\r\n*DOCUMENTO REGISTRADO EN LA LÍNEA:\r\n*DOCUMENTO QUE DESEA REGISTRAR:\r\n*FECHA DE VALIDEZ DEL DOCUMENTO:\r\n*NOMBRE ERRÓNEO:\r\n*NOMBRE CORRECTO:\r\n*CERTIFICADO DE TITULARIDAD: sí\r\n*CORREO ELECTRONICO:\r\n*FECHA EN LA QUE SOLICITA EL HISTORIAL: últimos 6 meses\r\n*TIPO DE HISTORIAL QUE QUIERE EL CLIENTE: uso', 1, '2026-12-23 17:55:34'),
(152, 32, 'Ticket factura', '- Dirección: código postal, provincia.\r\n- Coreo electrónico:\r\n- Fecha y hora de las recargas:\r\n- ID de Adyen de las recargas:\r\n- Importe de las recargas:', 1, '2026-12-23 17:55:34'),
(153, 33, 'mini bono 20 GB.', 'mini bono 20 GB.', 1, '2026-12-23 17:59:02'),
(154, 33, 'ajuste 5 y bono 5', 'ajuste 5 y bono 5', 1, '2026-12-23 17:59:02'),
(155, 33, 'ajuste 7 y bono 7', 'ajuste 7 y bono 7', 1, '2026-12-23 17:59:02'),
(156, 33, 'ajuste 10 y bono 10', 'ajuste 10 y bono 10', 1, '2026-12-23 17:59:02'),
(157, 33, 'ticket de avería.', 'ticket de avería.', 1, '2026-12-23 17:59:02'),
(158, 23, 'Premios, averías, fallos Marketplace', 'Desde atención al cliente no gestionamos consultas relacionadas con los premios.\r\nPara gestionar tu consulta, debes acceder al siguiente enlace: https://www.llamaya.com/marketplace y dirigirte a la parte de contacto.\r\n\r\nAbajo del todo tienes la sección de contacto y te aparecerá para enviar tus datos y redactar lo sucedido para recibir una respuesta por parte del Marketplace.Pero siempre que estes dentro de tu área de cliente.', 1, '2026-12-23 18:19:01'),
(159, 22, 'Activ Keep Llamaya', 'Puedes activar el KEEP MY NUMBER enviando un mensaje al 3535 con la palabra CONSERVA.\r\nRecibirás un mensaje confirmando la activación del servicio. Si no lo recibes, debes volver a ponerte en contacto con nosotros para verificarlo', 1, '2026-12-23 18:26:38'),
(160, 22, 'Activ Keep Lebara', 'Puedes activar el KEEP MY NUMBER enviando un mensaje al 22333 con la palabra CONSERVA.\r\nRecibirás un mensaje confirmando la activación del servicio. Si no lo recibes, debes volver a ponerte en contacto con nosotros para verificarlo', 1, '2026-12-23 18:26:38'),
(161, 22, 'Notif en web Llamaya', 'XXXXXX, se trata de las línea, tanto las eSIM como las sim físicas funcionan igual, si se activan fuera de España no podrán ofrecer un buen rendimiento, de hecho aparece la notificación en nuestra web https://esim.llamaya.com/es le das a donde pone \"mas información\" en cualquiera de los bonos, en \"detalles\" aparece la notificación.', 1, '2026-12-23 21:36:52'),
(162, 22, 'Notif en web Lebara', 'XXXXXX, se trata de las línea, tanto las eSIM como las sim físicas funcionan igual, si se activan fuera de España no podrán ofrecer un buen rendimiento, de hecho aparece la notificación en nuestra web https://lebaraspain.es/esim/es le das a donde pone \"mas información\" en cualquiera de los bonos, en \"detalles\" aparece la notificación.', 1, '2026-12-23 21:37:31'),
(167, 34, '¿QR no recibido?', '¿Has hecho una compra de esim y no has recibido el QR?', 1, '2026-12-23 20:35:02'),
(168, 34, 'Petición de datos', 'Para poder tramitar tu consulta, necesito que me facilites tu correo electrónico, tu nombre completo y el documento de identidad del titular.', 1, '2026-12-23 20:35:02'),
(169, 34, 'Contacto Esim Llamaya', 'XXXXXX, me gustaría poder ayudarte directamente con su consulta, pero desde Atención al Cliente no gestionamos temas relacionados con eSIM.\r\n\r\nPara que tu caso sea atendido con mayor agilidad, te recomendamos acceder al siguiente enlace: https://esim.llamaya.com/es/contacto rellenar tus datos y describir brevemente tu situación.\r\n        \r\nEste es el departamento encargado de las ESIM y podrán ofrecerle la asistencia adecuada.', 1, '2026-12-23 20:35:02'),
(170, 34, 'Contacto Esim Lebara', 'XXXXXX, me gustaría poder ayudarte directamente con su consulta, pero desde Atención al Cliente no gestionamos temas relacionados con eSIM.\r\n\r\nPara que tu caso sea atendido con mayor agilidad, te recomendamos acceder al siguiente enlace: https://lebaraspain.es/esim/es/contacto rellenar tus datos y describir brevemente tu situación.\r\n        \r\nEste es el departamento encargado de las ESIM y podrán ofrecerle la asistencia adecuada.', 1, '2026-12-23 20:35:02'),
(171, 35, '¿Quieres el PIN y el PUK?', '¿Quieres que te facilite el PIN y el PUK?', 1, '2026-12-23 20:39:26'),
(172, 35, 'Entrega PIN y PUK', 'De acuerdo XXXX, el código PIN de tu SIM si no lo quieres cambiar es XXXXXX.\r\nEl PUK de la línea es XXXXXXXX. \r\nUna vez lo coloques te pedirá un nuevo PIN, el cual, deberás introducir dos veces.\r\n¿Has podido acceder?\r\n\r\nTe informo que también puedes ver el PIN y el PUK en la aplicación nuestra o en el Área del cliente de la web.\r\n\r\nPor favor, hazlo y avísame.', 1, '2026-12-23 20:39:26'),
(173, 1, 'Nombre y teléfono', 'Necesito que me indiques tu número de teléfono y tu nombre.', 1, '2026-12-23 20:57:41'),
(174, 36, 'Formulario Llamaya', 'https://www.llamaya.com/docs_prod/llamaya-front/pdf/LLAMAYA_Formulario_cambiar_titular_10022025.pdf\r\n        \r\nTienes que descargarte este formulario, seguir las instrucciones adjuntando la documentación que se indica y enviarla por mail a cambiotitular@llamaya.com.\r\n        \r\nEl cambio se hará efectivo, una vez recibida correctamente la documentación necesaria, en unos 7 días hábiles. Te enviaremos un SMS para confirmarte que se ha tramitado. ', 1, '2026-12-23 21:13:26'),
(175, 36, 'Formulario Lebara', 'https://storage.googleapis.com/docs_prod/lebara-front/pdf/Formulario%20cambio%20titular_LEBARA_10.10.2024.pdf\r\n        \r\nTienes que descargarte este formulario, seguir las instrucciones adjuntando la documentación que se indica y enviarla por mail a cambiodetitular@lebaraspain.es.\r\n        \r\nEl cambio se hará efectivo, una vez recibida correctamente la documentación necesaria, en unos 7 días hábiles. Te enviaremos un SMS para confirmarte que se ha tramitado.', 1, '2026-12-23 21:14:42');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `usuario` varchar(60) NOT NULL,
  `correo` varchar(120) NOT NULL,
  `contrasena_hash` varchar(255) NOT NULL,
  `rol` enum('agente','admin') NOT NULL DEFAULT 'agente',
  `estado` enum('pendiente','aprobado','rechazado') NOT NULL DEFAULT 'pendiente',
  `token_sesion_activo` varchar(128) DEFAULT NULL,
  `ultima_actividad` datetime DEFAULT NULL,
  `creado_en` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`id`, `nombre`, `usuario`, `correo`, `contrasena_hash`, `rol`, `estado`, `token_sesion_activo`, `ultima_actividad`, `creado_en`) VALUES
(1, 'Djárdel MIicha', 'admin', 'admin@answers.local', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', 'aprobado', '3305401462828f21ef22dcd9619c04ad24131898badf0e386b72c93fdc56d0a6', '2026-12-23 21:43:34', '2026-12-08 06:54:17'),
(2, 'Prueba de Answers', 'Prueba', 'ajouteevaleur9@gmail.com', '$2y$12$.sIeZ3EsDWZbdLXowlTyX.L3JpXSX1vlRXrCDpXMMMRyQY9moItsK', 'agente', 'aprobado', '99814125c52e506e6d31a4bebcd328d366a3df0cd4304663164d59774ef975e7', '2026-12-23 21:40:45', '2026-12-15 13:40:56');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `columnas`
--
ALTER TABLE `columnas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_columnas_seccion` (`seccion_id`);

--
-- Indices de la tabla `grupos_subtitulo`
--
ALTER TABLE `grupos_subtitulo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_grupos_columna` (`columna_id`);

--
-- Indices de la tabla `herramientas`
--
ALTER TABLE `herramientas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `recuperacion_password`
--
ALTER TABLE `recuperacion_password`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`);

--
-- Indices de la tabla `secciones`
--
ALTER TABLE `secciones`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `textos_agente`
--
ALTER TABLE `textos_agente`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_usuario_texto` (`usuario_id`,`texto_base_id`),
  ADD KEY `fk_edicion_texto` (`texto_base_id`);

--
-- Indices de la tabla `textos_base`
--
ALTER TABLE `textos_base`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_textos_grupo` (`grupo_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuario` (`usuario`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `columnas`
--
ALTER TABLE `columnas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT de la tabla `grupos_subtitulo`
--
ALTER TABLE `grupos_subtitulo`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT de la tabla `herramientas`
--
ALTER TABLE `herramientas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `recuperacion_password`
--
ALTER TABLE `recuperacion_password`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `secciones`
--
ALTER TABLE `secciones`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `textos_agente`
--
ALTER TABLE `textos_agente`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `textos_base`
--
ALTER TABLE `textos_base`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=176;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `columnas`
--
ALTER TABLE `columnas`
  ADD CONSTRAINT `fk_columnas_seccion` FOREIGN KEY (`seccion_id`) REFERENCES `secciones` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `grupos_subtitulo`
--
ALTER TABLE `grupos_subtitulo`
  ADD CONSTRAINT `fk_grupos_columna` FOREIGN KEY (`columna_id`) REFERENCES `columnas` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `textos_agente`
--
ALTER TABLE `textos_agente`
  ADD CONSTRAINT `fk_edicion_texto` FOREIGN KEY (`texto_base_id`) REFERENCES `textos_base` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_edicion_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `textos_base`
--
ALTER TABLE `textos_base`
  ADD CONSTRAINT `fk_textos_grupo` FOREIGN KEY (`grupo_id`) REFERENCES `grupos_subtitulo` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
