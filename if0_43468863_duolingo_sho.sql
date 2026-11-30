-- phpMyAdmin SQL Dump
-- version 4.9.0.1
-- https://www.phpmyadmin.net/
--
-- Servidor: sql107.infinityfree.com
-- Tiempo de generación: 30-11-2026 a las 10:19:59
-- Versión del servidor: 11.4.14-MariaDB
-- Versión de PHP: 7.2.22

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `if0_43468863_duolingo_sho`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id` int(11) NOT NULL,
  `nombre` varchar(80) NOT NULL,
  `orden` int(11) NOT NULL,
  `titulo_ruta` varchar(80) DEFAULT NULL,
  `orden_ruta` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id`, `nombre`, `orden`, `titulo_ruta`, `orden_ruta`) VALUES
(1, 'Personas', 1, 'Familia', 3),
(2, 'Colores', 2, 'Colores básicos', 1),
(3, 'Días de la semana', 3, 'Días de la semana', 2),
(4, 'Meses', 4, 'Los meses', 9),
(5, 'Tiempo y estaciones', 5, 'Tiempo y estaciones', 10),
(6, 'Frutas', 6, 'Frutas', 4),
(7, 'Verduras', 7, 'Verduras', 5),
(11, 'Comida', 11, 'Comida', 6),
(16, 'Animales', 16, 'Animales', 7),
(19, 'La ropa', 19, 'Ropa', 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `juegos_stats`
--

CREATE TABLE `juegos_stats` (
  `id_usuario` int(11) NOT NULL,
  `memorama_ganados` int(11) NOT NULL DEFAULT 0,
  `sopa_ganadas` int(11) NOT NULL DEFAULT 0,
  `xp_juegos` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `juegos_stats`
--

INSERT INTO `juegos_stats` (`id_usuario`, `memorama_ganados`, `sopa_ganadas`, `xp_juegos`) VALUES
(2, 2, 0, 20),
(3, 1, 0, 20),
(4, 1, 0, 10),
(8, 1, 0, 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `letras`
--

CREATE TABLE `letras` (
  `id` int(11) NOT NULL,
  `tipo` enum('vocal','consonante') NOT NULL,
  `letra` varchar(10) NOT NULL,
  `orden` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `letras`
--

INSERT INTO `letras` (`id`, `tipo`, `letra`, `orden`) VALUES
(1, 'vocal', 'A a', 1),
(2, 'vocal', 'Ä ä', 2),
(3, 'vocal', 'E e', 3),
(4, 'vocal', 'Ë ë', 4),
(5, 'vocal', 'I i', 5),
(6, 'vocal', 'Ï ï', 6),
(7, 'vocal', 'O o', 7),
(8, 'vocal', 'Ö ö', 8),
(9, 'vocal', 'U u', 9),
(10, 'vocal', 'Ü ü', 10),
(11, 'consonante', 'B b', 11),
(12, 'consonante', 'CH ch', 12),
(13, 'consonante', 'D d', 13),
(14, 'consonante', 'F f', 14),
(15, 'consonante', 'G g', 15),
(16, 'consonante', 'H h', 16),
(17, 'consonante', 'J j', 17),
(18, 'consonante', 'K k', 18),
(19, 'consonante', 'KJ kj', 19),
(20, 'consonante', 'L l', 20),
(21, 'consonante', 'M m', 21),
(22, 'consonante', 'N n', 22),
(23, 'consonante', 'Ñ ñ', 23),
(24, 'consonante', 'P p', 24),
(25, 'consonante', 'R r', 25),
(26, 'consonante', 'S s', 26),
(27, 'consonante', 'T t', 27),
(28, 'consonante', 'TH th', 28),
(29, 'consonante', 'TS ts', 29),
(30, 'consonante', 'X x', 30),
(31, 'consonante', 'Y y', 31),
(32, 'consonante', 'W w', 32),
(33, 'consonante', 'Z z', 33);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `niveles_completados`
--

CREATE TABLE `niveles_completados` (
  `id_usuario` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `nivel` tinyint(4) NOT NULL,
  `mejor_errores` tinyint(4) NOT NULL DEFAULT 0,
  `veces` int(11) NOT NULL DEFAULT 1,
  `fecha` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `niveles_completados`
--

INSERT INTO `niveles_completados` (`id_usuario`, `categoria_id`, `nivel`, `mejor_errores`, `veces`, `fecha`) VALUES
(2, 2, 1, 3, 1, '2026-11-18'),
(3, 2, 1, 0, 2, '2026-11-18'),
(3, 2, 2, 2, 4, '2026-11-25'),
(3, 2, 3, 2, 1, '2026-11-25'),
(4, 2, 1, 0, 2, '2026-11-28'),
(4, 2, 2, 4, 1, '2026-11-28'),
(5, 2, 1, 1, 1, '2026-11-18'),
(7, 2, 1, 1, 1, '2026-11-25'),
(7, 2, 2, 4, 1, '2026-11-25'),
(8, 2, 1, 0, 2, '2026-11-23'),
(8, 2, 2, 4, 1, '2026-11-23'),
(9, 2, 1, 2, 1, '2026-11-25'),
(10, 2, 1, 1, 1, '2026-11-30');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `palabras`
--

CREATE TABLE `palabras` (
  `id` int(11) NOT NULL,
  `categoria_id` int(11) NOT NULL,
  `espanol` varchar(120) NOT NULL,
  `otomi` varchar(120) NOT NULL,
  `variante` varchar(120) DEFAULT NULL,
  `verificada` tinyint(1) NOT NULL DEFAULT 1,
  `audio` varchar(150) DEFAULT NULL,
  `imagen` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `palabras`
--

INSERT INTO `palabras` (`id`, `categoria_id`, `espanol`, `otomi`, `variante`, `verificada`, `audio`, `imagen`) VALUES
(1, 1, 'yo', 'Nugö', NULL, 1, NULL, NULL),
(2, 1, 'mujer', 'Bejñä', NULL, 1, NULL, NULL),
(3, 1, 'muchacha', 'Xut\'si', NULL, 1, NULL, NULL),
(4, 1, 'abuelita', 'M\'engande', NULL, 1, NULL, NULL),
(5, 1, 'mujer, señora, esposa', 'Nänä', NULL, 1, NULL, NULL),
(6, 1, 'hija', 'Tixú', NULL, 1, NULL, NULL),
(7, 1, 'vecino', 'Mingu', NULL, 1, NULL, NULL),
(8, 1, 'patrón', 'Lamu', NULL, 1, NULL, NULL),
(9, 1, 'señor', 'ñëjë', NULL, 1, NULL, NULL),
(10, 1, 'maestro', 'Xompite', NULL, 1, NULL, NULL),
(11, 1, 'familia', 'miní', NULL, 1, NULL, NULL),
(12, 1, 'hermano de mujer a hombre', 'idä', NULL, 1, NULL, NULL),
(13, 1, 'hermano de hombre a hombre', 'kjuädä', NULL, 1, NULL, NULL),
(14, 1, 'papá', 'T\'a', NULL, 1, NULL, NULL),
(15, 1, 'mamá', 'M\'e', NULL, 1, NULL, NULL),
(16, 1, 'abuelo', 't\'angande', NULL, 1, NULL, NULL),
(17, 1, 'hijo', 't\'u', NULL, 1, NULL, NULL),
(18, 1, 'muchacho', 'met\'si', NULL, 1, NULL, NULL),
(19, 1, 'tía', 'm\'etho', 'dengu me', 1, NULL, NULL),
(20, 1, 'tío', 't\'atho', 'dengu t\'a', 1, NULL, NULL),
(21, 1, 'suegra', 'too', NULL, 1, NULL, NULL),
(22, 1, 'hermana de mujer a mujer', 'kjue', NULL, 1, NULL, NULL),
(23, 1, 'señor que limpia caños', 'Xanthe', NULL, 1, NULL, NULL),
(24, 1, 'esposo, señor, hombre', 'n\'zöya', NULL, 0, NULL, NULL),
(25, 1, 'padrino', 't\'akjä', NULL, 0, NULL, NULL),
(26, 1, 'madrina', 'm\'ekjä', NULL, 0, NULL, NULL),
(27, 1, 'sobrino/a', 'bedit\'si', NULL, 0, NULL, NULL),
(28, 1, 'nieto', 'beto', NULL, 0, NULL, NULL),
(29, 1, 'compadre', 'mbare', NULL, 0, NULL, NULL),
(30, 1, 'comadre', 'mare', NULL, 0, NULL, NULL),
(31, 1, 'suegro (hombre a hombre)', 'jñä', NULL, 0, NULL, NULL),
(32, 1, 'cuñado (hombre a hombre)', 'mä koo', NULL, 0, NULL, NULL),
(33, 1, 'yerno', 'm\'ejä', NULL, 0, NULL, NULL),
(34, 1, 'nuera', 't\'sijue', NULL, 0, NULL, NULL),
(35, 1, 'cuñada (mujer a mujer)', 'minkjö', NULL, 0, NULL, NULL),
(36, 1, 'bisabuelo/a', 'b\'ongande', NULL, 0, NULL, NULL),
(37, 1, 'bisnieto/a', 'b\'ob\'eto', NULL, 0, NULL, NULL),
(38, 1, 'cuñada (hombre a mujer)', 'm\'ikí', NULL, 0, NULL, NULL),
(39, 1, 'suegro (mujer a hombre)', 'mözt\'za', NULL, 0, NULL, NULL),
(40, 1, 'novia/novio', 'mä tsi mui', NULL, 0, NULL, NULL),
(41, 2, 'morado', 'kjuföi', NULL, 1, NULL, NULL),
(42, 2, 'verde', 'k\'apaxi', 'Paxi', 1, NULL, NULL),
(43, 2, 'café', 'boxo', NULL, 1, NULL, NULL),
(44, 2, 'blanco', 't\'axi', NULL, 1, NULL, NULL),
(45, 2, 'gris', 'Gospi', 'mospi', 1, NULL, NULL),
(46, 2, 'pinto', 'bindo', NULL, 1, NULL, NULL),
(47, 2, 'amarillo', 'k\'axti', NULL, 1, NULL, NULL),
(48, 2, 'azul', 'k\'angi', NULL, 1, NULL, NULL),
(49, 2, 'rosa', 'roxa', NULL, 1, NULL, NULL),
(50, 2, 'naranja', 'naranxa', NULL, 1, NULL, NULL),
(51, 2, 'negro', 'bot\'i', NULL, 1, NULL, NULL),
(52, 2, 'rojo', 'Theni', 'thengi', 1, NULL, NULL),
(53, 3, 'lunes', 'Nonxi', NULL, 1, NULL, NULL),
(54, 3, 'martes', 'Martixi', NULL, 1, NULL, NULL),
(55, 3, 'miércoles', 'Mirkuxi', NULL, 1, NULL, NULL),
(56, 3, 'jueves', 'Nxobixi', NULL, 1, NULL, NULL),
(57, 3, 'viernes', 'Mbenxi', NULL, 1, NULL, NULL),
(58, 3, 'sábado', 'Sabadu', NULL, 1, NULL, NULL),
(59, 3, 'domingo', 'Domogo', 'ndongo', 1, NULL, NULL),
(60, 4, 'enero', 'Näzna', 'n\'a zänä', 1, NULL, NULL),
(61, 4, 'febrero', 'Yozna', 'yojo zänä', 1, NULL, NULL),
(62, 4, 'marzo', 'Ñuzna', 'ñu zänä', 1, NULL, NULL),
(63, 4, 'abril', 'Goznä', 'gojo zänä', 1, NULL, NULL),
(64, 4, 'mayo', 'kuta zänä', NULL, 1, NULL, NULL),
(65, 4, 'junio', 'rato zänä', NULL, 1, NULL, NULL),
(66, 4, 'julio', 'Yoto zänä', NULL, 1, NULL, NULL),
(67, 4, 'agosto', 'ñäto zänä', NULL, 1, NULL, NULL),
(68, 4, 'septiembre', 'Guto zänä', NULL, 1, NULL, NULL),
(69, 4, 'octubre', 'Ret\'a zänä', NULL, 1, NULL, NULL),
(70, 4, 'noviembre', 'Ret\'a mä n\'a zänä', NULL, 1, NULL, NULL),
(71, 4, 'diciembre', 'Ret\'a mä yojo zänä', NULL, 1, NULL, NULL),
(72, 5, 'verano', 'Nespi', NULL, 1, NULL, NULL),
(73, 5, 'primavera', 'Jiethe', NULL, 1, NULL, NULL),
(74, 5, 'una semana', 'N\'ani geoo', NULL, 1, NULL, NULL),
(75, 5, 'Viernes Santo', 'Mbenxi mbiji', NULL, 1, NULL, NULL),
(76, 5, 'tarde', 'ndee', NULL, 1, NULL, NULL),
(77, 5, 'noche', 'nxoi', NULL, 1, NULL, NULL),
(78, 5, 'mañana (horario)', 'xudi', NULL, 1, NULL, NULL),
(79, 6, 'zapote', 'muzä', NULL, 1, NULL, NULL),
(80, 6, 'tuna', 'käjä', NULL, 1, NULL, NULL),
(81, 6, 'plátano', 'Z\'anxi', NULL, 1, NULL, NULL),
(82, 6, 'tejocote', 'peni', NULL, 1, NULL, NULL),
(83, 6, 'limón', 'limu', NULL, 1, NULL, NULL),
(84, 6, 'fruta', 'ixi', NULL, 1, NULL, NULL),
(85, 6, 'pera', 'bera', NULL, 1, NULL, NULL),
(86, 6, 'naranja', 'näranxa', NULL, 1, NULL, NULL),
(87, 6, 'aguacate', 'T\'söni', NULL, 1, NULL, NULL),
(88, 6, 'melón', 'Meló', NULL, 1, NULL, NULL),
(89, 7, 'jitomate', 'thengi demoxi', NULL, 1, NULL, NULL),
(90, 7, 'tomate', 't\'axi demoxi', NULL, 1, NULL, NULL),
(91, 7, 'chilacayote', 'm\'u', NULL, 1, NULL, NULL),
(92, 7, 'nopal', 'xätä', NULL, 1, NULL, NULL),
(93, 7, 'jaltomate', 'oxku', NULL, 1, NULL, NULL),
(94, 7, 'chícharo', 'Dorga', NULL, 1, NULL, NULL),
(95, 7, 'camote', 'Xanangota', NULL, 1, NULL, NULL),
(96, 7, 'chile', 'xęjmi', NULL, 1, NULL, NULL),
(97, 7, 'cebolla', 'denxi', NULL, 1, NULL, NULL),
(98, 7, 'flor de calabaza', 'nduxmö', NULL, 1, NULL, NULL),
(99, 7, 'calabaza', 'm\'u', NULL, 1, NULL, NULL),
(100, 7, 'hierba buena', 'Aiku', NULL, 1, NULL, NULL),
(101, 7, 'papa', 'Roka', NULL, 1, NULL, NULL),
(130, 11, 'atole', 't\'i', NULL, 1, NULL, NULL),
(131, 11, 'tortilla', 'jm\'i', 'jm\'e', 1, NULL, NULL),
(132, 11, 'tlaxcal', 'jm\'emixa', NULL, 1, NULL, NULL),
(133, 11, 'pan', 'thujm\'e', 'thujm\'i / zemda / mzenda', 1, NULL, NULL),
(134, 11, 'tamal', 'thidi', NULL, 1, NULL, NULL),
(135, 11, 'pinole, maíz molido', 'böthe', NULL, 1, NULL, NULL),
(136, 11, 'salsa de haba', 'í Kju', NULL, 1, NULL, NULL),
(137, 11, 'salsa de charal', 'í charale', NULL, 1, NULL, NULL),
(138, 11, 'tamal de dulce', 'thidi ga t\'afi', NULL, 1, NULL, NULL),
(139, 11, 'tamal de sal', 'thidi ga u', NULL, 1, NULL, NULL),
(140, 11, 'cazuela', 'gazo', NULL, 1, NULL, NULL),
(141, 11, 'frijol guisado', 't\'sunju', NULL, 1, NULL, NULL),
(142, 11, 'guisado', 'T\'ot\'ipocha', NULL, 1, NULL, NULL),
(143, 11, 'salsa', 'Zanti í', 'í', 1, NULL, NULL),
(144, 11, 'tostada', 'chuxti', NULL, 1, NULL, NULL),
(145, 11, 'guisado con caldo', 'T\'oti', NULL, 1, NULL, NULL),
(146, 11, 'acocil', 'Nyanga möi', NULL, 1, NULL, NULL),
(216, 16, 'paloma', 'bamäxi', NULL, 1, NULL, NULL),
(217, 16, 'tlacuache', 'n\'däze', NULL, 1, NULL, NULL),
(218, 16, 'águila', 'n\'xuru', NULL, 1, NULL, NULL),
(219, 16, 'mosca', 'gim\'i', NULL, 1, NULL, NULL),
(220, 16, 'insecto', 'zum\'i', NULL, 1, NULL, NULL),
(221, 16, 'liendre', 'bē\'t\'o', NULL, 1, NULL, NULL),
(222, 16, 'piojo', 't\'ōnio', NULL, 1, NULL, NULL),
(223, 16, 'venado', 'nfanthë', NULL, 1, NULL, NULL),
(224, 16, 'rana', 'we', NULL, 1, NULL, NULL),
(225, 16, 'araña', 'mexe', NULL, 1, NULL, NULL),
(226, 16, 'ajolote', 'ntzu kjua', NULL, 1, NULL, NULL),
(227, 16, 'abeja', 'gēne', 'gane', 1, NULL, NULL),
(228, 16, 'lombriz', 'matse', NULL, 1, NULL, NULL),
(229, 16, 'camaleón', 'mojuaji', NULL, 1, NULL, NULL),
(230, 16, 'calandria', 'bindo', NULL, 1, NULL, NULL),
(231, 16, 'cuervo', 'Nka', NULL, 1, NULL, NULL),
(232, 16, 'lagartija', 'zanga', NULL, 1, NULL, NULL),
(233, 16, 'pipiol', 'jongu', NULL, 1, NULL, NULL),
(234, 16, 'gorrión', 'Nkaxt re', NULL, 1, NULL, NULL),
(235, 16, 'pájaro', 'T\'sunt\'su', NULL, 1, NULL, NULL),
(236, 16, 'palomilla', 'nzospi', NULL, 1, NULL, NULL),
(237, 16, 'armadillo', 'nkinjua', NULL, 1, NULL, NULL),
(238, 16, 'acocil', 'yanganga', NULL, 1, NULL, NULL),
(239, 16, 'perro', 'Foy\'o', NULL, 1, NULL, NULL),
(240, 16, 'gato', 'Mixtu', NULL, 1, NULL, NULL),
(241, 16, 'borrego', 'deti', NULL, 1, NULL, NULL),
(242, 16, 'vaca', 'baga', NULL, 1, NULL, NULL),
(243, 16, 'pato', 'Badu', NULL, 1, NULL, NULL),
(244, 16, 'caballo', 'Fani', NULL, 1, NULL, NULL),
(245, 16, 'puerco', 'Zakjua', NULL, 1, NULL, NULL),
(246, 16, 'burro', 'juiji', NULL, 1, NULL, NULL),
(247, 16, 'gallina', 'guade', NULL, 1, NULL, NULL),
(248, 16, 'gallo', 'Mingua', NULL, 1, NULL, NULL),
(249, 16, 'toro', 'doro', NULL, 1, NULL, NULL),
(339, 19, 'camisa', 'pajni', NULL, 1, NULL, NULL),
(340, 19, 'cobija o sarape', 'thoxo', NULL, 1, NULL, NULL),
(341, 19, 'chamarra', 'piki pajni', NULL, 1, NULL, NULL),
(342, 19, 'zapato', 'Y\'exthi', NULL, 1, NULL, NULL),
(343, 19, 'sombrero', 'fui', NULL, 1, NULL, NULL),
(344, 19, 'gorra', 'nkjötin\'a', NULL, 1, NULL, NULL),
(345, 19, 'lana', 'xi y\'o', NULL, 1, NULL, NULL),
(346, 19, 'chincuete', 'nkjëde', NULL, 1, NULL, NULL),
(347, 19, 'quexquémetl', 'juixo', NULL, 1, NULL, NULL),
(348, 19, 'huarache', 'yexthi', NULL, 1, NULL, NULL),
(349, 19, 'faja', 'böt\'i', NULL, 1, NULL, NULL),
(350, 19, 'calzón de manta', 'Joita', 'juitua', 1, NULL, NULL),
(351, 19, 'ayate', 'xin kjua', NULL, 1, NULL, NULL),
(352, 19, 'sábana', 't\'axo', 'sabana', 1, NULL, NULL),
(353, 19, 'chal o rebozo', 'bäyu', NULL, 1, NULL, NULL),
(354, 19, 'collar', 'thebé', NULL, 1, NULL, NULL),
(355, 19, 'aretes', 'tzykjä', NULL, 1, NULL, NULL),
(356, 19, 'servilleta', 'moxuni', NULL, 1, NULL, NULL),
(357, 19, 'pantalón de manta', 'Juitua', NULL, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `progreso`
--

CREATE TABLE `progreso` (
  `id_progreso` int(11) NOT NULL,
  `id_usuario` int(11) NOT NULL,
  `experiencia` int(11) NOT NULL DEFAULT 0,
  `racha` int(11) NOT NULL DEFAULT 0,
  `porcentaje` int(11) NOT NULL DEFAULT 0,
  `ultima_actividad` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `progreso`
--

INSERT INTO `progreso` (`id_progreso`, `id_usuario`, `experiencia`, `racha`, `porcentaje`, `ultima_actividad`) VALUES
(1, 1, 0, 0, 0, NULL),
(2, 2, 30, 1, 3, '2026-11-18'),
(6, 3, 120, 1, 10, '2026-11-25'),
(12, 4, 50, 1, 7, '2026-11-28'),
(18, 5, 10, 1, 3, '2026-11-18'),
(21, 6, 0, 0, 0, NULL),
(22, 7, 30, 1, 7, '2026-11-25'),
(23, 8, 50, 1, 7, '2026-11-23'),
(34, 9, 10, 1, 3, '2026-11-25'),
(38, 10, 10, 1, 3, '2026-11-30');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `Id_usuario` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `Fecha_registro` date NOT NULL,
  `fecha_nac` date NOT NULL,
  `pais` varchar(80) NOT NULL,
  `nivel` varchar(50) NOT NULL DEFAULT 'basico',
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`Id_usuario`, `nombre`, `email`, `contrasena`, `Fecha_registro`, `fecha_nac`, `pais`, `nivel`, `foto`) VALUES
(1, 'Santiago', 'natacanojko@gmail.com', '$2y$12$o4je82TJhSYXOR0fCZ2wj.p0RRo0.fzYHBnGgXuMY9vDACimvjdw6', '2026-11-17', '2009-12-11', 'México', 'avanzado', 'el_Pensadero/perfiles/u1_c745ac0cbb33c5f6.jpg'),
(2, 'Santiago Reyes', 'santinire.1116@gmail.com', '$2y$12$wZmcbTEODLIURcsybglNCuB8PEnNqAJBsJhExbbm0jqLJbU1Ifv2K', '2026-11-18', '2009-12-18', 'México', 'avanzado', 'el_Pensadero/perfiles/u2_49ca74864125432c.jpg'),
(3, 'SANTIAGO NIEVES REYES', 'nirs091211hmcvyna6@soycecytem.mx', '$2y$12$hnCFswg9pI8U65XQe4GiLukZk/ZbFDkII2UnpxkK5V9U0JjVDM6aW', '2026-11-18', '2009-12-11', 'México', 'avanzado', NULL),
(4, 'Izaoly', 'izaoly@gmail.com', '$2y$12$9CJTgkgocwc/rbjOsCZhP.VoBsnr93CvRLiyxT57UF92X0GoW8Rtm', '2026-11-18', '1970-11-26', 'México', 'basico', 'el_Pensadero/perfiles/u4_6ec47153d739deea.jpg'),
(5, 'Vicky', 'natacanojkhyho@gmail.com', '$2y$12$n0ri7OnwFLvan8JzxxSd9.XJTliVo02v8coCCU4/ZgQz1hbY1gwHu', '2026-11-18', '2026-09-16', 'Cuba', 'basico', 'el_Pensadero/perfiles/u5_62cfc2d07aa58248.jpg'),
(6, 'SANTIAGO NIEVES REYES', 'nirs091211hmcvyn12a6@soycecytem.mx', '$2y$12$4cA7WlESop6IBc8eW4.Inuw5bnuLkG7nKMZBMRfmBEgKFf4BfJYe2', '2026-11-20', '2026-11-20', 'México', 'intermedio', NULL),
(7, 'Santiago Nieves Reyes', 'santinire.777@gmail.com', '$2y$12$7Sh8BaV6QwlH/yedG1gfo.NmB/QkupjIQ0RgVckt7UHCSQa7txY8G', '2026-11-23', '2026-11-23', 'México', 'intermedio', NULL),
(8, 'Zoe Natasha Galindo Trejo', 'zoenatgt17@gmail.com', '$2y$12$l8.xCYa3meZpf4UcFha81O.yssSvJqi48g7hijvX9LNmcuXrif7SW', '2026-11-23', '2009-01-12', 'México', 'basico', NULL),
(9, 'mar', 'mar2009mm@email.com', '$2y$12$Hvi6tItPmtU5kwjBEk7BA.tCudYDdhNUVbf8C2huL72pCPd0Nnvf2', '2026-11-25', '2026-11-25', 'Estados Unidos', 'basico', NULL),
(10, 'SANTIAGO NIEVES REYES', 'nirs091211hmcvyna6@soycecytem.m', '$2y$12$9SQgJIhwpije0fp2fVZ/HOXgoC1lEHAa0L1sN1D9YhusU1DY1uYey', '2026-11-30', '2026-11-30', 'Perú', 'avanzado', NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `juegos_stats`
--
ALTER TABLE `juegos_stats`
  ADD PRIMARY KEY (`id_usuario`);

--
-- Indices de la tabla `letras`
--
ALTER TABLE `letras`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `niveles_completados`
--
ALTER TABLE `niveles_completados`
  ADD PRIMARY KEY (`id_usuario`,`categoria_id`,`nivel`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- Indices de la tabla `palabras`
--
ALTER TABLE `palabras`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categoria_id` (`categoria_id`);

--
-- Indices de la tabla `progreso`
--
ALTER TABLE `progreso`
  ADD PRIMARY KEY (`id_progreso`),
  ADD UNIQUE KEY `id_usuario` (`id_usuario`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`Id_usuario`),
  ADD UNIQUE KEY `uq_email` (`email`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT de la tabla `letras`
--
ALTER TABLE `letras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT de la tabla `palabras`
--
ALTER TABLE `palabras`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=449;

--
-- AUTO_INCREMENT de la tabla `progreso`
--
ALTER TABLE `progreso`
  MODIFY `id_progreso` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `Id_usuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `juegos_stats`
--
ALTER TABLE `juegos_stats`
  ADD CONSTRAINT `juegos_stats_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`Id_usuario`) ON DELETE CASCADE;

--
-- Filtros para la tabla `niveles_completados`
--
ALTER TABLE `niveles_completados`
  ADD CONSTRAINT `niveles_completados_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`Id_usuario`) ON DELETE CASCADE,
  ADD CONSTRAINT `niveles_completados_ibfk_2` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `palabras`
--
ALTER TABLE `palabras`
  ADD CONSTRAINT `palabras_ibfk_1` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `progreso`
--
ALTER TABLE `progreso`
  ADD CONSTRAINT `progreso_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`Id_usuario`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
