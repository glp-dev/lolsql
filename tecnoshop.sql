-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 11-12-2026 a las 05:22:04
-- Versión del servidor: 10.11.19-MariaDB
-- Versión de PHP: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `tecnoshop`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `codigo` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`codigo`, `nombre`, `descripcion`) VALUES
(1, 'Celulares', 'Smartphones y telefonos moviles'),
(2, 'Computadoras', 'Notebooks, PC de escritorio y tablets'),
(3, 'Audio', 'Auriculares, parlantes y equipos de sonido'),
(4, 'Accesorios', 'Cargadores, fundas, cables y perifericos'),
(5, 'Gaming', 'Consolas, joysticks y sillas gamer');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `dni` varchar(15) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `apellido` varchar(50) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `ciudad` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`dni`, `nombre`, `apellido`, `telefono`, `email`, `ciudad`) VALUES
('10101010', 'Camila', 'Torres', '2214887766', 'camila.torres@gmail.com', 'La Plata'),
('11111111', 'Carlos', 'Gomez', '2235123456', 'carlos.gomez@gmail.com', 'Mar del Plata'),
('22222222', 'Ana', 'Martínez', '1149876543', 'ana.martinez@gmail.com', 'Buenos Aires'),
('33333333', 'Lucas', 'Perez', '2236112233', 'lucas.perez@hotmail.com', 'Mar del Plata'),
('44444444', 'Sofia', 'Lopez', '3415556677', 'sofia.lopez@gmail.com', 'Rosario'),
('55555555', 'Mateo', 'Rodriguez', '2234998877', 'mateo.rodriguez@gmail.com', 'Mar del Plata'),
('66666666', 'Lucia', 'Fernandez', '2614332211', 'lucia.fer@gmail.com', 'Mendoza'),
('77777777', 'Joaquin', 'Diaz', '2235001122', 'joaquin.diaz@yahoo.com', 'Mar del Plata'),
('88888888', 'Valentina', 'Sanchez', '3516445566', 'valen.sanchez@gmail.com', 'Cordoba'),
('99999999', 'Nicolas', 'Romero', '2234115599', 'nico.romero@hotmail.com', 'Mar del Plata');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `codigo` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `codigo_categoria` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`codigo`, `nombre`, `descripcion`, `precio`, `stock`, `codigo_categoria`) VALUES
(1, 'Samsung Galaxy S23', '128GB Negro', 1200000.00, 15, 1),
(2, 'iPhone 13', '128GB Blanco', 1500000.00, 8, 1),
(3, 'Notebook Lenovo', 'Ryzen 5, 8GB RAM, 512GB SSD', 950000.00, 12, 2),
(4, 'Notebook HP', 'Core i5, 16GB RAM', 1300000.00, 5, 2),
(5, 'Auriculares Sony', 'Cancelacion de ruido', 450000.00, 20, 3),
(6, 'Parlante', 'Bluetooth, resistente al agua', 180000.00, 30, 3),
(7, 'Mouse Logitech', 'Mouse gamer inalambrico', 85000.00, 50, 4),
(8, 'Teclado Redragon', 'Teclado mecanico RGB', 75000.00, 40, 4),
(9, 'Monitor LG', 'Full HD 75Hz', 320000.00, 10, 2),
(10, 'PlayStation 5', 'Version con lector de discos', 1800000.00, 4, 5),
(11, 'Control Xbox Series X', 'Inalambrico', 120000.00, 25, 5),
(12, 'Tablet Samsung', '11 pulgadas, 128GB', 800000.00, 7, 2),
(13, 'Cargador rapido', 'USB-C', 25000.00, 100, 4),
(14, 'Smartwatch', 'GPS 40mm', 550000.00, 15, 4),
(15, 'Silla Gamer', 'Ergonomica reclinable', 400000.00, 6, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `numero_ventas` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `dni_cliente` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`codigo`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`dni`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`codigo`),
  ADD KEY `codigo_categoria` (`codigo_categoria`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`numero_ventas`),
  ADD KEY `dni_cliente` (`dni_cliente`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`codigo_categoria`) REFERENCES `categorias` (`codigo`);

--
-- Filtros para la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`dni_cliente`) REFERENCES `clientes` (`dni`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
