-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3307
-- Tiempo de generación: 30-03-2026 a las 03:29:50
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `mini_erp`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleado`
--

CREATE TABLE `empleado` (
  `CODIGO` char(15) NOT NULL,
  `IDPROVINCIAEMPLEADO` int(11) NOT NULL,
  `CEDULA` varchar(15) NOT NULL,
  `FECHA_INGRESO` date NOT NULL,
  `CARGO` varchar(50) NOT NULL,
  `DEPARTAMENTO` varchar(50) NOT NULL,
  `SUELDO` decimal(8,0) NOT NULL,
  `JORNADA` varchar(50) NOT NULL,
  `OBSERVACIONES` varchar(200) DEFAULT NULL,
  `ESTADO` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleado`
--

INSERT INTO `empleado` (`CODIGO`, `IDPROVINCIAEMPLEADO`, `CEDULA`, `FECHA_INGRESO`, `CARGO`, `DEPARTAMENTO`, `SUELDO`, `JORNADA`, `OBSERVACIONES`, `ESTADO`) VALUES
('001', 20, '1723456789', '2024-02-10', 'Desarrollador Frontend Señior', 'Desarrollo', 1200, 'Tiempo Completo', NULL, 'RETIRADO'),
('002', 1, '1723098725', '2024-02-25', 'Contador General', 'Contabilidad', 800, 'Tiempo Parcial', '', 'Vigente'),
('003', 2, '1700876219', '2027-03-20', 'Jefe de Selección', 'RRHH', 800, 'Tiempo Completo', '', 'Vigente'),
('004', 1, '1701658748', '2024-03-30', 'Personal de Selección', 'RRHH', 600, 'Tiempo Completo', '', 'Vigente'),
('005', 1, '1798751235', '2024-04-20', 'Personal de Venta', 'Ventas', 482, 'Tiempo Completo', '', 'Vigente'),
('006', 4, '1745751235', '2024-05-30', 'Desarrollador Backend', 'Desarrollo', 600, 'Tiempo Completo', '', 'Vigente'),
('007', 3, '1745751842', '2024-06-15', 'Desarrollador Frontend', 'Desarrollo', 700, 'Tiempo Completo', '', 'Vigente'),
('008', 5, '1745751824', '2025-02-28', 'Desarrollador Backend Semi-Senior', 'Desarrollo', 800, 'Tiempo Completo', NULL, 'Vigente'),
('009', 4, '1740951654', '2025-06-30', 'Vendedor empresarial', 'B2B', 800, 'Tiempo Completo', NULL, 'Vigente'),
('010', 4, '1740951824', '2025-05-30', 'Desarrollo de Soluciones Tecnologícas', 'Investigación, desarrollo e innovación', 800, 'Tiempo Parcial', NULL, 'Vigente'),
('011', 6, '1706019549', '2025-08-15', 'Vendedor de Campo', 'Ventas', 482, 'Tiempo Parcial', NULL, 'Vigente'),
('012', 8, '1006019549', '2025-08-15', 'Vendedor telefónico', 'Ventas', 482, 'Tiempo Parcial', NULL, 'Vigente'),
('013', 8, '0907019549', '2025-09-30', 'Vendedor telefónico', 'Ventas', 482, 'Tiempo Parcial', NULL, 'Vigente'),
('014', 8, '0507019549', '2025-10-30', 'Vendedor telefónico', 'Ventas', 482, 'Tiempo Parcial', NULL, 'Vigente'),
('015', 8, '2507019549', '2025-11-10', 'Vendedor telefónico', 'Ventas', 482, 'Tiempo Parcial', NULL, 'Vigente'),
('016', 14, '0207019549', '2025-11-20', 'Desarrollador Backend Junior', 'Desarrollo', 482, 'Tiempo Parcial', NULL, 'Vigente'),
('017', 14, '0284219549', '0000-00-00', 'Desarrollador Backend Señior', 'Desarrollo', 1000, 'Tiempo Parcial', NULL, 'Vigente'),
('018', 18, '0200219549', '0000-00-00', 'Desarrollador Frontend Señior', 'Desarrollo', 1000, 'Tiempo Parcial', NULL, 'Vigente'),
('019', 19, '0300219549', '2025-12-01', 'Desarrollador Backend Semi-Señior', 'Desarrollo', 850, 'Tiempo Completo', NULL, 'Vigente'),
('020', 15, '0400219549', '2025-12-12', 'Desarrollador Frontend Semi-Señior', 'Desarrollo', 850, 'Tiempo Completo', NULL, 'Vigente'),
('021', 17, '1200219549', '2025-12-20', 'Desarrollador Frontend Señior', 'Desarrollo', 1200, 'Tiempo Completo', NULL, 'Vigente'),
('022', 20, '1400219549', '2026-02-20', 'Desarrollador Frontend Señior', 'Desarrollo', 1200, 'Tiempo Completo', NULL, 'Vigente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `persona`
--

CREATE TABLE `persona` (
  `CEDULA` varchar(15) NOT NULL,
  `IDPROVINCIA` int(11) NOT NULL,
  `NOMBRE` varchar(50) NOT NULL,
  `APELLIDO` varchar(50) NOT NULL,
  `EMAIL` varchar(50) NOT NULL,
  `OBSERVACIONES` varchar(200) DEFAULT NULL,
  `IMAGEN` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `persona`
--

INSERT INTO `persona` (`CEDULA`, `IDPROVINCIA`, `NOMBRE`, `APELLIDO`, `EMAIL`, `OBSERVACIONES`, `IMAGEN`) VALUES
('0200219549', 18, 'Chris', 'Griffin', 'chris@test.com', NULL, NULL),
('0207019549', 16, 'Jaime', 'Roldos', 'jaime@test.com', NULL, NULL),
('0284219549', 18, 'Peter', 'Griffin', 'peter@test.com', NULL, NULL),
('0300219549', 18, 'Mordecay', 'Mendez', 'mordecay@test.com', NULL, NULL),
('0400219549', 18, 'Platon', 'Sunderland', 'platon@test.com', NULL, NULL),
('0507019549', 14, 'Nicolas', 'Tesla', 'nicolas@test.com', NULL, NULL),
('0907019549', 13, 'Peter', 'Parker', 'peter@test.com', NULL, NULL),
('1006019549', 12, 'Mario', 'Stap', 'mario@test.com', NULL, NULL),
('1200219549', 19, 'Lux', 'Parker', 'lux@test.com', NULL, NULL),
('1400219549', 22, 'Cheng', 'Wang', 'cheng@test.com', NULL, NULL),
('1700876219', 3, 'Alguer', 'Arnes', 'alguer@test.com', '', NULL),
('1701658748', 4, 'Jaimito', 'Aguire', 'jaimito@test.com', '', NULL),
('1706019549', 11, 'Stan', 'Ballen', 'stan@test.com', NULL, NULL),
('1723098725', 2, 'Luis', 'Meza', 'luis@test.com', '', NULL),
('1723456789', 22, 'Juan', 'Perez', 'juan@test.com', NULL, NULL),
('1740951654', 9, 'Barry', 'Alen', 'barry@test.com', NULL, NULL),
('1740951824', 9, 'Cain', 'Loton', 'Cain@test.com', NULL, NULL),
('1745751235', 6, 'Telmon', 'Jaico', 'Telmon@test.com', '', NULL),
('1745751824', 8, 'Jojo', 'Miyamoto', 'Jojo@test.com', NULL, NULL),
('1745751842', 7, 'Musashi', 'Herman', 'Musashi@test.com', '', NULL),
('1798751235', 5, 'Simon', 'Camus', 'Simon@test.com', '', NULL),
('2507019549', 15, 'Lucas', 'Sheldon', 'lucas@test.com', NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `provincia`
--

CREATE TABLE `provincia` (
  `IDPROVINCIA` int(11) NOT NULL,
  `NOMBRE_PROVINCIA` varchar(50) NOT NULL,
  `CAPITAL_PROVINCIA` varchar(50) NOT NULL,
  `DESCRIPCION_PROVINCIA` varchar(900) NOT NULL,
  `POBLACION_PROVINCIA` varchar(50) NOT NULL,
  `SUPERFICIE_PROVINCIA` varchar(50) NOT NULL,
  `LATITUD_PROVINCIA` varchar(50) NOT NULL,
  `LONGITUD_PROVINCIA` varchar(50) NOT NULL,
  `ID_REGION` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `provincia`
--

INSERT INTO `provincia` (`IDPROVINCIA`, `NOMBRE_PROVINCIA`, `CAPITAL_PROVINCIA`, `DESCRIPCION_PROVINCIA`, `POBLACION_PROVINCIA`, `SUPERFICIE_PROVINCIA`, `LATITUD_PROVINCIA`, `LONGITUD_PROVINCIA`, `ID_REGION`) VALUES
(1, 'Azuay', 'Cuenca', 'Es llamada la atenas del Ecuador por su arquitectura, su diversidad cultural, su aporte a las artes, ciencias y letras ecuatorianas y por ser el lugar de nacimiento de muchos personajes ilustres de la sociedad ecuatoriana.', '569.42', '122.00', '-2.902222', '79.005261', '1'),
(2, 'Bolivar', 'Guaranda', 'Bolívar es una provincia del centro de Ecuador, en la cordillera occidental de los Andes. Su capital es la ciudad de Guaranda. La Provincia de Bolívar se llama así en honor al Libertador Simón Bolívar.', '183 641', '3254.00', '-1.6', '79', '1'),
(3, 'Cañar', 'Azoguez', 'La provincia destaca como uno de los sitios turísticos más importantes del país, destacándose entre otros la Fortaleza de Ingapirca, la Laguna de Culebrillas y la ciudad de Azogues.', '33848.00', '3908.00', '-2.733333', '-78.833333', '1'),
(4, 'Carchi', 'Tulcán', 'Carchi es una provincia ecuatoriana situada al norte del Ecuador en la frontera con Colombia. Su capital es la ciudad de Tulcán. Forma parte de la región 1', '82734.00', '3783.00', '0.811667', ' -77.718611', '1'),
(5, 'Chimborazo', 'Riobamba', 'En esta provincia se encuentran varias de las cumbres más elevadas del país, como el Carihuairazo, el Altar, Igualata, Sangay, entre otros, que en algunos casos comparte con otras provincias.', '223586.00', '6487.00', '-1.666667', '78.65', '1'),
(6, 'Cotopaxi', 'Latacunga', 'La provincia toma el nombre del volcán más grande e importante de su territorio, el volcán Cotopaxi. Cotopaxi se encuentra dividida políticamente en 7 cantones. Según el último ordenamiento territorial, la provincia de Cotopaxi pertenece a la región centro 3.', '409 205', '6569.00', '-0.933333', ' -78.616667', '1'),
(7, 'El Oro', 'Machala', 'La capital de la provincia de El Oro es la ciudad de Machala, quinta ciudad del país, considerada como la  cápital bananera del mundo.', '260528.00', '6188.00', '-3.266669', ' -79.9667', '2'),
(8, 'Esmeraldas', 'Esmeraldas', 'Provincia del Ecuador situada en su costa noroccidental, conocida popularmente como la provincia verde. Sucapital homónima es uno de los puertos principales del Ecuador y terminal del oleoducto transandino. Posee un aeropuerto para vuelos nacionales e internacionales.', '189504.00', '15 954', '-0.966667', '-79.65', '2'),
(9, 'Galápagos', 'P. Baquerizo Moreno', 'Es el mayor centro turístico del Ecuador, así como también una de las reservas ecológicas más grandes e importantes del planeta. Con sus 26.640 habitantes, Galápagos es la provincia menos poblada del país, debido principalmente al afán de conservar al máximo la flora y fauna de la región.', '5600.00', '8010.00', '-0.666667', ' 90.55', '3'),
(10, 'Guayas', 'Guayaquil', 'Es el mayor centro comercial e industrial del Ecuador. Con sus 3,8 millones de habitantes, Guayas es la provincia más poblada del país, constituyéndose con el 24,5% de la población de la República.', '2526927.00', '17139.00', '-2.2', ' 79.9667', '2'),
(11, 'Imbabura', 'Ibarra', 'La provincia también es conocida por sus contrastes poblacionales es así que la población está marcada por diferentes factores demográficos, además desde siempre ha sido núcleo de artesanías y cultura.', '181722.00', '4599.00', '0.35', '78.133333', '1'),
(12, 'Loja', 'Loja', 'Loja es una ciudad del Ecuador, capital de la provincia y cantón Loja, tiene una rica tradición en las artes, y por esta razón es conocida como la capital musical y cultural del Ecuador.', '206.83', '57.00', '-3.833', '-80.067', '1'),
(13, 'Los Rios', 'Babahoyo', 'Los Ríos, oficialmente Provincia de Los Ríos, es una de las 24 provincias de la República del Ecuador, localizada en la Región Costa del país. Su capital es la ciudad de Babahoyo y su localidad más poblada es la ciudad de Quevedo. Es uno de los más importantes centros agrícolas del Ecuador. Su territorio está ubicado en la parte central del litoral del país y limita con las provincias de Guayas, Santo Domingo de los Tsáchilas, Manabí, Cotopaxi y Bolívar. Según el último ordenamiento territorial, la provincia de Los Ríos pertenece a la región comprendida también por las provincias de Bolívar, Guayas y Santa Elena.', '778115.00', '6254.00', '-1.766669', '79.45', '2'),
(14, 'Manabí', 'Portoviejo', 'Manabí es una provincia ecuatoriana localizada en el emplazamiento centro-noroeste del Ecuador continental, cuya unidad jurídica se ubica en la región geográfica del litoral, que a su vez se encuentra dividida por el cruce de la línea equinoccial. Su capital es Portoviejo. Limita al oeste con el Océano Pacífico, al \nnorte con la provincia de Esmeraldas, al este con la provincia deSanto Domingo de los Tsáchilas y Los Ríos, al sur con la provincia de Santa Elena y al sur y este con la provincia de Guayas. Con una población de 1,395.249 habitantes, es la tercera provincia \nmás poblada de Ecuador.', '1369780.00', '18400.00', '-1.052219', '-80.4506', '2'),
(15, 'Morona Santiago', 'Macas', 'Morona Santiago (nombre oficial Provincia de Morona Santiago) es una \nde las 24 provincias que conforman la República del Ecuador. Es una provincia de la Amazonía ecuatoriana. Su capital es la ciudad de Macas, la cual además, es su urbe más poblada. Su territorio limita al norte con Pastaza, al sur con Zamora Chinchipe, al este con Perú, y al oeste con Tungurahua, Azuay, Chimborazo y Cañar. Ocupa una superficie de 25.690 km², un área similar a la de Cerdeña.', '147940.00', '25690.00', '-2.366667', ' 78.133333', '4'),
(16, 'Napo', 'Tena', 'La provincia de Napo es una de las provincias de la Región Centro Norte (Ecuador), de la República del Ecuador, situada en la región amazónica ecuatoriana e incluyendo parte de \nlas laderas de los Andes, hasta las llanuras amazónicas. Toma su nombre del río Napo. Su capital es la ciudad de Tena. Limita al norte con Sucumbíos, al sur con Pastaza, al oeste con Pichincha,Cotopaxi y Tungurahua y al este con la Provincia de Orellana.', '103697.00', '13271.00', '0.989', '-77.8159', '4'),
(17, 'Orellana', 'Francisco de Orellana', 'Orellana, provincia de la Región Centro Norte (Ecuador), Ecuador, La capital de la provincia es El Coca más conocida como «Coca». Al norte limita con \nSucumbíos, al sur con la provincia de Pastaza, al este con Perú y al oeste con Napo. Tiene una superficie de 20.733 km², que en términos de extensión es similar a la de El \nSalvador. Es una de las provincias más nuevas del país, provincia 22, pues fue creada en 1998 al ser separada de Napo. Inicialmente su nombre iba a ser provincia de Amazonas pero ante un potencial reclamo de Perú se decidió denominarla Orellana. La población es de \n136.396 habitantes; sus habitantes nativos pertenecen principalmente a las nacionalidades waorani, schuar y kichwa.', '136396.00', '20773.00', '-0.933333', '75.666667', '4'),
(18, 'Pastaza', 'Puyo', 'Pastaza, oficialmente Provincia de Pastaza, es una de las 24 provincias que conforman la República del Ecuador, situada en la Región Amazónica del Ecuador. Recibe su nombre del río Pastaza, que la separa al sur de la provincia de Morona Santiago. Su capital es la ciudad de Puyo.', '83933.00', '29520.00', '-1.066667', '78.001111', '4'),
(19, 'Pichincha', 'Quito', 'La Provincia de Pichincha es una de las 24 provincias que conforman la República del Ecuador. Se encuentra ubicada al norte del país, en la zona geográfica conocida como sierra. Su capital administrativa es la ciudad de Quito, la cual además es su urbe más poblada y la capital del país. Es también el principal centro \ncomercial del país.', '2576287.00', '9612.00', '-0.25', '-78.583333', '1'),
(20, 'Santa Elena', 'Santa Elena', 'Santa Elena es una provincia de la costa de Ecuador creada el 7 de noviembre de 2007, la más reciente de las 24 actuales, con territorios que anterior a esa fecha formaban parte de la provincia del Guayas, al oeste de ésta.', '308693.00', '3763.00', '2.2267', ' -80.8583', '2'),
(21, 'Santo Domingo de los Tsáchilas', 'Santo Domingo', 'La Provincia de Santo Domingo de los Tsáchilas es una de las provincias de la República del Ecuador y forma parte de la Región Costa, históricamente \nconocida como Provincia de Yumbos. Su territorio está en zona de trópico húmedo. La provincia toma su nombre de los Tsáchilas, etnia ancestral de la zona.', '410937.00', '4180.00', '-0.333333', '-79.25', '2'),
(22, 'Sucumbios', 'Nueva Loja', 'Sucumbíos es una provincia del nor-oriente del Ecuador. Su capital es Nueva Loja. Es una de las principales provincias que proveen al Estado ecuatoriano del petróleo que necesita para las exportaciones. Se caracteriza por sus bellos paisajes amazónicos, \nentre ellos el río Aguarico.', '176472.00', '18612.00', '-0.083333', '76.883333', '4'),
(23, 'Tungurahua', 'Ambato', 'Tungurahua, oficialmente Provincia de Tungurahua, es una de las 24 provincias que conforman la República del Ecuador. Se encuentra al centro del país, en la región geográfica conocida como sierra. La ciudad de Ambato es su capital administrativa; se divide en 9 cantones. Forma parte de la región comprendida también \npor las provincias de Cotopaxi, Chimborazo y Pastaza.', '504583.00', '3334.00', '1.233333', '-78.616667', '1'),
(24, 'Zamora Chimchipe', 'Zamora', 'Zamora Chinchipe es una provincia de Ecuador ubicada en el sur oriente de la Amazonía ecuatoriana, que limita con la provincia de Morona Santiago al norte; con la provincia de Loja al oeste; y con Perú al sur y este. Según el último ordenamiento territorial del Ecuador, Zamora Chinchipe pertenece a la Región Sur \ncomprendida también por las provincias de Loja y El Oro. Tiene una superficie de 10.556 km², la cual comprende una orografía montañosa única que la distingue del resto de provincias amazónicas.', '91376.00', '10556.00', '-2.883333', '-79', '4');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD PRIMARY KEY (`CODIGO`),
  ADD KEY `FK_PERTENECE` (`IDPROVINCIAEMPLEADO`),
  ADD KEY `FK_PUEDE_SER` (`CEDULA`);

--
-- Indices de la tabla `persona`
--
ALTER TABLE `persona`
  ADD PRIMARY KEY (`CEDULA`),
  ADD KEY `FK_PERTENECEN` (`IDPROVINCIA`);

--
-- Indices de la tabla `provincia`
--
ALTER TABLE `provincia`
  ADD PRIMARY KEY (`IDPROVINCIA`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `provincia`
--
ALTER TABLE `provincia`
  MODIFY `IDPROVINCIA` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `empleado`
--
ALTER TABLE `empleado`
  ADD CONSTRAINT `FK_PERTENECE` FOREIGN KEY (`IDPROVINCIAEMPLEADO`) REFERENCES `provincia` (`IDPROVINCIA`),
  ADD CONSTRAINT `FK_PUEDE_SER` FOREIGN KEY (`CEDULA`) REFERENCES `persona` (`CEDULA`);

--
-- Filtros para la tabla `persona`
--
ALTER TABLE `persona`
  ADD CONSTRAINT `FK_PERTENECEN` FOREIGN KEY (`IDPROVINCIA`) REFERENCES `provincia` (`IDPROVINCIA`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
