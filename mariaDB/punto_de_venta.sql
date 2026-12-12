-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3307
-- Tiempo de generación: 17-07-2026 a las 04:17:37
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
-- Base de datos: `punto_de_venta`
--
CREATE DATABASE IF NOT EXISTS `punto_de_venta` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `punto_de_venta`;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `caja`
--

CREATE TABLE `caja` (
  `id_caja` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `id_sistema_pos` int(11) NOT NULL,
  `fecha_apertura` date NOT NULL,
  `deposito_inicial` decimal(10,2) NOT NULL DEFAULT 0.00,
  `hora_apertura` time NOT NULL DEFAULT current_timestamp(),
  `estado` enum('ABIERTA','CERRADA') NOT NULL DEFAULT 'ABIERTA',
  `hora_cierre` time DEFAULT NULL,
  `pago_efectivo_total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `pago_transferencia_total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `pago_tarjeta_total` decimal(10,2) NOT NULL DEFAULT 0.00,
  `pago_efectivo_subtotal` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Control de aperturas, cierres y totales de cajas';

--
-- Volcado de datos para la tabla `caja`
--

INSERT INTO `caja` (`id_caja`, `nombre`, `id_sistema_pos`, `fecha_apertura`, `deposito_inicial`, `hora_apertura`, `estado`, `hora_cierre`, `pago_efectivo_total`, `pago_transferencia_total`, `pago_tarjeta_total`, `pago_efectivo_subtotal`) VALUES
(1, 'caja 1', 1, '2026-06-28', 350.00, '23:30:13', 'CERRADA', '09:47:23', 1128.04, 0.00, 0.00, 928.04),
(2, 'caja 2', 1, '2026-06-28', 200.00, '13:24:42', 'CERRADA', '05:56:11', 200.00, 0.00, 0.00, 200.00),
(3, 'caja jon', 1, '2026-06-28', 200.00, '13:37:14', 'ABIERTA', NULL, 0.00, 0.00, 0.00, 0.00),
(4, 'caja jon dkjfbkdfjbkdfbkdfjdkjfdkfjdkfjkdfjkd', 1, '2026-06-28', 200.00, '13:52:52', 'ABIERTA', NULL, 0.00, 0.00, 0.00, 0.00),
(5, 'express', 1, '2026-06-28', 750.00, '15:37:51', 'ABIERTA', NULL, 0.00, 0.00, 0.00, 0.00),
(6, 'mayores', 1, '2026-06-28', 3000.00, '15:41:01', 'ABIERTA', NULL, 0.00, 0.00, 0.00, 0.00),
(7, 'cajera Nefftali', 1, '2026-06-29', 340.00, '13:15:10', 'CERRADA', '20:41:29', 14859.50, 0.00, 0.00, 14909.50),
(8, 'pasillo 1', 1, '2026-07-03', 200.00, '22:53:58', 'CERRADA', '06:10:58', 423.00, 0.00, 0.00, 423.00),
(9, 'cjaja mañanera', 1, '2026-07-05', 200.00, '11:24:53', 'CERRADA', '19:53:50', 700.00, 0.00, 0.00, 200.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `categorias`
--

CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL,
  `id_sistema_pos` int(11) NOT NULL,
  `categoria` varchar(100) NOT NULL COMMENT 'Nombre de la categoría'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Categorías de productos';

--
-- Volcado de datos para la tabla `categorias`
--

INSERT INTO `categorias` (`id_categoria`, `id_sistema_pos`, `categoria`) VALUES
(1, 1, 'Lácteos'),
(2, 1, 'Carnes y Embutidos'),
(3, 1, 'Frutas y Verduras'),
(4, 1, 'Bebidas'),
(5, 1, 'Panadería y Repostería'),
(6, 1, 'Limpieza del Hogar'),
(7, 1, 'Higiene Personal'),
(8, 1, 'Snacks y Botanas'),
(9, 1, 'Congelados'),
(10, 1, 'Abarrotes'),
(11, 1, 'Colchones'),
(12, 1, 'muebles'),
(13, 1, 'camaras Mirrorles'),
(14, 1, 'Electrónica'),
(15, 1, 'Ropa y Accesorios'),
(16, 1, 'Moda 2026'),
(21, 1, 'Perfumes'),
(22, 2, 'productos Pepsico'),
(23, 2, 'Carnes'),
(24, 3, 'General'),
(25, 4, 'General'),
(26, 5, 'General'),
(27, 5, 'verduras');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `depositos_retiros_caja`
--

CREATE TABLE `depositos_retiros_caja` (
  `id_deposito_retiro` int(11) NOT NULL,
  `id_caja` int(11) NOT NULL,
  `descripcion` varchar(255) NOT NULL COMMENT 'Motivo del movimiento',
  `deposito_retiro` enum('DEPOSITO','RETIRO') NOT NULL COMMENT 'Tipo de operación en caja',
  `monto` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Cantidad de dinero afectada',
  `hora_operacion` time NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Historial de entradas y salidas manuales de efectivo';

--
-- Volcado de datos para la tabla `depositos_retiros_caja`
--

INSERT INTO `depositos_retiros_caja` (`id_deposito_retiro`, `id_caja`, `descripcion`, `deposito_retiro`, `monto`, `hora_operacion`) VALUES
(1, 1, 'extra', 'DEPOSITO', 300.00, '00:00:00'),
(2, 1, 'cobro', 'RETIRO', 100.00, '00:00:00'),
(3, 6, 'adelanto', 'DEPOSITO', 200.00, '17:04:14'),
(4, 6, 'pago azucar', 'RETIRO', 300.00, '17:04:44'),
(5, 6, 'pago azucar', 'RETIRO', 300.00, '17:06:15'),
(6, 7, 'comida(godita)', 'RETIRO', 50.00, '13:16:24'),
(7, 3, 'adelantorr', 'DEPOSITO', 400.00, '11:09:18'),
(8, 5, 'psdks', 'DEPOSITO', 500.00, '11:10:00'),
(9, 9, 'bono', 'DEPOSITO', 500.00, '11:33:19');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `descuentos_sobrecostes`
--

CREATE TABLE `descuentos_sobrecostes` (
  `id_sobrecoste` int(11) NOT NULL,
  `id_sistema_pos` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL COMMENT 'Nombre del sobrecoste o descuento',
  `porcentaje` decimal(5,2) NOT NULL COMMENT 'Positivo = sobrecoste, negativo = descuento'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Sobrecostes y descuentos predefinidos';

--
-- Volcado de datos para la tabla `descuentos_sobrecostes`
--

INSERT INTO `descuentos_sobrecostes` (`id_sobrecoste`, `id_sistema_pos`, `nombre`, `porcentaje`) VALUES
(1, 1, 'IVA 16%', 16.00),
(2, 1, 'Sobrecoste Flete', 5.00),
(3, 1, 'Descuento Cliente Frecuente', -8.00),
(4, 1, 'Sobrecoste Refrigeración', 0.50),
(5, 1, 'Descuento Temporada', -12.00),
(6, 1, 'IVA', 0.16),
(7, 1, 'IEPS 28%', 0.28),
(9, 1, 'Descuento Mayores', -0.25),
(10, 1, 'pppp', 0.30),
(11, 1, 'buen Fin', -0.01),
(12, 3, 'IVA', 0.16),
(13, 4, 'IVA', 0.16),
(14, 5, 'IVA', 0.16);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `descuentos_sobrecostes_manuales`
--

CREATE TABLE `descuentos_sobrecostes_manuales` (
  `id_descuento_manual` int(11) NOT NULL,
  `id_sistema_pos` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL COMMENT 'Nombre del descuento o sobrecoste manual',
  `porcentaje` decimal(5,2) NOT NULL COMMENT 'Porcentaje aplicado'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Descuentos y sobrecostes manuales';

--
-- Volcado de datos para la tabla `descuentos_sobrecostes_manuales`
--

INSERT INTO `descuentos_sobrecostes_manuales` (`id_descuento_manual`, `id_sistema_pos`, `nombre`, `porcentaje`) VALUES
(1, 1, 'Descuento Especial Gerencia', -15.00),
(2, 1, 'Descuento Empleado', -20.00),
(3, 1, 'Sobrecoste Urgencia', 10.00),
(4, 1, 'Descuento Producto Próximo a Vencer', -30.00),
(5, 1, 'Promoción Fin de Semana', -10.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ingresos_productos_rapidos`
--

CREATE TABLE `ingresos_productos_rapidos` (
  `id_registro` int(11) NOT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `id_sistema_pos` int(11) NOT NULL,
  `unidades_ingresadas` decimal(10,2) NOT NULL COMMENT 'Cantidad de unidades recibidas',
  `precio_compra_unidad` decimal(12,2) NOT NULL COMMENT 'Costo de compra por unidad',
  `precio_total_compra` decimal(14,2) NOT NULL DEFAULT 0.00 COMMENT 'Precio total de compra (unidades × precio_compra_unidad)',
  `fecha_caducidad` date DEFAULT NULL COMMENT 'Fecha de vencimiento en este lote'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Detalle de ingresos rápidos de productos sin gestión de lotes';

--
-- Volcado de datos para la tabla `ingresos_productos_rapidos`
--

INSERT INTO `ingresos_productos_rapidos` (`id_registro`, `id_producto`, `id_sistema_pos`, `unidades_ingresadas`, `precio_compra_unidad`, `precio_total_compra`, `fecha_caducidad`) VALUES
(1, 1, 1, 20.00, 10.00, 200.00, '2020-09-28'),
(2, 1, 1, 20.00, 10.00, 200.00, '2020-09-28'),
(3, 1, 1, 10.00, 10.00, 200.00, '2020-09-28'),
(4, 1, 1, 10.00, 10.00, 200.00, '2020-09-28'),
(5, 1, 1, 10.00, 10.00, 200.00, '2020-09-28'),
(6, 18, 1, 10.00, 20.00, 200.00, '2026-06-27'),
(7, 86, 1, 30.00, 25.00, 750.00, '2026-06-17'),
(8, 88, 5, 10.00, 55.00, 550.00, '2026-06-26'),
(9, 90, 1, 50.00, 89.00, 4450.00, NULL),
(10, 69, 1, 2000.00, 1.00, 2000.00, '2026-07-31'),
(11, 91, 1, 30.00, 20.00, 600.00, '2026-07-18');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `licencias`
--

CREATE TABLE `licencias` (
  `id_licencia` int(11) NOT NULL,
  `licencia` varchar(100) NOT NULL COMMENT 'Código o clave de la licencia',
  `estado` varchar(50) NOT NULL DEFAULT 'Activa' COMMENT 'Ej: Activa, Vencida, Suspendida',
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Licencias de uso del sistema';

--
-- Volcado de datos para la tabla `licencias`
--

INSERT INTO `licencias` (`id_licencia`, `licencia`, `estado`, `fecha_inicio`, `fecha_fin`) VALUES
(1, 'LIC-PROTO-2026', 'Activa', '2026-01-01', '2027-01-01');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lotes`
--

CREATE TABLE `lotes` (
  `id_lote` int(11) NOT NULL,
  `id_sistema_pos` int(11) NOT NULL,
  `codigo_lote` varchar(100) NOT NULL COMMENT 'Código único del lote',
  `nombre` varchar(150) NOT NULL COMMENT 'Nombre o referencia del lote',
  `descripcion` text DEFAULT NULL COMMENT 'Descripción del lote',
  `fecha` date NOT NULL COMMENT 'Fecha de ingreso del lote',
  `valor_total` decimal(14,2) NOT NULL COMMENT 'Valor total del lote'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Lotes de compra';

--
-- Volcado de datos para la tabla `lotes`
--

INSERT INTO `lotes` (`id_lote`, `id_sistema_pos`, `codigo_lote`, `nombre`, `descripcion`, `fecha`, `valor_total`) VALUES
(1, 1, '', 'Lote Enero 2026 - Lácteos', NULL, '2026-01-05', 12500.00),
(2, 1, '', 'Lote Enero 2026 - Carnes', NULL, '2026-01-10', 28000.00),
(3, 1, '', 'Lote Febrero 2026 - Abarrotes', NULL, '2026-02-03', 9800.00),
(4, 1, '', 'Lote Febrero 2026 - Bebidas', NULL, '2026-02-10', 15300.00),
(5, 1, '', 'Lote Febrero 2026 - Limpieza', NULL, '2026-02-18', 7600.00),
(6, 1, 'Lote Test Basico', 'Lote Test Basico', NULL, '2026-03-16', 5000.00),
(7, 1, 'LOTE-TEST-1773692137', 'Lote de prueba', 'Lote de prueba para testing', '2026-03-16', 1500.50),
(8, 1, 'LOTE-PHP-TEST-1773692171', 'Lote desde PHP', 'Test desde PHP script', '2026-03-16', 1800.75),
(9, 1, '0001', 'lote inicial', 'lote de prueba', '2026-03-16', 5050.00),
(10, 1, 'pap-01', 'papas', 'ingreso de papas', '2026-03-18', 360.00),
(11, 1, 'lot-02', 'camaras', 'lote de camaras nuevas', '2026-03-18', 504000.00),
(12, 1, 'lo3-04', 'lote de Camaras', 'camaras dslr', '2026-03-19', 700000.00),
(13, 1, '83748347', 'embutidos', 'ingreso de salchichas', '2026-04-10', 621.00),
(14, 1, '887336', 'Pepsis ', NULL, '2026-04-14', 1250.00),
(15, 1, '00943857', 'refrescos', 'ingreso de pepsis', '2026-04-18', 1920.00),
(16, 1, '009438579', 'refrescos', NULL, '2026-04-24', 2850.00),
(17, 1, 'huiy979', 'ceras', NULL, '2026-04-30', 700.00),
(18, 1, '0989', 'lote difP', NULL, '2026-05-16', 2490.00),
(19, 1, '9947', 'carnes', 'lote de salchichas', '2026-05-22', 1170.00),
(20, 1, 'FFF09', 'LOte TEst', NULL, '2006-06-26', 3500.00),
(21, 1, 'MJDJD', 'Lote de Importación Marzo', 'Lote de productos perecederos importados', '2026-03-16', 150.00),
(22, 1, 'kaker-09', 'avenas', 'avenas kaker', '2026-06-06', 240.00),
(23, 4, 'LOT-0083', 'roperos dos puertas', 'llegada de roperos del traller', '2026-06-08', 15000.00),
(24, 1, '0947dd', 'lacteos', 'quesos', '2026-06-11', 714.00),
(25, 1, '989687g', 'cc', NULL, '2026-06-14', 30.00),
(26, 5, '250478952', 'jabones', 'pqt jabon zote', '2026-06-14', 150.00),
(27, 5, '9786876', 'jabones', NULL, '2026-06-14', 1840.00),
(28, 1, 'cigarros', 'paquetes de cigarros', NULL, '2026-06-23', 300.00),
(29, 1, '98r9e99', 'camas', NULL, '2026-06-23', 54000.00),
(30, 1, '034348d', 'Lote focos', 'focos', '2026-04-28', 350.00),
(31, 1, 'ksjdbks', 'ksjdbcksPP', NULL, '2026-06-23', 140.00),
(32, 1, 'cuebcfie', 'caja de huevos ', NULL, '2026-06-23', 500.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ofertas`
--

CREATE TABLE `ofertas` (
  `id_oferta` int(11) NOT NULL,
  `id_sistema_pos` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL COMMENT 'Nombre de la oferta',
  `descripcion` text DEFAULT NULL COMMENT 'Descripción de la oferta',
  `porcentaje_descuento` decimal(5,2) NOT NULL COMMENT 'Porcentaje de descuento',
  `fecha_inicio` date DEFAULT NULL COMMENT 'Inicio de vigencia',
  `fecha_fin` date DEFAULT NULL COMMENT 'Fin de vigencia',
  `activa` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Ofertas disponibles';

--
-- Volcado de datos para la tabla `ofertas`
--

INSERT INTO `ofertas` (`id_oferta`, `id_sistema_pos`, `nombre`, `descripcion`, `porcentaje_descuento`, `fecha_inicio`, `fecha_fin`, `activa`) VALUES
(1, 1, 'Oferta Verano', 'Descuentos en bebidas y snacks durante el verano', 15.00, '2026-06-01', '2026-08-31', 1),
(2, 1, '2x1 Lácteos', 'Lleva dos productos lácteos al precio de uno', 50.00, '2026-03-01', '2026-03-31', 1),
(3, 1, 'Semana Económica', 'Descuentos generales en abarrotes toda la semana', 10.00, '2026-02-24', '2026-03-02', 1),
(4, 1, 'Liquidación Febrero', 'Productos seleccionados con descuento por liquidación', 25.00, '2026-02-01', '2026-02-28', 0),
(5, 1, 'Promo Navidad', 'Descuentos especiales en temporada navideña', 20.00, '2026-12-01', '2026-12-31', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `paquetes`
--

CREATE TABLE `paquetes` (
  `id_paquete` int(11) NOT NULL,
  `id_sistema_pos` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL COMMENT 'Nombre del paquete',
  `descripcion` text DEFAULT NULL COMMENT 'Descripción del paquete',
  `precio_paquete` decimal(12,2) NOT NULL COMMENT 'Precio total del paquete',
  `activo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Paquetes de productos';

--
-- Volcado de datos para la tabla `paquetes`
--

INSERT INTO `paquetes` (`id_paquete`, `id_sistema_pos`, `nombre`, `descripcion`, `precio_paquete`, `activo`) VALUES
(1, 1, 'Paquete Desayuno Premium', 'Leche, cereal, pan y jugo para empezar el día', 99.90, 1),
(2, 1, 'Paquete Limpieza del Hogar', 'Kit completo de limpieza para el hogar - actualizado', 149.50, 1),
(3, 1, 'Paquete Botana Familiar', 'Papas, galletas, refresco y cacahuates para la familia', 75.00, 0),
(4, 1, 'Paquete Asado', 'Carne, carbón, salsas y tortillas para tu asado', 210.00, 1),
(5, 1, 'Paquete Higiene Personal', 'Shampoo, jabón, pasta dental y desodorante', 119.00, 1),
(9, 1, 'Paquete con Productos', NULL, 100.00, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `paquetes_productos`
--

CREATE TABLE `paquetes_productos` (
  `id_registro` int(11) NOT NULL,
  `id_paquete` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 1 COMMENT 'Unidades del producto en el paquete'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Productos que conforman cada paquete';

--
-- Volcado de datos para la tabla `paquetes_productos`
--

INSERT INTO `paquetes_productos` (`id_registro`, `id_paquete`, `id_producto`, `cantidad`) VALUES
(1, 1, 1, 1),
(2, 1, 8, 1),
(3, 1, 11, 1),
(4, 2, 13, 1),
(5, 2, 14, 1),
(6, 3, 17, 2),
(7, 3, 9, 1),
(8, 3, 18, 1),
(9, 4, 4, 2),
(10, 5, 15, 1),
(11, 9, 1, 2),
(12, 9, 2, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL,
  `id_sistema_pos` int(11) NOT NULL,
  `nombre` varchar(200) NOT NULL COMMENT 'Nombre del producto',
  `codigo` varchar(100) NOT NULL COMMENT 'Código de barras o SKU',
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp() COMMENT 'Fecha y hora de registro',
  `tipo_venta` varchar(50) NOT NULL COMMENT 'Ej: Unidad, Peso, Volumen',
  `tipo_producto` varchar(50) NOT NULL COMMENT 'Ej: Perecedero, No perecedero, Servicio',
  `unidad_producto` varchar(50) NOT NULL COMMENT 'Ej: kg, litro, pieza, caja',
  `stock_minimo` decimal(10,2) NOT NULL DEFAULT 0.00,
  `stock_maximo` decimal(10,2) DEFAULT NULL COMMENT 'Stock máximo permitido en bodega',
  `id_descuento_manual` int(11) DEFAULT NULL COMMENT 'FK descuento manual',
  `utilidad` decimal(5,2) NOT NULL COMMENT 'Porcentaje de utilidad/ganancia',
  `precio_inicial_venta` decimal(12,2) NOT NULL DEFAULT 0.00 COMMENT 'Precio inicial de venta del producto',
  `precio_final` decimal(12,2) NOT NULL COMMENT 'Precio de venta calculado',
  `descuento_mayoreo` decimal(5,2) DEFAULT NULL COMMENT 'Porcentaje de descuento por mayoreo',
  `minimo_unidades_mayoreo` decimal(10,2) DEFAULT NULL COMMENT 'Mínimo de unidades para precio mayoreo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Catálogo de productos';

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id_producto`, `id_sistema_pos`, `nombre`, `codigo`, `fecha_registro`, `tipo_venta`, `tipo_producto`, `unidad_producto`, `stock_minimo`, `stock_maximo`, `id_descuento_manual`, `utilidad`, `precio_inicial_venta`, `precio_final`, `descuento_mayoreo`, `minimo_unidades_mayoreo`) VALUES
(1, 1, 'Leche Entera 1L', 'COD-0001', '2026-03-01 21:00:14', 'Unidad', 'Perecedero', 'pieza', 10.00, 200.00, 1, 25.00, 0.00, 22.50, 5.00, 24.00),
(2, 1, 'Yogur Natural chico 1kg', 'COD-0002', '2026-03-01 21:00:14', 'Unidad', 'Perecedero', 'pieza', 5.00, 100.00, 2, 30.00, 0.00, 62.40, 8.00, 12.00),
(3, 1, 'Queso Panela 400g', 'COD-0003', '2026-03-01 21:00:14', 'Peso', 'Perecedero', 'kg', 3.00, 80.00, NULL, 35.00, 0.00, 48.00, 10.00, 5.00),
(4, 1, 'Pechuga de Pollo', 'COD-0004', '2026-03-01 21:00:14', 'Peso', 'Perecedero', 'kg', 5.00, 150.00, 4, 28.00, 0.00, 85.00, 7.00, 10.00),
(5, 1, 'Salchicha de Pavo 500g', 'COD-0005', '2026-03-01 21:00:14', 'Unidad', 'Perecedero', 'pieza', 8.00, 120.00, NULL, 32.00, 0.00, 42.00, 5.00, 12.00),
(6, 1, 'Manzana Roja', 'COD-0006', '2026-03-01 21:00:14', 'Peso', 'Perecedero', 'kg', 10.00, 300.00, 5, 20.00, 0.00, 28.00, 8.00, 20.00),
(7, 1, 'Plátano', 'COD-0007', '2026-03-01 21:00:14', 'Peso', 'Perecedero', 'kg', 10.00, 300.00, NULL, 18.00, 0.00, 18.00, 5.00, 25.00),
(8, 1, 'Jugo de Naranja 1L', 'COD-0008', '2026-03-01 21:00:14', 'Unidad', 'Perecedero', 'pieza', 10.00, 200.00, 1, 30.00, 0.00, 32.00, 6.00, 24.00),
(9, 1, 'Refresco Cola 600ml', 'COD-0009', '2026-03-01 21:00:14', 'Unidad', 'No perecedero', 'pieza', 20.00, 500.00, NULL, 40.00, 0.00, 16.00, 10.00, 48.00),
(10, 1, 'Agua Mineral 1.5L', 'COD-0010', '2026-03-01 21:00:14', 'Unidad', 'No perecedero', 'pieza', 15.00, 400.00, NULL, 35.00, 0.00, 14.00, 8.00, 36.00),
(11, 1, 'Pan Blanco de Caja', 'COD-0011', '2026-03-01 21:00:14', 'Unidad', 'Perecedero', 'pieza', 5.00, 100.00, 3, 25.00, 0.00, 38.00, NULL, NULL),
(12, 1, 'Galletas de Avena 300g', 'COD-0012', '2026-03-01 21:00:14', 'Unidad', 'No perecedero', 'pieza', 10.00, 250.00, NULL, 38.00, 0.00, 28.00, 5.00, 24.00),
(13, 1, 'Detergente en Polvo 1kg', 'COD-0013', '2026-03-01 21:00:14', 'Unidad', 'No perecedero', 'pieza', 8.00, 200.00, NULL, 42.00, 0.00, 65.00, 8.00, 12.00),
(14, 1, 'Desinfectante Multiusos 1L', 'COD-0014', '2026-03-01 21:00:14', 'Unidad', 'No perecedero', 'litro', 5.00, 150.00, NULL, 38.00, 0.00, 48.00, 6.00, 12.00),
(15, 1, 'Shampoo 400ml', 'COD-0015', '2026-03-01 21:00:14', 'Unidad', 'No perecedero', 'pieza', 5.00, 150.00, 2, 45.00, 0.00, 72.00, 7.00, 6.00),
(16, 1, 'Jabón de Tocador x3', 'COD-0016', '2026-03-01 21:00:14', 'Unidad', 'No perecedero', 'pieza', 10.00, 200.00, NULL, 40.00, 0.00, 38.00, 5.00, 12.00),
(17, 1, 'Papas Fritas 180g', 'COD-0017', '2026-03-01 21:00:14', 'Unidad', 'No perecedero', 'pieza', 15.00, 300.00, NULL, 45.00, 0.00, 24.00, 10.00, 24.00),
(18, 1, 'Cacahuates Japoneses 200g', 'COD-0018', '2026-03-01 21:00:14', 'Unidad', 'No perecedero', 'pieza', 10.00, 250.00, NULL, 40.00, 0.00, 22.00, 8.00, 24.00),
(19, 1, 'Pizza Congelada Personal', 'COD-0019', '2026-03-01 21:00:14', 'Unidad', 'Perecedero', 'pieza', 5.00, 100.00, 4, 35.00, 0.00, 68.00, NULL, NULL),
(20, 1, 'Arroz Blanco 1kg', 'COD-0020', '2026-03-01 21:00:14', 'Unidad', 'No perecedero', 'pieza', 20.00, 500.00, NULL, 22.00, 0.00, 26.00, 5.00, 24.00),
(21, 1, 'Producto Test API', 'TEST-API-001', '2026-03-01 22:11:47', 'Unidad', 'No perecedero', 'pieza', 0.00, NULL, NULL, 30.00, 0.00, 100.00, NULL, NULL),
(23, 1, 'Pulcera Oro', 'PP_XX', '2026-03-07 20:16:57', 'pieza', 'Joyeria', 'pza', 0.00, 20.00, 2, 0.30, 0.00, 8000.00, 100.00, 3.00),
(24, 1, 'producto Error', 'ERROR', '2026-03-09 21:14:46', 'PIEZA', 'consumible', 'PIEZA', 10.00, 30.00, 2, 0.10, 0.00, 400.00, 100.00, 20.00),
(25, 1, 'Producto Test Modificado Completo', 'TEST-UPDATED-001', '2026-03-15 23:48:25', 'Unidad', 'Perecedero', 'unidad', 15.00, 300.00, NULL, 20.00, 80.00, 96.00, NULL, NULL),
(28, 1, 'Camara canon', 'COD-009', '2026-03-16 00:58:56', 'Unidad', 'inPerecedero', 'Pieza', 10.00, 200.00, NULL, 25.00, 14000.80, 14200.50, 5.00, 24.00),
(32, 1, 'Camara canon SLR', 'COD-025', '2026-03-16 01:03:08', 'Unidad', 'inPerecedero', 'Pieza', 10.00, 200.00, 2, 25.00, 14000.80, 14200.50, 5.00, 24.00),
(35, 1, 'papotas', '77', '2026-03-16 01:20:39', 'Pieza', 'comestible', '0', 20.00, 300.00, 1, 30.00, 40.00, 52.00, 20.00, 20.00),
(36, 1, 'Redmi POCO x6 pro', 'poc-09', '2026-03-16 01:24:25', 'Pieza', 'comestible', '0', 10.00, 200.00, 1, 20.00, 4999.00, 5998.80, 20.00, 20.00),
(37, 1, 'teclado ', '333', '2026-03-16 01:41:25', 'Pieza', 'comestible', '0', 20.00, 300.00, 1, 30.00, 500.00, 650.00, 20.00, 20.00),
(38, 1, 'nachos', '764', '2026-03-16 01:56:09', 'Pieza', 'comestible', '0', 20.00, 399.00, 1, 5.00, 67.00, 70.35, 30.00, 30.00),
(39, 1, 'Producto con Stock Inicial', 'STOCK-001', '2026-03-16 10:53:03', 'Unidad', 'No perecedero', 'pieza', 0.00, NULL, NULL, 25.00, 100.00, 125.00, NULL, NULL),
(40, 1, 'Producto sin Stock', 'NO-STOCK-001', '2026-03-16 10:53:52', 'Unidad', 'Perecedero', 'unidad', 0.00, NULL, NULL, 20.00, 80.00, 96.00, NULL, NULL),
(41, 1, 'Producto Stock Cero', 'STOCK-003', '2026-03-16 10:55:30', 'Unidad', 'No perecedero', 'pieza', 0.00, NULL, NULL, 25.00, 100.00, 125.00, NULL, NULL),
(43, 1, 'Producto Final Test', 'FINAL-TEST-001', '2026-03-16 11:06:45', 'Unidad', 'No perecedero', 'pieza', 10.00, 500.00, NULL, 30.00, 200.00, 260.00, 8.00, 24.00),
(44, 1, 'Producto README Test', 'README-TEST', '2026-03-16 11:13:20', 'Unidad', 'No perecedero', 'pieza', 0.00, NULL, NULL, 30.00, 150.00, 195.00, NULL, NULL),
(45, 1, 'microfon', '0987', '2026-03-16 11:56:31', 'Pieza', 'Imperecedero', '0', 2.00, 30.00, 1, 40.00, 300.00, 420.00, 0.00, 0.00),
(46, 1, 'Reloj Rolex', 'r-554', '2026-03-16 12:03:15', 'Pieza', 'Imperecedero', '0', 3.00, 10.00, 1, 10.00, 20000.00, 22000.00, 0.00, 0.00),
(47, 1, 'Test Simple', 'SIMPLE-001', '2026-03-16 12:44:49', 'Unidad', 'No perecedero', 'pieza', 0.00, NULL, NULL, 20.00, 100.00, 120.00, NULL, NULL),
(48, 1, 'Producto Categorias Array', 'CAT-ARRAY-001', '2026-03-16 12:44:57', 'Unidad', 'No perecedero', 'pieza', 0.00, NULL, NULL, 25.00, 100.00, 125.00, NULL, NULL),
(49, 1, 'Producto Completo Test', 'COMPLETE-001', '2026-03-16 12:45:04', 'Unidad', 'No perecedero', 'pieza', 0.00, NULL, NULL, 30.00, 200.00, 260.00, NULL, NULL),
(51, 1, 'Producto Duplicados Categorias', 'DUP-CAT-001', '2026-03-16 12:45:34', 'Unidad', 'No perecedero', 'pieza', 0.00, NULL, NULL, 25.00, 100.00, 125.00, NULL, NULL),
(53, 1, 'Producto Array Vacío', 'EMPTY-ARRAY-001', '2026-03-16 12:46:06', 'Unidad', 'No perecedero', 'pieza', 0.00, NULL, NULL, 25.00, 100.00, 125.00, NULL, NULL),
(54, 1, 'Producto Compatibilidad', 'COMPAT-001', '2026-03-16 12:46:14', 'Unidad', 'No perecedero', 'pieza', 0.00, NULL, NULL, 20.00, 80.00, 96.00, NULL, NULL),
(55, 1, 'Jarro', '0123', '2026-03-16 12:49:35', 'Pieza', 'Imperecedero', 'Pieza', 3.00, 20.00, 1, 8.00, 78.00, 84.24, 0.00, 0.00),
(56, 1, 'lapices', '457', '2026-03-16 12:54:36', 'Pieza,Paquete', 'Imperecedero', 'Pieza', 20.00, 50.00, 1, 10.00, 10.00, 11.00, 0.00, 0.00),
(57, 1, 'galletas Canelitas', '4545', '2026-03-18 11:23:52', 'Pieza', 'comestible', 'Pieza', 2.00, 20.00, 1, 10.00, 36.00, 39.60, 0.00, 0.00),
(58, 1, 'Producto Test Stock', 'TEST-STOCK-001', '2026-03-18 14:51:25', 'Unidad', 'No perecedero', 'pieza', 0.00, NULL, NULL, 20.00, 100.00, 120.00, NULL, NULL),
(59, 1, 'Producto Con Stock', 'TEST-STOCK-002', '2026-03-18 14:51:45', 'Unidad', 'No perecedero', 'pieza', 0.00, NULL, NULL, 25.00, 80.00, 100.00, NULL, NULL),
(60, 1, 'chaleco H', '234', '2026-03-18 15:48:02', 'Pieza', 'Imperecedero', 'Pieza', 5.00, 15.00, 1, 8.00, 350.00, 378.00, 0.00, 0.00),
(61, 1, 'cigarro malvoro', 'SGKkkk', '2026-04-02 18:37:05', 'Pieza', 'comestible', 'Pieza', 10.00, 60.00, 1, 10.00, 15.00, 16.50, 0.00, 0.00),
(62, 1, 'Producto con Sobrecostes', 'PROD-SOB-001', '2026-04-02 23:32:19', 'Unidad', 'Perecedero', 'pieza', 0.00, NULL, NULL, 30.00, 100.00, 130.00, NULL, NULL),
(64, 1, 'Producto Sin Sobrecostes', 'PROD-SIN-001', '2026-04-02 23:32:48', 'Unidad', 'Perecedero', 'pieza', 0.00, NULL, NULL, 25.00, 80.00, 100.00, NULL, NULL),
(65, 1, 'Producto Array Vacío', 'PROD-ARR-001', '2026-04-02 23:32:57', 'Unidad', 'Perecedero', 'pieza', 0.00, NULL, NULL, 20.00, 50.00, 60.00, NULL, NULL),
(66, 1, 'Producto Duplicados', 'PROD-DUP-001', '2026-04-02 23:33:06', 'Unidad', 'Perecedero', 'pieza', 0.00, NULL, NULL, 30.00, 100.00, 130.00, NULL, NULL),
(67, 1, 'llave Inglesa', '90877', '2026-04-03 00:22:57', 'Pieza', 'Imperecedero', 'Pieza', 5.00, 8.00, 1, 5.00, 78.00, 82.03, 0.00, 0.00),
(68, 1, 'salchichas', '67854h', '2026-04-09 20:52:25', 'Fraccion', 'comestible', 'Kilo', 2.00, 10.00, 1, 20.00, 30.00, 41.76, 0.00, 0.00),
(69, 1, 'Masa de Maiz', '567', '2026-04-09 22:38:48', 'Fraccion', 'comestible', 'Kilo', 0.00, 0.00, 1, 10.00, 0.03, 0.03, 0.00, 0.00),
(70, 1, 'Producto Test Imagen', 'TEST-IMG-001', '2026-04-13 09:28:31', 'Unidad', 'Perecedero', 'unidad', 0.00, NULL, NULL, 25.00, 100.00, 125.00, NULL, NULL),
(71, 1, 'Producto Multipart Sin Imagen', 'MULTI-NOIMG-001', '2026-04-13 09:29:07', 'Unidad', 'Perecedero', 'unidad', 0.00, NULL, NULL, 25.00, 100.00, 125.00, NULL, NULL),
(72, 1, 'shampoo', '0954095', '2026-04-13 10:16:12', 'Pieza', 'comestible', 'Pieza', 4.00, 10.00, 1, 15.00, 33.00, 44.02, 0.00, 0.00),
(73, 1, 'botella', '77749', '2026-04-13 10:20:34', 'Pieza', 'comestible', 'Pieza', 5.00, 15.00, 1, 12.00, 66.00, 93.14, 0.00, 0.00),
(74, 1, 'espejo', '888', '2026-04-13 10:26:54', 'Pieza', 'comestible', 'Pieza', 3.00, 10.00, 1, 8.00, 34.00, 42.60, 0.00, 0.00),
(75, 1, 'jhhkvjdfkdj vd', '6677878', '2026-04-13 11:17:40', 'prefe', 'dfdfd', 'kkk', 0.00, NULL, NULL, 30.00, 34.00, 55.00, NULL, NULL),
(76, 1, 'lkdlls', '6666', '2026-04-13 11:19:41', 'Pieza', 'Imperecedero', 'Pieza', -42.00, 54.00, 1, 4.00, 44.00, 34.32, 0.00, 0.00),
(78, 1, 'PRoducto HH', '098765G', '2026-04-13 11:29:42', 'Pieza', 'Perecedero', 'metro', 10.00, 36.00, NULL, 10.00, 50.00, 55.00, NULL, NULL),
(79, 1, 'cama king', 'hhh4456', '2026-04-13 11:31:32', 'Pieza', 'Imperecedero', 'Pieza', 2.00, 25.00, 1, 23.00, 300.00, 369.00, 0.00, 0.00),
(80, 1, 'Producto Con Imagen Real', 'IMG-REAL-001', '2026-04-13 12:38:30', 'Unidad', 'Perecedero', 'unidad', 0.00, NULL, NULL, 25.00, 100.00, 125.00, NULL, NULL),
(81, 1, 'Pepsi 355 ml', 'hhjj9', '2026-04-13 18:14:43', 'Pieza', 'Imperecedero', 'Pieza', 10.00, 50.00, 1, 20.00, 16.00, 22.27, 0.00, 0.00),
(82, 1, 'VOHE', '87650', '2026-04-23 21:43:19', 'Pieza', 'Imperecedero', 'Pieza', 3.00, 10.00, 1, 12.00, 3400.00, 4417.28, 0.00, 0.00),
(83, 1, 'cera hombre', '7501846501100', '2026-04-29 20:31:22', 'Pieza', 'Imperecedero', 'Pieza', 10.00, 15.00, 1, 40.00, 30.00, 48.72, 0.00, 0.00),
(84, 2, 'pepsi', '30003', '2026-05-25 18:45:24', 'Pieza', 'comestible', 'Pieza', 10.00, 30.00, 1, 10.00, 40.00, 44.00, 0.00, 0.00),
(85, 4, 'Ropero Dos Puertas', '9876364', '2026-06-08 17:20:20', 'Pieza', 'Imperecedero', 'Pieza', 1.00, 5.00, 1, 10.00, 3500.00, 4466.00, 0.00, 0.00),
(86, 1, 'Enchiladas', 'em77890', '2026-06-10 20:55:38', 'Pieza', 'comestible', 'Pieza', 10.00, 20.00, 1, 15.00, 50.00, 57.50, 0.00, 0.00),
(87, 1, 'queso rallado', 'QER99', '2026-06-10 21:40:55', 'fraccion', 'comestible', 'Kilo', 5.00, 10.00, 1, 5.00, 80.00, 84.00, 0.00, 0.00),
(88, 5, 'jabon', '2705', '2026-06-14 15:35:48', 'Pieza', 'comestible', 'Pieza', 10.00, 23.00, 1, 15.00, 20.00, 26.68, 0.00, 0.00),
(89, 1, 'huevo', '1999', '2026-06-14 16:05:27', 'Fraccion', 'comestible', 'Gramo', 10.00, 40.00, 1, 5.00, 20.00, 20.79, 0.00, 0.00),
(90, 1, 'talco Grande', '7506495001353', '2026-07-06 19:13:10', 'Pieza', 'comestible', 'Pieza', 5.00, 10.00, 1, 10.00, 89.00, 113.56, 0.00, 0.00),
(91, 1, 'cable coaxial', 'ckp', '2026-07-09 21:20:46', 'Fraccion', 'Imperecedero', 'Metro', 5.00, 20.00, 1, 10.00, 40.00, 44.00, 0.00, 0.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_categorias`
--

CREATE TABLE `productos_categorias` (
  `id_registro` int(11) NOT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `id_categoria` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Relación M:N productos ↔ categorías';

--
-- Volcado de datos para la tabla `productos_categorias`
--

INSERT INTO `productos_categorias` (`id_registro`, `id_producto`, `id_categoria`) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 3, 1),
(4, 4, 2),
(5, 5, 2),
(6, 6, 3),
(7, 7, 3),
(8, 8, 4),
(9, 9, 4),
(10, 10, 4),
(11, 11, 5),
(12, 12, 5),
(13, 13, 6),
(14, 14, 6),
(15, 15, 7),
(16, 24, 11),
(17, 48, 1),
(18, 48, 4),
(19, 49, 1),
(20, 49, 4),
(21, 49, 8),
(23, 51, 1),
(24, 51, 4),
(25, 51, 8),
(26, 55, 10),
(27, 55, 11),
(28, 56, 10),
(29, 56, 11),
(30, 57, 10),
(31, 60, 10),
(32, 61, 4),
(33, 61, 10),
(34, 62, 1),
(35, 67, 10),
(36, 68, 2),
(62, 69, 3),
(38, 71, 1),
(39, 71, 2),
(40, 72, 7),
(41, 73, 4),
(42, 74, 11),
(43, 76, 10),
(50, 78, 10),
(51, 78, 14),
(52, 78, 16),
(54, 79, 11),
(45, 81, 4),
(46, 82, 21),
(47, 83, 7),
(48, 84, 22),
(55, 85, 25),
(56, 86, 3),
(58, 87, 1),
(59, 88, 26),
(60, 89, 10),
(61, 90, 7),
(63, 91, 10);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_descuentos_sobrecostes`
--

CREATE TABLE `productos_descuentos_sobrecostes` (
  `id_registro` int(11) NOT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `id_sobrecoste` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Relación M:N productos ↔ sobrecostes/descuentos';

--
-- Volcado de datos para la tabla `productos_descuentos_sobrecostes`
--

INSERT INTO `productos_descuentos_sobrecostes` (`id_registro`, `id_producto`, `id_sobrecoste`) VALUES
(1, 1, 1),
(2, 2, 1),
(3, 4, 4),
(4, 5, 4),
(5, 8, 1),
(6, 9, 1),
(7, 13, 2),
(8, 14, 2),
(9, 15, 1),
(10, 19, 4),
(11, 62, 1),
(12, 62, 2),
(13, 62, 3),
(14, 66, 1),
(15, 66, 2),
(16, 66, 3),
(17, 67, 6),
(18, 68, 6),
(37, 69, 6),
(20, 72, 6),
(21, 73, 7),
(22, 74, 6),
(23, 76, 9),
(28, 78, 6),
(29, 78, 9),
(30, 79, 6),
(25, 81, 6),
(26, 82, 6),
(27, 83, 6),
(31, 85, 13),
(33, 87, 6),
(34, 88, 14),
(35, 89, 11),
(36, 90, 6);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_en_lote`
--

CREATE TABLE `productos_en_lote` (
  `id_registro` int(11) NOT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `id_lote` int(11) NOT NULL,
  `unidades_ingresadas` decimal(10,2) NOT NULL COMMENT 'Cantidad de unidades recibidas',
  `precio_compra_unidad` decimal(12,2) NOT NULL COMMENT 'Costo de compra por unidad',
  `precio_total_compra` decimal(14,2) NOT NULL DEFAULT 0.00 COMMENT 'Precio total de compra (unidades × precio_compra_unidad)',
  `fecha_caducidad` date DEFAULT NULL COMMENT 'Fecha de vencimiento en este lote',
  `stock_productos` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Stock actual de unidades de este lote',
  `fecha_ingreso` date NOT NULL DEFAULT curdate() COMMENT 'Fecha de ingreso de este lote'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Detalle de productos por lote';

--
-- Volcado de datos para la tabla `productos_en_lote`
--

INSERT INTO `productos_en_lote` (`id_registro`, `id_producto`, `id_lote`, `unidades_ingresadas`, `precio_compra_unidad`, `precio_total_compra`, `fecha_caducidad`, `stock_productos`, `fecha_ingreso`) VALUES
(1, 1, 1, 150.00, 16.00, 0.00, '2026-03-15', 12.00, '2026-06-20'),
(2, 2, 1, 80.00, 25.00, 0.00, '2026-03-10', 0.00, '2026-06-20'),
(3, 3, 1, 50.00, 32.00, 0.00, '2026-04-01', 0.00, '2026-06-20'),
(4, 4, 2, 100.00, 62.00, 0.00, '2026-02-28', 0.00, '2026-06-20'),
(5, 5, 2, 90.00, 30.00, 0.00, '2026-03-20', 0.00, '2026-06-20'),
(6, 9, 4, 200.00, 10.50, 0.00, '2027-06-30', 0.00, '2026-06-20'),
(7, 10, 4, 180.00, 9.00, 0.00, '2027-12-31', 0.00, '2026-06-20'),
(8, 13, 5, 80.00, 42.00, 0.00, '2028-01-01', 0.00, '2026-06-20'),
(9, 14, 5, 60.00, 32.00, 0.00, '2028-06-01', 0.00, '2026-06-20'),
(10, 20, 3, 300.00, 19.00, 0.00, '2028-01-01', 0.00, '2026-06-20'),
(11, 1, 7, 10.00, 50.25, 502.50, '2025-12-31', 0.00, '2026-06-20'),
(12, 2, 7, 5.00, 100.00, 500.00, NULL, 0.00, '2026-06-20'),
(13, 1, 8, 12.00, 48.25, 579.00, '2025-08-15', 0.00, '2026-06-20'),
(14, 2, 8, 6.00, 92.50, 555.00, NULL, 0.00, '2026-06-20'),
(15, 37, 9, 15.00, 330.00, 4950.00, '2026-03-17', 0.00, '2026-06-20'),
(16, 38, 9, 5.00, 20.00, 100.00, '2026-03-17', 0.00, '2026-06-20'),
(17, 35, 10, 20.00, 18.00, 360.00, '2026-04-30', 0.00, '2026-06-20'),
(18, 28, 11, 36.00, 14000.00, 504000.00, NULL, 0.00, '2026-06-20'),
(19, 32, 12, 50.00, 14000.00, 700000.00, '2026-03-28', 0.00, '2026-06-20'),
(20, 68, 13, 20.70, 30.00, 621.00, '2026-04-09', 0.00, '2026-06-20'),
(21, 81, 14, 50.00, 25.00, 1250.00, NULL, 10.00, '2026-06-20'),
(22, 81, 15, 20.00, 30.00, 600.00, '2026-04-17', 0.00, '2026-06-20'),
(23, 9, 15, 60.00, 22.00, 1320.00, '2026-04-17', 0.00, '2026-06-20'),
(24, 73, 16, 45.00, 30.00, 1350.00, '2026-04-17', 0.00, '2026-06-20'),
(25, 81, 16, 30.00, 50.00, 1500.00, NULL, 0.00, '2026-06-20'),
(26, 83, 17, 20.00, 35.00, 700.00, '2026-04-29', 0.00, '2026-06-20'),
(27, 60, 18, 20.00, 57.00, 1140.00, '2026-05-16', 0.00, '2026-06-20'),
(28, 60, 18, 30.00, 45.00, 1350.00, '2026-05-16', 0.00, '2026-06-20'),
(29, 68, 19, 46.80, 25.00, 1170.00, '2026-05-21', 0.00, '2026-06-20'),
(30, 5, 21, 100.00, 15.50, 1550.00, '2026-06-30', 0.00, '2026-06-20'),
(31, 6, 21, 50.00, 25.00, 1250.00, NULL, 0.00, '2026-06-20'),
(32, 12, 22, 20.00, 12.00, 240.00, '2026-06-06', 0.00, '2026-06-20'),
(33, 85, 23, 6.00, 2500.00, 15000.00, '2026-06-08', 0.00, '2026-06-20'),
(34, 87, 24, 35.70, 20.00, 714.00, '2026-06-20', 0.00, '2026-06-20'),
(35, 18, 25, 1.00, 30.00, 30.00, '2026-06-25', 0.00, '2026-06-20'),
(36, 88, 26, 10.00, 15.00, 150.00, '2026-06-15', 0.00, '2026-06-20'),
(37, 88, 27, 80.00, 23.00, 1840.00, NULL, 0.00, '2026-06-20'),
(39, 61, 28, 30.00, 10.00, 300.00, '2026-06-22', 9.00, '2026-06-22'),
(40, 79, 29, 30.00, 1800.00, 54000.00, '2026-06-22', 0.00, '2026-06-22'),
(41, 79, 30, 10.00, 20.00, 200.00, '2026-06-30', 10.00, '2026-06-20'),
(42, 79, 31, 7.00, 20.00, 140.00, '2026-06-25', 9.00, '2026-06-22'),
(43, 89, 32, 100.00, 5.00, 500.00, '2026-06-30', 100.00, '2026-06-22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_imagen`
--

CREATE TABLE `productos_imagen` (
  `id_producto` int(11) NOT NULL COMMENT 'PK y FK del producto al que pertenece la imagen',
  `imagen` longblob NOT NULL COMMENT 'Imagen del producto almacenada en binario'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Imagen asociada a cada producto';

--
-- Volcado de datos para la tabla `productos_imagen`
--

INSERT INTO `productos_imagen` (`id_producto`, `imagen`) VALUES
(56, 0xffd8ffe1004e4578696600004d4d002a000000080003011a00050000000100000032011b0005000000010000003a01280003000000010002000000000000000afc8000002710000afc800000271000000000ffed004050686f746f73686f7020332e30003842494d0406000000000007ffff0101000101003842494d042500000000001000000000000000000000000000000000ffe20c584943435f50524f46494c4500010100000c484c696e6f021000006d6e74725247422058595a2007ce00020009000600310000616373704d5346540000000049454320735247420000000000000000000000000000f6d6000100000000d32d4850202000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001163707274000001500000003364657363000001840000006c77747074000001f000000014626b707400000204000000147258595a00000218000000146758595a0000022c000000146258595a0000024000000014646d6e640000025400000070646d6464000002c400000088767565640000034c0000008676696577000003d4000000246c756d69000003f8000000146d6561730000040c0000002474656368000004300000000c725452430000043c0000080c675452430000043c0000080c625452430000043c0000080c7465787400000000436f70797269676874202863292031393938204865776c6574742d5061636b61726420436f6d70616e790000646573630000000000000012735247422049454336313936362d322e31000000000000000000000012735247422049454336313936362d322e31000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000058595a20000000000000f35100010000000116cc58595a200000000000000000000000000000000058595a200000000000006fa2000038f50000039058595a2000000000000062990000b785000018da58595a2000000000000024a000000f840000b6cf64657363000000000000001649454320687474703a2f2f7777772e6965632e636800000000000000000000001649454320687474703a2f2f7777772e6965632e63680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064657363000000000000002e4945432036313936362d322e312044656661756c742052474220636f6c6f7572207370616365202d207352474200000000000000000000002e4945432036313936362d322e312044656661756c742052474220636f6c6f7572207370616365202d20735247420000000000000000000000000000000000000000000064657363000000000000002c5265666572656e63652056696577696e6720436f6e646974696f6e20696e2049454336313936362d322e3100000000000000000000002c5265666572656e63652056696577696e6720436f6e646974696f6e20696e2049454336313936362d322e31000000000000000000000000000000000000000000000000000076696577000000000013a4fe00145f2e0010cf140003edcc0004130b00035c9e0000000158595a2000000000004c09560050000000571fe76d6561730000000000000001000000000000000000000000000000000000028f0000000273696720000000004352542063757276000000000000040000000005000a000f00140019001e00230028002d00320037003b00400045004a004f00540059005e00630068006d00720077007c00810086008b00900095009a009f00a400a900ae00b200b700bc00c100c600cb00d000d500db00e000e500eb00f000f600fb01010107010d01130119011f0125012b01320138013e0145014c0152015901600167016e0175017c0183018b0192019a01a101a901b101b901c101c901d101d901e101e901f201fa0203020c0214021d0226022f02380241024b0254025d02670271027a0284028e029802a202ac02b602c102cb02d502e002eb02f50300030b03160321032d03380343034f035a03660372037e038a039603a203ae03ba03c703d303e003ec03f9040604130420042d043b0448045504630471047e048c049a04a804b604c404d304e104f004fe050d051c052b053a05490558056705770586059605a605b505c505d505e505f6060606160627063706480659066a067b068c069d06af06c006d106e306f507070719072b073d074f076107740786079907ac07bf07d207e507f8080b081f08320846085a086e0882089608aa08be08d208e708fb09100925093a094f09640979098f09a409ba09cf09e509fb0a110a270a3d0a540a6a0a810a980aae0ac50adc0af30b0b0b220b390b510b690b800b980bb00bc80be10bf90c120c2a0c430c5c0c750c8e0ca70cc00cd90cf30d0d0d260d400d5a0d740d8e0da90dc30dde0df80e130e2e0e490e640e7f0e9b0eb60ed20eee0f090f250f410f5e0f7a0f960fb30fcf0fec1009102610431061107e109b10b910d710f511131131114f116d118c11aa11c911e81207122612451264128412a312c312e31303132313431363138313a413c513e5140614271449146a148b14ad14ce14f01512153415561578159b15bd15e0160316261649166c168f16b216d616fa171d17411765178917ae17d217f7181b18401865188a18af18d518fa19201945196b199119b719dd1a041a2a1a511a771a9e1ac51aec1b141b3b1b631b8a1bb21bda1c021c2a1c521c7b1ca31ccc1cf51d1e1d471d701d991dc31dec1e161e401e6a1e941ebe1ee91f131f3e1f691f941fbf1fea20152041206c209820c420f0211c2148217521a121ce21fb22272255228222af22dd230a23382366239423c223f0241f244d247c24ab24da250925382568259725c725f726272657268726b726e827182749277a27ab27dc280d283f287128a228d429062938296b299d29d02a022a352a682a9b2acf2b022b362b692b9d2bd12c052c392c6e2ca22cd72d0c2d412d762dab2de12e162e4c2e822eb72eee2f242f5a2f912fc72ffe3035306c30a430db3112314a318231ba31f2322a3263329b32d4330d3346337f33b833f1342b3465349e34d83513354d358735c235fd3637367236ae36e937243760379c37d738143850388c38c839053942397f39bc39f93a363a743ab23aef3b2d3b6b3baa3be83c273c653ca43ce33d223d613da13de03e203e603ea03ee03f213f613fa23fe24023406440a640e74129416a41ac41ee4230427242b542f7433a437d43c044034447448a44ce45124555459a45de4622466746ab46f04735477b47c04805484b489148d7491d496349a949f04a374a7d4ac44b0c4b534b9a4be24c2a4c724cba4d024d4a4d934ddc4e254e6e4eb74f004f494f934fdd5027507150bb51065150519b51e65231527c52c75313535f53aa53f65442548f54db5528557555c2560f565c56a956f75744579257e0582f587d58cb591a596959b85a075a565aa65af55b455b955be55c355c865cd65d275d785dc95e1a5e6c5ebd5f0f5f615fb36005605760aa60fc614f61a261f56249629c62f06343639763eb6440649464e9653d659265e7663d669266e8673d679367e9683f689668ec6943699a69f16a486a9f6af76b4f6ba76bff6c576caf6d086d606db96e126e6b6ec46f1e6f786fd1702b708670e0713a719571f0724b72a67301735d73b87414747074cc7528758575e1763e769b76f8775677b37811786e78cc792a798979e77a467aa57b047b637bc27c217c817ce17d417da17e017e627ec27f237f847fe5804780a8810a816b81cd8230829282f4835783ba841d848084e3854785ab860e867286d7873b879f8804886988ce8933899989fe8a648aca8b308b968bfc8c638cca8d318d988dff8e668ece8f368f9e9006906e90d6913f91a89211927a92e3934d93b69420948a94f4955f95c99634969f970a977597e0984c98b89924999099fc9a689ad59b429baf9c1c9c899cf79d649dd29e409eae9f1d9f8b9ffaa069a0d8a147a1b6a226a296a306a376a3e6a456a4c7a538a5a9a61aa68ba6fda76ea7e0a852a8c4a937a9a9aa1caa8fab02ab75abe9ac5cacd0ad44adb8ae2daea1af16af8bb000b075b0eab160b1d6b24bb2c2b338b3aeb425b49cb513b58ab601b679b6f0b768b7e0b859b8d1b94ab9c2ba3bbab5bb2ebba7bc21bc9bbd15bd8fbe0abe84beffbf7abff5c070c0ecc167c1e3c25fc2dbc358c3d4c451c4cec54bc5c8c646c6c3c741c7bfc83dc8bcc93ac9b9ca38cab7cb36cbb6cc35ccb5cd35cdb5ce36ceb6cf37cfb8d039d0bad13cd1bed23fd2c1d344d3c6d449d4cbd54ed5d1d655d6d8d75cd7e0d864d8e8d96cd9f1da76dafbdb80dc05dc8add10dd96de1cdea2df29dfafe036e0bde144e1cce253e2dbe363e3ebe473e4fce584e60de696e71fe7a9e832e8bce946e9d0ea5beae5eb70ebfbec86ed11ed9cee28eeb4ef40efccf058f0e5f172f1fff28cf319f3a7f434f4c2f550f5def66df6fbf78af819f8a8f938f9c7fa57fae7fb77fc07fc98fd29fdbafe4bfedcff6dffffffee002141646f62650064800000000103001003020306000000000000000000000000ffdb008400120e0e0e100e151010151e1311131e231a15151a2322171717171722110c0c0c0c0c0c110c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c011413131619161b17171b140e0e0e14140e0e0e0e14110c0c0c0c0c11110c0c0c0c0c0c110c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0c0cffc20011080200020003012200021101031101ffc400cd000100030101010000000000000000000000010203040506010101010101000000000000000000000000010203041000020201020504010500020300000000000102031131045012323305102040132130704122148090233415110002010103070707090605050000000001020300117112105021b1221304203141322333433051814252728261916292537383a314a1a2b2c2639390e2b32434f0d2c3445412000103030203050900000000000000000100401110213120507051026080417192f06191a1c112a2b2c2ffda000c03010102110311000000fa81d3980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000209404c0944800000000000000000000000000000000000000000088b4b4aebe74bdb3cbd06835242000000000000000000000000000000000000000014a5f2ceb6f27d3f373abf7f9fe818f57374eb2989d64000000000000000000000000000000000000000e2f2f6f7be5f5745393d16a797bfa1acbc5f4be5eb87a4e0eac35190000000000000000000000000000000000003cbf43e4fa27aad7ef98e5b606fa736874ebcba9dfbf9bd9cb57cba299bb7479be86658640000000000000000000000000000000000799e37ade77a26d9b2dce78ada5bdf3d0beb86b66fae1a9e85b937e1b8e9c758e81880000000000000000000000000000000000793c1dfc1e894caf96985a2c5b4a5c699decdf5c7536eae2db1aead31db95e81880000000000000000000000000000000000793e7fa1e7fa2659e99699cc49a5ab617a5eb5d72d92f7a692efd1c9d7c6f48e600000000000000000000000000000000003c9f3bd1f3bd133cb5cb4ce624d2d5b0bd2e9b6b96b57d33d25bf671f672bd23900000000000000000000000000000000000f27cef47cef44cb3d72d33e9e6e98d279ba4c2f4d34d75cb54bde9796fdbc7d9caf48e400000000000000000000000000000000003c9f3bd1f37d133cf4a6997473f446a171bd7b6ccb5db12f7a5cd3b38bb795e91c80000000000000000000000000000000000793e6fa5e6fa2674bd34cbab97aa31ea8930f47cef40e8e5f43cf96f7a5f534ece2ede57a47200000000000000000000000000000000001e4f9be979be899d2f4d31e9e5eb8b67ae356ebe5f462fcfdbc45ef4d2addbc5dbcaf48e400000000000000000000000000000000003c8f37d2f3bd133cf4cf4c3a79bb226d4acbaf4f1f659e879fe8f9d2e97a5ecbf671f673bd23900000000000000000000000000000000000f23cdf4bcdf44a67a67a607645636ca58ede2f46ce8cbab825be99e965fb38fb39de91c80000000000000000000000000000000000791e6fa5e6fa2533d33d303b639f5be0b7f53ccf40eef3fd1f3a2fa52f65fb38fb39de91c800000000000000000000000000000014100791e6fa5e6fa2533d33d303a0d22f4cdafa9e5fab55cfa30b2f7a5e2fd7c9d7cef48e40009800000000000000250260260130250250250250240001e479be979be894cf4cf4c0dcbe3d15963d6f2764f470cf4abde978bf5f275f3bd2390000000000000000000000000000001302502503c9f37d2f33d12b9e99e986f8f544699da5aeb96bbceda67a97b56f9b6ebe5eae77a47200000000000000001130130260130260130250130260240001e4f99e9f97e8919de9a6248bd6c6bae5b59aeb96a5ef5be2dbab9ba717a47200000000000000001081281281281281281281281289130250241e4f97eaf91e8939de9a6409b56e6bae5ad9b699e8697a5f16fd5cdd5ceee399300412812000000000002a81281281281281281281281204c09448449e5f8febf93e8914bd74cd222f5b9a6d96b66ba67a97d33d316fd5cbd5ceee398000412813130000480010483340204ab0b6560ba9068c86b38c1bb11bb193665268a134665f3fc9f4fcbf4655b4694908b56e69ae7ad9ae99dcd2f4be2dfab8fab17a90e49020000000000004c04864b0a2f0523485a4684c63685c6361cf1d1073d7a20e76d5296882f38c1d11cf531e0ecf33bce88c6db975649bd2c6bae17b3a2fcf63a5cc97a7afccf5f0e8b5678590008911211211200092090002122122122ab0aac2ab0a2e28b8ce3518c6f0bcf5ea1c75ed83cfe6f62a7cd737d6b73e35f619e9f2b3f4d5af9d9fa2b9f39afd1e91e0f6fa93963ada72acca21221221221221221221221301300004c48000000000000021221221221221221221221222400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffda0008010200010500fd8e6f0731cc279f9b2f58fcc506c8d691c9139624a311c5af955c73ed9c7026497c9afa7db28e1bd3e457d3ed921e9f22be9f6b25f26be9f6b27a7c8afa46631eac9e9f22be91886f02698c9e9f22be91994c9690193d3e457d231127851c8c9e9f22be918b04b480c9e9f22be91bc0b197a470327a7c8afa46f07e732c350c6192d3e457d3e8896309e464b4f915f4fa2c8d269249325a7c8afa47ec64b4f915f4fb592d3e457d3ed64b4f915f4fb592d3e457d3ed64b4f915bfebedc163497c8d05648fb4fb51f6a3ed1d927fb1dfffda0008010300010500fd8e4b2729ca358f9b1f597ccc9932ccb3f3f2dfb531fca7ee4fe53f727f29f007c01f007ecc0d7cb7e88d05abf96fd58b57f2dfa2f45acbe5bf62d5fcb7ec44be5bf62c8fe5bf62781bcfcb7c01f007c01f007c01fbd7cac23060c1831fb1dfffda0008010100010500ff00a1d6d21ce087752856d4ce7809a7c6a6da85518a528d9cceca2bae99d33b28aed8d728c32b4e316f37d7b5ff0053aed85b8dc29a7b6536423f8dcd7fd3f0d718b573554d0dc67b7a71b8a927b7a510a69c5f45184f2b8c5b4cad8d17f90b6567fa5ab95d19a5795c77456f7b195752aa3c5b77e4a8db3b3c9eeec3ecb242e53113e8a24e3b7a08d1521422455888ee2d8955f0b38a794f20e92117270a2289a4a0a4291191190a6ca6d8c8c128e4c1b7b9cb896e2e8d14394e73aab508b7837367f54c4c5223222c4ca2de644e395969c24a70e21e6e6d6db6f1e6b1bc272fcd92e6b3226222c8b22c8b69d73538938e1ed5ff00e3e21e73a36ab15ce43908421088b22c453269f3326bfaed3a78879dedd3f8a66c93fea84217a475888a9e25aa5f98ed3a78879decc3b5227d28447d6244888ae6d15bfc6d74e21e77b31edc89e8223eb1d622108a99b4d38879decc7b7227e888fac4888422b7f9d9f4f10f3bda8f6a44fd111f44448911088ebb3e9e21e77b50ed4897a223e8889110842d767d3c43cef6a1da912f4aabaa35477512caeb75ff003122210846cf4e21e77b70ed4897a6e3b7128ecff3122210846d34e21e73b70ed4897a556d52ae3b6acb6cad56b589110842367a710f39db876a43114d30708dbb22da6318c5a52af6b5dd35e3776947f22108da74f10f39db876a43d11b8fc57128fcd28f1b09ce4eda295110889b4e9e21e73b75f6a44b48e95cabb6a5b1dc964abaeafe7c7aae4d2ddf24442226cfa78879dedd7da90f4895d5546bfa76f64446d6ba24a1b5d9ca3110889b3e9e21e77b75f6a5acb44cdc3fe9b0c3dcc748acbf170b25658edaa51d10846cfa78879de8abb3225a2d23bcb142bdfdb194b72e70af5d9c6b71dbdd47d51d10b489b3e9e21e77a2becc8968b4dbff008255d8e8a672b76ee15cbf3b2faa3296e29b631d10846cfa78879dedd7d996b2d1686d67b892dc4288590d765b9b76f28eeea8d967f9842226cfa78879de8afb3225a236fb4aa55d95ee2c8cf6d38421aed63752febdff00d71d10889b3e9e21e77a2beccb59688c146deedc4a75515421aed77bb969db44e11d10889b3e9e21e77a2beccb59688dbd14caaa7717dbbb9772a8b94eb71ab717535d118fe12111367d3c43cef457d9912d3f82adfd8a564289461ad5e49416d141591d10889b4e9e21e77a2becc8968b4ae5b250e5f1ea89cb66e10d765b4fb0bf6bf48b44211b4e9f999fd1c99fd2f3bd15f6644b45e8ff00f4110d765bce477eebed23a2108da74f0a5eef39d15f6644b4fe216ede30ff005d0eb95b44a10d624488842d369d3c297b3264f39d15f65eb2d3f8b610ae9dba842ae65b9a624488842169b4e9e21e73a2becc8968b4e58ee6abe508d55355eda0448888885a6d3a78879ce8afb2f59f4ff021102244447442369d3c43ce7455d964fa7d108811224488846d3a78879ce8abb4c9f4fa2110224444442d36bd3c297bbcdf443f106c9f4fa211022444444236ba710f35db8f493e9f44220448884211b5e9f9393264c99f4c993264c9933fa7e6ba23d24b4435e8881122222211b5d3e464c993264c993264c993264c993264c993267d3264f35d11e964b45ea881122210846d7a7e7e4c99398e639ce739cfb0e739d1ce732398e6398e63cbbcc23a31e8bd51122444211936aff19f918f6e3d31e8f3eaf27e4cb1b673339d9f6315a7da7da7da3b4f27666319ac6531fae04889122d09a1491ce399b19652627e99f8b83060c18394e5394e5394e4390e43eb1d63a8750ea1d4c75b3919cac6a43e637754adaf99a6a6299cc8c991314852148e739cfb110e7b25b6a3e9ad7e963f5b060c183060c183060c18394e5394e53951c87d68fad0ea1d43a47492a0bb650b4b3c65912546e20394a27db115a856a15a8fb50ae443ec995ecb75614f8b895d30ae2a260c183060c705c183060e53911c8875a3e947d311edaa63d86d58fc5ec99ffc9d88bc56c48f8ed9a23b5a222ae285130638960c183060c183060c1831ff00377fffda0008010202063f00e07e161f07fc95e3a963a7e0b03d2ad1d2ee4f8699149723601aa5172359723601597a2b79575632ec502b5d147dbf7762b089599f4ff0ec5312b143f57634dbf1eafbba1d8d263e742e456c08575342e4570a0a8142e45029f7e82e46c03601b00d83cb5c78b9b2e6b0b0b0b0b979703bffda0008010302063f00e27e567b9fe683b3f650fb3ddc7fffda0008010101063f00ff0001dd3a2b4b0ad2ebf3d68707d35d61f3d68cf448d1a39eb6348f3f3f4fb54a4f36f509f7157b4fdfa8d645d38640415b74b3336dd2320d0260c4d966ce1c18e901e70a4106c3b58f127e5d5ac2c6e823467a7c3616b0d80f352f55059cc016ada90fa02ad6818af23f956b4ecfa40fe5aef48f896ad33ec820b0b5798502398f367965270da0ed0e8a1bc9198de47f02d73137e235b22cf87fcd5b43f77fcd5a53f728360d2a6d1b27a281f3e79003b4647332f3d3ef38a96c04800361e9aff9335c5aac13c84596e96ad1349f58d68e2251f11a1feea460480416b79cd60049f958da4e77283b4947aa3997ef1ebafbb5f3268fdfab4bb1f49ab798d74fcf56b0b4fcb5a14568515a17f655a0b7cf5a4e21e6356755bcc7f973a7e9e1364a46db0f501f67fab562e927feb1355a749fd944f3582ade4e13a1ba3cc7269e7e83e7abab03f58731f3e72799b9905b679cfa8b45db69dcda7e526ace9e93f2e4083d6d26e1cbc2dd61d3e7192de91408e71a45061d2338a463c47d3728c556f42ebcac7a3987a39608d0473503fb3268e63cd44798ebce307bcdaab17b47564b7cde448e8356f455d4f78ce309f95b552dd90dde488abc535e338c57b6aa5b86437792b0e91429efce315edaa96e1e545d4f7e718af6d54b70f2be834f78d59c62bdb552dc3c81e53de356718af6d54bee8f20794f78d59c62bdb5527ba391bf9c16524ac5129c26565ef5de5f0b8687f324eceacfd34187cd85adfef6f3795bf86d096e178d8e26898f53b4f1609bc293f0f21e53de338c57b6aa4f7472385b3abb9167bd8a5dff00e664e26deaeec5bef634dcf907bc6718af6d549ee8e46e27b42038a3914626899bbcecfc5e1e6f123fc48eadfd54387cfb78bfb1bbde50821b7776e2776d0d2b8eaec7850c5e0c5e41ef1ab38c37b6aa4f74720cd3314854e11845af23f5b73c3ab6c7decdddc5567e99acf3ef4e3ff4f73425898bc2c70da458e8fd6dc4ebedff00ab40b0b541d22db2d1ef539866548800c0ca70b0c470ee64fbbfb4ab6c52b6121d4864367d2f52ade43de338c37b6aa4f747238551d510e21ef3b48d3ff0e4e254f57006f895d375fc792558e059e4b0598c5a807af1b7d9ef69d24e11e06604322b11131f5761ff00f1f25ef19c61bdb5525c321c82095846d1926194f52c6ef786e230f523c7da45378756ec61f6f78983ebe3a3044d8cb10d2c8342b61eea08317831f79bdf164c92acb298d2c0485b713587bc8da3fb0a61c3f169c54361b4390582d9ec3f25ef19c61bdb5525c321c826e21982b922344b31be1ef64c5276714294cfc3e20d18c4f1c984b60f5e58658bafbbf163cb2bcf8ca460688ecc4311c3bd6c5e1474d2c5c4e840490cb8641ecf5792f78ce30dedaa92ec87270c3fa2a7e7696947415707ea494324a625b640b6239360466eae35f137b44c9c0aa4f610244b7069185df769d9725ef19c61bdb5525d90dd9110a44e235c2a5d03361f671d6258e1561d2231d3b3587771a83d2a815be17c9333abc81545b1c670b1527b497f069f73c4cb8029b6190636e6f09b92f78ce30dedaa92e190e40922593fb4f2324327c712ff00b67fc9ac12f0651b9c032be91edc6d870489f7744241bb6e86de33d9f86eb91a691dd375611bab379b5b38f6bc24f168c9c36ede6009db4c135966dbc383b195f0725ef1ab38c37b6aa4b8643977088278869689fbb4feaefbff004bef7795640e5d6cdae90adeb471cdb1fa88ff00adbbc8db940f2480016ae322ceb615fa756cdc1aa49a74adb1b0b7671223d2fe9c328b0e20e6d36fab870f21ef19c61bdb5525d90dd904d2ca9a7ab00916390fdfcb27fc78ff003ab77bc823846910a48a13de7f5e793fab3d162f1b01d0aeacdf516853c6ccdc249205c123028341ee5e5f0925fb4a238b2b270f612642cac50f86f04abda63c74390f78ce30dedaa92ec872e18233211cf6730f7e46ecd28a993793735918ec90fadbd9dfbdfc0a14cf3712c225b0302a25c45fa91a46f4cd02c52b853894a9864b2cda7dd2f63c460a1c87bc67186f6d54976437640f1afeab88f5b872dbbc1f83df71df8325411c870aa4a964206ed136bff9d70fe67694fef36ba551cec401f11c35bbe1314f8c98da39146192cf75bdb5fc3a2f1c09bd41b41642fbab76779b8f8b92f78ce30dedaa92ec86ec975234ea389dd9054be89170ed2e0e2d3b5feeef69a5865d36dad0c830c8311f0a44ec788fcba1d14d22408bc538b1a707eb4bb9ea24b4267942e1b4b29b71bda1b617ed37b4390f78ce30dedaa92ec86ec83791ca5fd62aeaabf02346d4b36ee6b19ca61c69ea85931f75f4e8ee92557e82ceacbf12a46b916c1898157d2a51970f7bc3c8926c4904a9ddcdf6956116328d3602c5d8edbbbe1ece0822eee2e4bde338c17b6aa4bb21bb2a7df3ff000479052d8c4312a9b6c5d98b77936df670f0d0a787f6956da7138d3858ae161b1247347ddcd0c9e0f25af19c61bdb5525d90dd902b70eaec39dcbbae2f81362845fa55c018b81bc93ac4606fe1ab12058d8f338776b3e17d8f20f78ce30dedaa92ec86ec90003b4914c8edf458e0e1e3fa91ef2a4e25d43e02a91236943236db3ca9e26e215eeea4664549a101c346b803a5bbb95258d363b3c7bc8e4f20f78ce30dedaa92ec86ec91057449a15ddb248dbb0c80b3c12c52bf67ebeee58ea3e1e36126ecb3c8ebd4695f67b2f6e38224ddef2a57276a6b2245e9c20acbc44adf436238bc835e338c37b6aa4bb21f28f78ce30dedaa96ec8794394f78ce305edaa97d390f946bc67183de6d556643e51af19c61f79b572c7906bc67187de6d55e9f2cd78ce30fbcdaabd3e59af19c62f78eaaf4f967bc6718ef3abcbbde338ecf594da05587411ce0f95c080b379856126d63a58fcb9c39b26d2da7cfcc6bb36b7e422b4a13769ada045e2b9eb9eb9eb9eb9eb9edad9466b8575708f94ffdb56cac5be41b22b0a2851e619d39ab9ab4a03e8ad3129f4569856bb915dcad68857e6ad98d47a2b4003fc077ffd9),
(78, 0xffd8ffe000104a46494600010101006000600000fffe003b43524541544f523a2067642d6a7065672076312e3020287573696e6720494a47204a50454720763830292c207175616c697479203d2038350affdb0043000503040404030504040405050506070c08070707070f0b0b090c110f1212110f111113161c1713141a1511111821181a1d1d1f1f1f13172224221e241c1e1f1effdb0043010505050706070e08080e1e1411141e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1effc00011080200020003012200021101031101ffc4001f0000010501010101010100000000000000000102030405060708090a0bffc400b5100002010303020403050504040000017d01020300041105122131410613516107227114328191a1082342b1c11552d1f02433627282090a161718191a25262728292a3435363738393a434445464748494a535455565758595a636465666768696a737475767778797a838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae1e2e3e4e5e6e7e8e9eaf1f2f3f4f5f6f7f8f9faffc4001f0100030101010101010101010000000000000102030405060708090a0bffc400b51100020102040403040705040400010277000102031104052131061241510761711322328108144291a1b1c109233352f0156272d10a162434e125f11718191a262728292a35363738393a434445464748494a535455565758595a636465666768696a737475767778797a82838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae2e3e4e5e6e7e8e9eaf2f3f4f5f6f7f8f9faffda000c03010002110311003f00fa428a28af40f3c28a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a299400fa299450014fa651400fa2994fa0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a002a39648e3ff0059fbba65f49247632491feeff77f7ea7d2208238bfd0ff00789fdffbdfc5eb59d4a9eccd29d3f685496ead63ff0059770d412eaba547feb350b3ff00bfb5a37705ff00da2de473f27f6adbbb7fd7248be7ff00c7ab8396fb46d3f4cd3adf50b4f9fecd788e925aeef99e563f3567f58f234fab9d7c5a8e9b27fabd42193fedad49f6ab5ff9fb87fefed735a25de9579a959dc5945f226b493bbf95b7f77e56ddd5bbe1eb1d4adf4cb28e4fbe96ce8e926d6fde79f95ffc768fac7907d5cbd13a49feae9692ea0b5f37ccb88bcb9ff81e3f96962ff555d14ea7b433a94fd98fa28a28330a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2802a6afe7ff665efd9fc9927f2df6249f76aa7843fe123934cb7ff008f3b44f2fee47134956f578fed1a45c5bc92fd9f7c6ffbe8ff0082b3743d1a492da3fed0d56f2e1ffebab2ff00e82b5cf88e87461cd6d5ed752f2bfd23559bfed9c51475e61e254bb8e5fddc5f68ff00ae92aff45af44bed0f4af2bfd54d27fd74f35abcfbc4ba6a472ffa3c5e5ffdbaff00f655ce7416fc2a97527facff0047ff00b6aabffb2d76d6307eebfe435347ff006f51570be1ad293fe5e22ffc95ff00ecabbab1d2b4af2bf79a7ffe4850064f8aac7fd07cc93c4bfb84911e64f362fba2ba4fddc9147247f71fee573fe21d1b46f2a3b8fecff9e1937a7fa2b76ae82293cc8a393fbf5d18739f102d3e994fae839c28a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028ae43c67e3fd1fc372c9671ff00a7ea29ff002c63fbb17fbed5e6fa9fc42f136a1ff310fb041fdcb4f97ff1eaeca7849d4f20f687b66b1a5cfaa5ac71c7a85e583a7dc9a0fbd5f37f87b59f1c6a9737bfda1e35d7b6248e8891dd797fc55a5f6ebeb8fde49a85e49ff6d5a88bc8ff0059feadebd0c3e0234fe3b30f6854d4ff00b7e48bfe46ff00127fb925d5731ae26ab6f7de5c7e25d6244f2f7fef2eabbdf2e0ff00a6dff7f68fec6d1ae25f32e22f31ff00e9a5747d528ff2a33f693fe63cde28f59ff967afeb1ff814d5b3a641e23ff967e2ad7a3ffb7a6aeeadb43d1bfe59da435a56da369b1ffabb486b3fabd1fe55f71a7b49ff0031c8698fe2db7b98ff00e2b5d62e11e4447492eb7756afa174cd3a3d2ed7ec71cb349fedcf2ee67af378ad60ff0096769ff90ab4ada3be8ff791cb79ff007f6b8ebe1e8fd8b20f7cf41a2b89b6d7352b7ff592fda13fb925749a46b369a87eeffe3de7fee49fd2b8e74274c0d2a28a2b9c028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a002bcdfe2ef8e1f47ff008a7f4797cbd45e3ff499a3ff0097753e9fedd773e25d560d0fc3d7bac5c7dcb68f7ecfef37f0ad7cc32cf77797d25e5c7fa45d5cc9bdff00db635e86030fed3df9740a8496303dc4be5dbfef247ff3b8d74963a3411fef24fde3ff00e3b53e8f629676de5ff1ff001bff00b556e593cbaf74e723be8e38ec6493fd5ec8eb9b8a7ff96953f8aafbfd1a3b38ff00e5b7ceff00ee8ac68a4a00d98a7abf6d3d73d1bd5f8a7a00e82da7ad28aedeb9bb69eb4ada4a00edb43d4a0b8ff4793f773ff07f75eb6bcbaf3e8a4aeafc3da97da23fb3dc7faf4fe3fefad7958bc3fb3f7e27453a85bb983ccff59f7ff81ffbf59be5ff00e395b9556fa0f322f33f8d2b9e9d43499abe1ad55ee3fd0ef3fd7a7dc7fefd6ed79f6f78e58e48fefa7ce95dd58cf1de58c7711ff1c75cf5e9fda3327a28a2b9c028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00f3af8fd74f1f85acb4f8ff00e5f6f7e7ff00751735e4de1a83ed1a9f99fc10ff00e855e9ff00b417fc79685ff5f137fe835c178423f2f4cfb47fcf693f957bf80fe0a33a86acafe5c554659ff7b45f4f59b2cfff002d3fb95dc66616a73fda353b993f83ee27e14cf32abc55622ac8d4b514956e2aa1155f8a802ddb495a56d2563475a56d256a646cdb3d695b48f1cb1c91feedd3ee5635b495a315203bad32ea3bcb68e4ff00c72a7ae63439e48e5923fe07ad9f3dff00d67f057875e87b399d94e6477d07972feefee3fdcae87c2127fc4b248ffb927f3ac9be8ffd17fdcad2f067fc7ade7fd744acea7c033768a28ae3320a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2803cc3f687ff0090668d27fd349bff0041ae2743fdde876fff005cebb5fda23fe407a57fd749bff41ae2ac7fe40f6fff005cd2be8301fc146732a5f4959b7327fa349ff5ceaddcd66df7fc7b49ff005ceba06634553c751c55622a009a2abf1554b5ab740055eb5ff5b546addb56a646cdad69455936b5a56b401ada449e5dcd749feb22923ae423ad6d32ee48ff007727ef12b8b114fed1d14ea1d245fbcb6ff7e3abde0cff008f5b8ffae89595a63feea3ad5f08ff00aabdff00ae95e5d4f819a9bb45145719905145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401e5ff00b447fc80f4affae937fe835c35affc832dff00eb9a5773fb447fc80f4aff00ae937fe835c35aff00c832dffeb9a57d0603f828ce666dd551beff005557aeab36f6ba0651a922a8ea48a802edad58aaf6b562800ab76bfeb6aa55bb6ad40d2b5ad28eb36d6b5a2a0c8b51d5b8aaa4757e3acaa1a9b3a3c9feaffeb9d6ef82ff00d5deff00d74ae5f4c93f7bff006cdeba7f03ff00c7b5e7fd744ffd06bc7c47da2ce868a28af3c028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00f30fda1ffe411a57fd749bff0041ae0adbfe4116dff5cd2bbdfda1ff00e411a57fd749bff41ae0ac3fe40f6fff005ec95f4181fe0a339942eab36f6b4aeab36eaba0651a922a8ea48a802edad58aaf6b5628008aaddb7fcb5aa9155bb6ff0096b4191ab6b5a56b59b6b5a7156a05a8eafc75423abf1d6550d4b56bfeb6babf03ff00c7b5e7fd744ffd06b948ff00d6d757e07ff8f6bcff00ae89ff00a0d7978bf80b3a1a28a2bcb00a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2803cc3f687ff00904695ff005d26ff00d06b82b1ff00903d97fd7b2577bfb447fc8374affae937fe835c158ffc81ecbfebd92be8303fc14673336eaa85d5695d566dd5740ca35d069163a75be91fdb9ae4335c40f23c3616104be5b5ec89f7d9a4fe0893f56e2b9fae83c4bff20df0af97fea3fb19367fd74f325f37ff001eacaa017adbc47063cbff008443c2be47f73ecb26effbf9bf7549a958d8c9a6ff006e691e7476be679373673cbe6496521fbbf3ff001c6ffc2df8573d6b5d0f87ff00e409e25f33fd47f6726fff00ae9e7a79747b3f67ef818dff002d6addb7fcb5aa9ff2d6afdad7501a36b5a715665ad69c541916a3ab715548eadc55954352dc55d7f81bfd55effd744ae4e2aeafc17feaaf3feba257978bf80b3a1a28a2bcb00a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2803cc3f683ff00906695ff005d26ff00d06b82b1ff00903d97fd7b2577bfb41ffc83346ffae937fe835e7d63ff00207b2ffaf64afa0c0ff0519cca375542eaafdd55496ba0666d6e691a8e9d71a6ff0061eb9e7476a9279d6779045e6496523fdff93f8e27eebf88ac38eb7343d2ed64b19358d62ea6b4d2e193c94f222dd35d4dd7ca841f97fde7fbab5955034adb40b1ff0059ff0009a7873c8feffeff00ccff00bf5b3751abdf58c7a6c7a268fe77d87ccf3ae6e67f964bd9874f97f8235fe15a2db51f0963cbff008442f367f7ff00b65bceff00d03651abe9505bdb47aa6977535de97349e4ef922db35bcdd7ca947f7bff0042a54f7f7ee59951ff00adab76d505b491c7731c97117990249f3a79bb772fd6baed33c3b63abdede49a46bf6769a72469323ea52f97226f6c794ffeeff7ab5a957d9fc667c866dad69c55a917807c4d1c7e679567243e5bba5cc12ac90b63dff86b2adbf79fbca74ea42a7c12b854a65b8eadc55523ab71515065e8abacf047faabdffae89ffa0d7211575fe0bff8f6bdff00ae895e5e2fe02ce828a28af2c028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00f30fda0ffe419a37fd749bff0041af3eb1ff00903d97fd7b257a0fed07ff0020cd1bfeba4dff00a0d79f699ff207b2ff00ae695f4181fe0a339946eaaa49feaaaddd554b9ff5525740ccd8eba4f12feef4df0adbc7fea1345f3d3feba4924865fe55cddaff00abae8f4d9ec754d223d0f54ba86c27b291df4dbf93fd4ed7fbf04d8fbabbbe657fe1acaa7d915332ad6ba4f0ff00ef343f12dbc9fea3ec4937fdb449d3cbff00d0aa38bc1de20ff59ff12df23fe7e7fb520f27fefadd526a53d8e9fa449a1e9775f6b79a449afef23f9639767dc862cffcb35fbdbbf89a8752353e00fe198d15779f0badae6eee35582c7c3b67ac5ef969b0ddc7ba145fe243fdddd5c1ff00cb5aee7e1b2595c49aadbea7accd636be5a3ba41bbcc970df7d197fb94b13fc39053f8cdc7d4747d222bcb4bff0003ea5a34d346e935bc174cb6b3376f95bff65ae72d6bb8853c4bf61b84d03c71a6f8934c31bef4bb955a458f6ff75ab87b5acb03f6bfafccd2a16e3ab715548eadc55d75082fdad757e0bff8f6bdff00ae895c85b575fe07ff008f6bdffae895e5e2fe02ce828a28af2c028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00f30fda1ff00e41ba37fd749bff41af3ed33fe40f65ff5cd2bd07f687ff906e8dff5d26ffd06bcfb4cff00904597fd73afa0c0ff000519cca3755525ff0055255bbaff0059552e7fd5495d0332ad6b7f4cd3b4eb7d363d63c4175791c17523a59db5a6df3ae367fac7cbfca918ae7237ae9fc4affe83e1a8ff00ea0b0bfe724b59d4027fecad0f50b6b8bcf0ff00db239eca3f3ae6ceff00cb693c9fe292374fbdb7f896a8d697c3ad9278aade3fe07b7b947ffbf12564daff00aa8eae97f20a6588eba6f0958e8f7116ab79ad9d464b5b28d3e4b1dbe62ef6c79873fc0b5ce5b47e64b5defc23b5beb8d4f55934bb5df7a96db2dae64976adbc8fd370fe2dd59e267c94e520a7f196ac7c3be16b8b5b8d534cf177c96d1bbba4f6be5dc27a74ac3b5aeb7507d474bb9924bef8716969abf94e897969bbc9e570cdb57e5ae4ad7fd554e15cdabdeff77e83a85b8eadc55523abf1d6f5009edabaff0003ff00c7b5effd744ae422aebfc0ff00f1ed7bff005d12bcbc5fc059d0514515e5805145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401e59fb447fc78e8dff5d26ffd06bcfb48ff00901d97fd73af41fda23fe3c746ff00ae937fe835c1699ff203b2ff00ae695f4181fe0a339946eaa85cff00aa93feb9d5fbaaa173feae4ae8198d1ffaaae82dbc557d1d8d959c9a7e83769656de4c2f7760b249e5ff00777573f1ff00aaaeafc35ff085dc69b1d9ea161e5eafff003daef54961b3baff008120fdcb7fe3b5954ff0dc54c934df1a6a56f73f68b7d2bc376f3a7f1c7a5af7e2a7b9d7def2c7ecff00d95a3dba3ff1c160b1c9f83554d4a4d1b47befb1ea9e009ad27fbe8926b33fcebfde43b76baffbb505cea5a1c96324767e1afb04ff00c137f6a4b36cff008032d453e4fe534ffb78d2d37fd6d741e0882ca4b5d66e2eed751bf486d937d9d8cbe5c8f196f9e4ff00805729a6cffbdaeabc0834e82e2e757d42ff0051b4fb06c74fecddbf68f9f8ddcff00fe2abc4ff000cce9fc6773e1ad5347fec9bc3a478bb5dfb2a5bbefd3afe2f3a4fbbfc06b87b5ff555dddceb9a5ea96cfa8786ff00b22ef5448ddffd2ec7c9bcdbb7e668f6fc8edb6b84b5ff005558e07ed1a623ec97e2ab717faaaa9155b8eb7a8416ed6babf03ffc7b5eff00d744ae4e2aeafc0fff001ed79ff5d13ff41af3f17f01674345145796014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145007967ed0ff00f20cd1bfeba4dffa0d79fe99ff00203b2ffae695e81fb447fc78e8dff5d26ffd06bcfb4cff00901d97fd72afa0c0ff000519ccab75feb2a85cff00ab92afdd550b9ff5527fd73ae8198d1ffaaa288ababf0d78674eb8d363d6354d6b4df9ff00d4e951ea915bdc3ffd7591ff00d52ffe3d59d4a9ecc083c2377ae5c45fd8767a7c3ad69c9f3cd6177ff1ef6fff004d3ccff977ff007b7547e25b5d1ecf53f2f43d426bb83cbfdf7f12c527744938f357fdbdb5ada958eb9a85b7f67ff6af856c34b4f9d34db4d522587fde6fe291bfda7acdbed02eecec64b89350d1ee113f820bf8a493fef915953e5e72c658ff00adaeb7c0baf6a3a0dcdc0d22c22bbbdbc8d1137db79acb8eb81ef5c8d8ff00ac8ebbcf0941aa690f7ba7dc5d5df85ef6f2387ecd793c4d0af0dfea99ff00815bfbd575adececcce9fc66edaf89b4eb7d4bccd5fc0567697bf3fcf06eb79173c6e556aced4bfb03fd1ffb022bc813cb7f392ee5dcdbbb6315d18b1f19ff0066c89e2b96cefb44f2dddef24b98e4681bf81a271f36edd5c55b7faa8eb2c3287d9fc1dd1a542dc757e3aa11d5f8eb7a8416ed6babf03ffc7b5eff00d744ae52d6babf03ff00c7b5effd744af3f17f01674145145796014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145007967ed11ff1e3a37fd749bff41af3ed33fe40765ff5cabd07f688ff008f1d1bfeba4dff00a0d79f699ff203b2ff00ae55f4181fe0a339956ebfd6550b9ff57255fbaff59542e7fd549ff5ceba06634547974455d7786b47d2ae3488ef34fb5ff849b5bff96da3c975f67fb3ff00db3fbf73ff00006acea54f66061f87f43d57c4173f67d0f4a9afdd3eff0097f753fde73f2ad695f69da3e976325bc9aafdbf54fb9b2c22ff0045b76efe64adf7ff00e0156b43d7358d53c67a169fa84bf6782d755b6d9a6c717d9e1b7fde7fcf118ffc7be6ac7b9ff909deff00d7ccdffa154ae7e72cb563feb23af47f08f8b35f922b9bcd5fc5d771e9d0ec4991ed56ebcd693eea2a3579e691049717d6f6f1fdf9a4444ff81b62bb8d324834bf117d83c2df6bd67ed323d9cf677d6cbe55ce3e87fbc3f0a313c9521a8e99d94ba96917963713e896ba16a57496efe742f6ad6771b76f2db07c92e2b87b6ff551d779ade9563a25ac979a7f8734efed1b68ff007c906a6d37d8f3c6ff002bf1ae0ed7f77156781e4e49720b105b8eafc75522ab71d6d5082ddad757e07ff8f6bdff00ae895ca5ad757e07ff008f6bdffae895e7d7f82459d0514515e5805145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514515a0051451598051451401e59fb447fc78e8dff5d26ffd06bcfb4cff00901d97fd72af41fda23fe3c746ff00ae937fe835e7da67fc80ecbfeb957d0607f828ce655baaa173feaa4ffae757eeaa85cffaa93feb9d740cc6ff0096547fec9447feaab734d9fc251d8c7fda1a5ebb25d7fcb6782fa38e3ff80a94349817f48f1a5f47736771ae5ac3e22fb1488f0bddfcb7116ce46db85f9ffefadd51ea56ba3dc5b5c6a9a3eb5f3f99be6d36fe2f2ee177b7f03afc92ff00e3b56fc8f03c7e1eb7d63fb2bc49b26bd7b5f27edf07f02abeeff57fed554bd9fc2d258c9fd9761af4175fc0f3dfc7247f885415cf0dfdc8b4590d8ffad8ff00e59d7a2e95e3c4b58ee2fed3c39a75bf882e63d936a91cbd7d64f2fa2bd79d58ff00adaf4af01f867fb43ecfe5c5e7ce924375fbcb568648b67df85d5fe568d97a3ff7aaf12a9f27be14f9fec1078352d63d4a3d5eef59860f277bcd0c9bbce9f2adf28fefeeaa36dfeaa3addf107873fb1ff77245e5cf0c7f3f971348d7121f9999b1f2c71afdd5ac68bfd5d694a7ed3df22a7f296e2ab71d548aadc753500b76b5d3f82ffe3daf7feba2572f15751e0bff008f6bdffae895e7d7f82459d0d14515e5805145140051451400fa65145001451450014514500145145001451450014514500145145001451450014514500145145003e8a651400fdf4ca28a007d328a2800a7d328a007d14ca2801f46fa651400fdf45328a007d14ca2801f4511d14005145140051451401e59fb447fc78e85ff005d26ff00d06bcfb4cff901d97fd72af41fda0ffe3c746ffae937fe835e7da67fc80ecbfeb957d0607f828ce655baaa173feaa4ff00ae757eeaa85cff00aa93feb9d740cc68a8a3fe5956cd8ea3a1dbd8c76f71e15b3bb9d3efdcc97f3c7e6ffc057e5a00b727fc939b3ffb0d5cff00e888eb2a2adcff00849b47934d8f4bff00842ecfeca972f7489fda973feb0aed3fcaa0b9d4747b8b1f2ecfc3567613bfdcb98efe79367e0df2d654f9ff0094bffb788ec7fd6475e9fe03f157d8e5b7f2eea68e77921b5ff4bba69a4959fefcbf37cb1c48bfc3fdeaf31b1ff5b5ab6b4ea53854872c8ce9d4f6677be21f11ff006a7ef3cd9bcfb98fe7f22e9a3f2a41f2ba489f7648dbf86b1ad7fd5551b6abd6d5a53a70a70e58054a9ed0b7155b8eaa4556e3acea0cb515751e0cff008f6b8ffae895cc45feaaba7f05ff00c7b5effd744af3ebfc122ce868a28af2c028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0048aa4a651400fa29945003f7d1be994500797fed07ff001e3a37fd749bff0041af3ed33fe40765ff005cabd07f683ff8f1d1bfeba4dffa0d79de99ff00203b3ffae75f4181fe0a339904bfeb6a85cffaa93feb9d5fbaaa173feaa4ff00ae75d0331bfe5956ceaf6b69a7e87a1471c5fe9d7b6ef7b7337fd3376db0a7fdf29bab2a2ff575d1f910789348d2a3b7d434db4d534cb7fb14d6d7f75f6759610ccd1491bb7cbfc5b596b3a8edca033c351dad9e91a8f892f2d61bbfb3490dad85b4ff00342f70ff00316917f8b620fbb57bcf4f12687a8dc5c69f6769aa6991a5d24d616be4adc43bb63ac88bf2fcbbb706aa3e219ed6df48d3bc3fa7dd437ff63926babcb983fd4cb73271f27f7951176eea9f4878f4ff000aeab7924bfbfd4f669f6d0ff1796195e690ff00b3f2a2565fdff32c82d6b4ad6b36c6b4ad6bb8e735adaaf45546dab462a00b715588eabdb55b8ab9aa1a9622ff00555d3f82ff00e3daf7feba2573717faaae93c19ff1ed71ff005d12bcfaff00048b3a1a28a2bcb00a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a280194fa65140053e9945003e9945140053e9945003e9945140053e9945003e8a65140053e9945003e99451400fa28a2800a28a2800a28a2803cbff00683ff8f1d1bfeba4dffa0d79de99ff00203b3ffae75e89fb41ff00c78e8dff005d26ff00d06bcdf47ff9015bff00d73afa0c0ff0519cc64bfeb6a85f7fc7b4956e5aa97dff001ed25740ccaff9654515250024556e2a823a9e2a00d2b1ad2b5acdb1ad5b6ff9675a991a76d5a315675b5695ad005ab5ff005556e2a82d6adc55c550d49e3ae93c17ff001ed7bff5d12b9f8aba0f05ff00c7b5effd744ae3c47c059d0d14515e5805145140051451400514514005145140051451400514514005145140051451400514514005145140051451400ca2a2a28025a2a2a28025a2a2a28025a2a2a28025a2a2a28025a2a2a28025a2a2a28025a2a2a28025a2a2a96800a7d47152d003e8a651400fa28a2803cbff00682ff8f1d07feba4dffa0d79be91ff00207b6ff81d7a5fc7eff8f2d0bfebe66ffd06bcb6c7f7763e5d7d0603f828ce6492550beff8f692adcb2554beff008f692ba066751451400f8ea78aa08ead45401a7655a36b59d655a36b5a991af6b5762aa56b5762a00bf6b56e2aa96b56e2ae2a86a5b8ff00d55747e10ff8f5b8ff00ae895cfc55d27843fd55c7fd744af3ebfc059b54514579e014fa651400514532801f45328a007d1451400514514005145140051451400514514005145140051451400514514015e8a651be801f45337d1be801f45337d1be801f45328df400fa299be8df400fa299be8df400fa299be8df400fa29945003e8a28a002a5a8a8a00968a8aa5a0028a8aa5a00f35f8f3ff20dd1bfebe66ffd06bca6d7fe3dabd4fe3cff00c78e8dff005f337fe835e616bff1edff006d2be8301fc1467319552fbfe3d6add57baff575d0328d15245492c7400c8ead45ff002cea0ab71d005fb2ad5b6acdb1ad2b6ad4c8d3b5abb1552b5ad18e802dc557a2aa36b57a2ae2a86a5b8aba4f087fc7b5c7fd744ae6e2ae93c21feaae3feba2579f5fe02cdaa28a2bcf00a28a2800a28a2800a28a65003e8a651400fa653e994005145140051451400fa28a2800a28a2800a28a65003e8a28a00a1e651e65328a004f328f32a3a28024f328f32a0a6506a4fe651e654151f994016fcca3ccaa9e6533cca00bde651e6566f9f479f401a5e653fccacafb5547f6ba00d9f328f32b2bed547dba80367cca3ccac9fb5d49f6b4a00d6df46facdfb5d3fcf4a00bfbe8aa9e7d1e7d0645ef328f32a8f9f479f41a1c2fc79ff8f1d1bfebe66ffd06bcc2d7fe3dbfeda57a27c6b93ccb1d2bfebe5fff0041af38b6ff0055ff006d2be8303fc1473cc496a0baff005753cb4c93fd55740ca9154949152d0032a68ea1ab515005eb1ad2b6aa36d5a56b5a991a56b57a3aa36b56a2a00bf155b8aaa4556e2ae2a86a5b8aba3f087fc7adc7fd744ae53ccae97c2127eeaf7feba2571e23e02ce928a8fcca5af2c07d14514005328a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a7d328a0029f45140199e5d2d4fb28d94014e8ab9b2a3f2e802a547e5d5ff2ea3f228342ad47e5d5ef228f2283332aa397ccad6f22a3f2283532aa3ad6fb251f64a00c297cca8ff795bbf64a8fec340185e649504b2495bb2d8d325d3a8030bcf928fb5bfa56acba6d412e9d40153edcf5622d46a3974e7a8e5b17a00b7fda5527f69564fd95e99e43d006e7f68d325d46b0a58e7a825f3e80327e2cdf7996da77fd747ffd06b89b6ba8fcaaeafc67a74faa699fe8ff00ebe1937a2579df9ef1cbe5c9fbb74fbe9257b980a9fb9f432a86ef98925472565457553c5775d8416e8aafe7c752799400ff002eadc69553ccab1149401a56d5a56b58d14f56a29eb532376da44ab71491d61453d4ff006aa00e8629e3a3ed75cf7daa8fb72565eccd4e865baae9fe1f4fe6457bff005d12bceec7ed5a85cfd8ece29ae27fee475ea7e15d1ffb1f4cfb3c92f993bfcf33ff00b55c78fa90a70e4ea2a66ec5254f1bd411d3ebc33425a4f32968a0028a28a002a2a968a008aa5a28a008aa5a4f2e968022a968a2800a28a2800a28a7d00328a29f40051451400514514011f97479752514011f97479752514011f97479752514015fcba3cbab1450057f2e8f2eac514015fcba3cbab1450054f228f22add140153c8a3c8ab7450050f212a3fb2569d140193f614a8fec295b3e5d33cba0d4c2974ea825d36ba4f2e8f2e80394974aaaf2e95ff004cabaff2299f648e80385b9d1ab9fd73c2369aa7fc7c5a798ffdff00bad5eadf648ea096c529dfd9fc007cf5a9fc3dbeb7ff00907ddf99fec491573d73a36b967feb34f9a4ff00ae7f357d45fd949ff3ca8feca83fe79575d3c7d6f532e481f25cb3cf6fff001f114d1ffd748a8fed183fe7ad7d5b2e81a749feb34f864ffb655465f05f8724ff0059a2d9c9ff006caba3fb4bfba1eccf99e2d4a3ff009eb5245a927fcf5afa265f873e1193fd6787ecea0ff8565e0eff00a00435a7f69c3f943d99e0916a29ff003d6a4fed14ff009eb5ef517c35f077fd0bf6756edbc07e158ffd5e8167ff007ea8fed387f287b33c062d563ff9ebe656958fdbaf3fe3df4fbcb8ff00ae7157bf5b787347b7ff008f7d2ace3ffb6557e3b1823ff571431d67fda7fdd0f66789699e11f11ea1ff002ebf674ffa692ff8575fa1fc3983fd66a97535c7fb11feed6bd22282a4f2eb9ea63eb54f20f6664e99a55a69f6df67b3b586dd3fb91d6945054fe5d49585ee041e5d3fcba928ac808fcba3cba928a008fcba3cba928a006514fa28019453e8a006514fa28019453e8a006514fa28019453e99400514fa650014514500145145003e994fa2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a28019453e8a006514fa28023f2e8f2ea4a28023f2e8f2ea4a28023f2e8f2ea4a28023f2e8f2ea4a28023f2e8f2ea4a28023f2e8f2ea4a280194fa28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00ffd9);
INSERT INTO `productos_imagen` (`id_producto`, `imagen`) VALUES
(79, 0xffd8ffe000104a46494600010101006000600000fffe003b43524541544f523a2067642d6a7065672076312e3020287573696e6720494a47204a50454720763830292c207175616c697479203d2038350affdb0043000503040404030504040405050506070c08070707070f0b0b090c110f1212110f111113161c1713141a1511111821181a1d1d1f1f1f13172224221e241c1e1f1effdb0043010505050706070e08080e1e1411141e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1effc00011080200020003012200021101031101ffc4001f0000010501010101010100000000000000000102030405060708090a0bffc400b5100002010303020403050504040000017d01020300041105122131410613516107227114328191a1082342b1c11552d1f02433627282090a161718191a25262728292a3435363738393a434445464748494a535455565758595a636465666768696a737475767778797a838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae1e2e3e4e5e6e7e8e9eaf1f2f3f4f5f6f7f8f9faffc4001f0100030101010101010101010000000000000102030405060708090a0bffc400b51100020102040403040705040400010277000102031104052131061241510761711322328108144291a1b1c109233352f0156272d10a162434e125f11718191a262728292a35363738393a434445464748494a535455565758595a636465666768696a737475767778797a82838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae2e3e4e5e6e7e8e9eaf2f3f4f5f6f7f8f9faffda000c03010002110311003f00fa428a28af40f3c28a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a299400fa299450014fa651400fa2994fa0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a002a39648e3ff0059fbba65f49247632491feeff77f7ea7d2208238bfd0ff00789fdffbdfc5eb59d4a9eccd29d3f685496ead63ff0059770d412eaba547feb350b3ff00bfb5a37705ff00da2de473f27f6adbbb7fd7248be7ff00c7ab8396fb46d3f4cd3adf50b4f9fecd788e925aeef99e563f3567f58f234fab9d7c5a8e9b27fabd42193fedad49f6ab5ff9fb87fefed735a25de9579a959dc5945f226b493bbf95b7f77e56ddd5bbe1eb1d4adf4cb28e4fbe96ce8e926d6fde79f95ffc768fac7907d5cbd13a49feae9692ea0b5f37ccb88bcb9ff81e3f96962ff555d14ea7b433a94fd98fa28a28330a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2802a6afe7ff665efd9fc9927f2df6249f76aa7843fe123934cb7ff008f3b44f2fee47134956f578fed1a45c5bc92fd9f7c6ffbe8ff0082b3743d1a492da3fed0d56f2e1ffebab2ff00e82b5cf88e87461cd6d5ed752f2bfd23559bfed9c51475e61e254bb8e5fddc5f68ff00ae92aff45af44bed0f4af2bfd54d27fd74f35abcfbc4ba6a472ffa3c5e5ffdbaff00f655ce7416fc2a97527facff0047ff00b6aabffb2d76d6307eebfe435347ff006f51570be1ad293fe5e22ffc95ff00ecabbab1d2b4af2bf79a7ffe4850064f8aac7fd07cc93c4bfb84911e64f362fba2ba4fddc9147247f71fee573fe21d1b46f2a3b8fecff9e1937a7fa2b76ae82293cc8a393fbf5d18739f102d3e994fae839c28a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028ae43c67e3fd1fc372c9671ff00a7ea29ff002c63fbb17fbed5e6fa9fc42f136a1ff310fb041fdcb4f97ff1eaeca7849d4f20f687b66b1a5cfaa5ac71c7a85e583a7dc9a0fbd5f37f87b59f1c6a9737bfda1e35d7b6248e8891dd797fc55a5f6ebeb8fde49a85e49ff6d5a88bc8ff0059feadebd0c3e0234fe3b30f6854d4ff00b7e48bfe46ff00127fb925d5731ae26ab6f7de5c7e25d6244f2f7fef2eabbdf2e0ff00a6dff7f68fec6d1ae25f32e22f31ff00e9a5747d528ff2a33f693fe63cde28f59ff967afeb1ff814d5b3a641e23ff967e2ad7a3ffb7a6aeeadb43d1bfe59da435a56da369b1ffabb486b3fabd1fe55f71a7b49ff0031c8698fe2db7b98ff00e2b5d62e11e4447492eb7756afa174cd3a3d2ed7ec71cb349fedcf2ee67af378ad60ff0096769ff90ab4ada3be8ff791cb79ff007f6b8ebe1e8fd8b20f7cf41a2b89b6d7352b7ff592fda13fb925749a46b369a87eeffe3de7fee49fd2b8e74274c0d2a28a2b9c028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a002bcdfe2ef8e1f47ff008a7f4797cbd45e3ff499a3ff0097753e9fedd773e25d560d0fc3d7bac5c7dcb68f7ecfef37f0ad7cc32cf77797d25e5c7fa45d5cc9bdff00db635e86030fed3df9740a8496303dc4be5dbfef247ff3b8d74963a3411fef24fde3ff00e3b53e8f629676de5ff1ff001bff00b556e593cbaf74e723be8e38ec6493fd5ec8eb9b8a7ff96953f8aafbfd1a3b38ff00e5b7ceff00ee8ac68a4a00d98a7abf6d3d73d1bd5f8a7a00e82da7ad28aedeb9bb69eb4ada4a00edb43d4a0b8ff4793f773ff07f75eb6bcbaf3e8a4aeafc3da97da23fb3dc7faf4fe3fefad7958bc3fb3f7e27453a85bb983ccff59f7ff81ffbf59be5ff00e395b9556fa0f322f33f8d2b9e9d43499abe1ad55ee3fd0ef3fd7a7dc7fefd6ed79f6f78e58e48fefa7ce95dd58cf1de58c7711ff1c75cf5e9fda3327a28a2b9c028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00f3af8fd74f1f85acb4f8ff00e5f6f7e7ff00751735e4de1a83ed1a9f99fc10ff00e855e9ff00b417fc79685ff5f137fe835c178423f2f4cfb47fcf693f957bf80fe0a33a86acafe5c554659ff7b45f4f59b2cfff002d3fb95dc66616a73fda353b993f83ee27e14cf32abc55622ac8d4b514956e2aa1155f8a802ddb495a56d2563475a56d256a646cdb3d695b48f1cb1c91feedd3ee5635b495a315203bad32ea3bcb68e4ff00c72a7ae63439e48e5923fe07ad9f3dff00d67f057875e87b399d94e6477d07972feefee3fdcae87c2127fc4b248ffb927f3ac9be8ffd17fdcad2f067fc7ade7fd744acea7c033768a28ae3320a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2803cc3f687ff0090668d27fd349bff0041ae2743fdde876fff005cebb5fda23fe407a57fd749bff41ae2ac7fe40f6fff005cd2be8301fc146732a5f4959b7327fa349ff5ceaddcd66df7fc7b49ff005ceba06634553c751c55622a009a2abf1554b5ab740055eb5ff5b546addb56a646cdad69455936b5a56b401ada449e5dcd749feb22923ae423ad6d32ee48ff007727ef12b8b114fed1d14ea1d245fbcb6ff7e3abde0cff008f5b8ffae89595a63feea3ad5f08ff00aabdff00ae95e5d4f819a9bb45145719905145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401e5ff00b447fc80f4affae937fe835c35affc832dff00eb9a5773fb447fc80f4aff00ae937fe835c35aff00c832dffeb9a57d0603f828ce666dd551beff005557aeab36f6ba0651a922a8ea48a802edad58aaf6b562800ab76bfeb6aa55bb6ad40d2b5ad28eb36d6b5a2a0c8b51d5b8aaa4757e3acaa1a9b3a3c9feaffeb9d6ef82ff00d5deff00d74ae5f4c93f7bff006cdeba7f03ff00c7b5e7fd744ffd06bc7c47da2ce868a28af3c028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00f30fda1ffe411a57fd749bff0041ae0adbfe4116dff5cd2bbdfda1ff00e411a57fd749bff41ae0ac3fe40f6fff005ec95f4181fe0a339942eab36f6b4aeab36eaba0651a922a8ea48a802edad58aaf6b5628008aaddb7fcb5aa9155bb6ff0096b4191ab6b5a56b59b6b5a7156a05a8eafc75423abf1d6550d4b56bfeb6babf03ff00c7b5e7fd744ffd06b948ff00d6d757e07ff8f6bcff00ae89ff00a0d7978bf80b3a1a28a2bcb00a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2803cc3f687ff00904695ff005d26ff00d06b82b1ff00903d97fd7b2577bfb447fc8374affae937fe835c158ffc81ecbfebd92be8303fc14673336eaa85d5695d566dd5740ca35d069163a75be91fdb9ae4335c40f23c3616104be5b5ec89f7d9a4fe0893f56e2b9fae83c4bff20df0af97fea3fb19367fd74f325f37ff001eacaa017adbc47063cbff008443c2be47f73ecb26effbf9bf7549a958d8c9a6ff006e691e7476be679373673cbe6496521fbbf3ff001c6ffc2df8573d6b5d0f87ff00e409e25f33fd47f6726fff00ae9e7a79747b3f67ef818dff002d6addb7fcb5aa9ff2d6afdad7501a36b5a715665ad69c541916a3ab715548eadc55954352dc55d7f81bfd55effd744ae4e2aeafc17feaaf3feba257978bf80b3a1a28a2bcb00a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2803cc3f683ff00906695ff005d26ff00d06b82b1ff00903d97fd7b2577bfb41ffc83346ffae937fe835e7d63ff00207b2ffaf64afa0c0ff0519cca375542eaafdd55496ba0666d6e691a8e9d71a6ff0061eb9e7476a9279d6779045e6496523fdff93f8e27eebf88ac38eb7343d2ed64b19358d62ea6b4d2e193c94f222dd35d4dd7ca841f97fde7fbab5955034adb40b1ff0059ff0009a7873c8feffeff00ccff00bf5b3751abdf58c7a6c7a268fe77d87ccf3ae6e67f964bd9874f97f8235fe15a2db51f0963cbff008442f367f7ff00b65bceff00d03651abe9505bdb47aa6977535de97349e4ef922db35bcdd7ca947f7bff0042a54f7f7ee59951ff00adab76d505b491c7731c97117990249f3a79bb772fd6baed33c3b63abdede49a46bf6769a72469323ea52f97226f6c794ffeeff7ab5a957d9fc667c866dad69c55a917807c4d1c7e679567243e5bba5cc12ac90b63dff86b2adbf79fbca74ea42a7c12b854a65b8eadc55523ab71515065e8abacf047faabdffae89ffa0d7211575fe0bff8f6bdff00ae895e5e2fe02ce828a28af2c028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00f30fda0ffe419a37fd749bff0041af3eb1ff00903d97fd7b257a0fed07ff0020cd1bfeba4dff00a0d79f699ff207b2ff00ae695f4181fe0a339946eaaa49feaaaddd554b9ff5525740ccd8eba4f12feef4df0adbc7fea1345f3d3feba4924865fe55cddaff00abae8f4d9ec754d223d0f54ba86c27b291df4dbf93fd4ed7fbf04d8fbabbbe657fe1acaa7d915332ad6ba4f0ff00ef343f12dbc9fea3ec4937fdb449d3cbff00d0aa38bc1de20ff59ff12df23fe7e7fb520f27fefadd526a53d8e9fa449a1e9775f6b79a449afef23f9639767dc862cffcb35fbdbbf89a8752353e00fe198d15779f0badae6eee35582c7c3b67ac5ef969b0ddc7ba145fe243fdddd5c1ff00cb5aee7e1b2595c49aadbea7accd636be5a3ba41bbcc970df7d197fb94b13fc39053f8cdc7d4747d222bcb4bff0003ea5a34d346e935bc174cb6b3376f95bff65ae72d6bb8853c4bf61b84d03c71a6f8934c31bef4bb955a458f6ff75ab87b5acb03f6bfafccd2a16e3ab715548eadc55d75082fdad757e0bff8f6bdff00ae895c85b575fe07ff008f6bdffae895e5e2fe02ce828a28af2c028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00f30fda1ff00e41ba37fd749bff41af3ed33fe40f65ff5cd2bd07f687ff906e8dff5d26ffd06bcfb4cff00904597fd73afa0c0ff000519cca3755525ff0055255bbaff0059552e7fd5495d0332ad6b7f4cd3b4eb7d363d63c4175791c17523a59db5a6df3ae367fac7cbfca918ae7237ae9fc4affe83e1a8ff00ea0b0bfe724b59d4027fecad0f50b6b8bcf0ff00db239eca3f3ae6ceff00cb693c9fe292374fbdb7f896a8d697c3ad9278aade3fe07b7b947ffbf12564daff00aa8eae97f20a6588eba6f0958e8f7116ab79ad9d464b5b28d3e4b1dbe62ef6c79873fc0b5ce5b47e64b5defc23b5beb8d4f55934bb5df7a96db2dae64976adbc8fd370fe2dd59e267c94e520a7f196ac7c3be16b8b5b8d534cf177c96d1bbba4f6be5dc27a74ac3b5aeb7507d474bb9924bef8716969abf94e897969bbc9e570cdb57e5ae4ad7fd554e15cdabdeff77e83a85b8eadc55523abf1d6f5009edabaff0003ff00c7b5effd744ae422aebfc0ff00f1ed7bff005d12bcbc5fc059d0514515e5805145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401e59fb447fc78e8dff5d26ffd06bcfb48ff00901d97fd73af41fda23fe3c746ff00ae937fe835c1699ff203b2ff00ae695f4181fe0a339946eaa85cff00aa93feb9d5fbaaa173feae4ae8198d1ffaaae82dbc557d1d8d959c9a7e83769656de4c2f7760b249e5ff00777573f1ff00aaaeafc35ff085dc69b1d9ea161e5eafff003daef54961b3baff008120fdcb7fe3b5954ff0dc54c934df1a6a56f73f68b7d2bc376f3a7f1c7a5af7e2a7b9d7def2c7ecff00d95a3dba3ff1c160b1c9f83554d4a4d1b47befb1ea9e009ad27fbe8926b33fcebfde43b76baffbb505cea5a1c96324767e1afb04ff00c137f6a4b36cff008032d453e4fe534ffb78d2d37fd6d741e0882ca4b5d66e2eed751bf486d937d9d8cbe5c8f196f9e4ff00805729a6cffbdaeabc0834e82e2e757d42ff0051b4fb06c74fecddbf68f9f8ddcff00fe2abc4ff000cce9fc6773e1ad5347fec9bc3a478bb5dfb2a5bbefd3afe2f3a4fbbfc06b87b5ff555dddceb9a5ea96cfa8786ff00b22ef5448ddffd2ec7c9bcdbb7e668f6fc8edb6b84b5ff005558e07ed1a623ec97e2ab717faaaa9155b8eb7a8416ed6babf03ffc7b5eff00d744ae4e2aeafc0fff001ed79ff5d13ff41af3f17f01674345145796014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145007967ed0ff00f20cd1bfeba4dffa0d79fe99ff00203b2ffae695e81fb447fc78e8dff5d26ffd06bcfb4cff00901d97fd72afa0c0ff000519ccab75feb2a85cff00ab92afdd550b9ff5527fd73ae8198d1ffaaa288ababf0d78674eb8d363d6354d6b4df9ff00d4e951ea915bdc3ffd7591ff00d52ffe3d59d4a9ecc083c2377ae5c45fd8767a7c3ad69c9f3cd6177ff1ef6fff004d3ccff977ff007b7547e25b5d1ecf53f2f43d426bb83cbfdf7f12c527744938f357fdbdb5ada958eb9a85b7f67ff6af856c34b4f9d34db4d522587fde6fe291bfda7acdbed02eecec64b89350d1ee113f820bf8a493fef915953e5e72c658ff00adaeb7c0baf6a3a0dcdc0d22c22bbbdbc8d1137db79acb8eb81ef5c8d8ff00ac8ebbcf0941aa690f7ba7dc5d5df85ef6f2387ecd793c4d0af0dfea99ff00815bfbd575adececcce9fc66edaf89b4eb7d4bccd5fc0567697bf3fcf06eb79173c6e556aced4bfb03fd1ffb022bc813cb7f392ee5dcdbbb6315d18b1f19ff0066c89e2b96cefb44f2dddef24b98e4681bf81a271f36edd5c55b7faa8eb2c3287d9fc1dd1a542dc757e3aa11d5f8eb7a8416ed6babf03ffc7b5eff00d744ae52d6babf03ff00c7b5effd744af3f17f01674145145796014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145007967ed11ff1e3a37fd749bff41af3ed33fe40765ff5cabd07f688ff008f1d1bfeba4dff00a0d79f699ff203b2ff00ae55f4181fe0a339956ebfd6550b9ff57255fbaff59542e7fd549ff5ceba06634547974455d7786b47d2ae3488ef34fb5ff849b5bff96da3c975f67fb3ff00db3fbf73ff00006acea54f66061f87f43d57c4173f67d0f4a9afdd3eff0097f753fde73f2ad695f69da3e976325bc9aafdbf54fb9b2c22ff0045b76efe64adf7ff00e0156b43d7358d53c67a169fa84bf6782d755b6d9a6c717d9e1b7fde7fcf118ffc7be6ac7b9ff909deff00d7ccdffa154ae7e72cb563feb23af47f08f8b35f922b9bcd5fc5d771e9d0ec4991ed56ebcd693eea2a3579e691049717d6f6f1fdf9a4444ff81b62bb8d324834bf117d83c2df6bd67ed323d9cf677d6cbe55ce3e87fbc3f0a313c9521a8e99d94ba96917963713e896ba16a57496efe742f6ad6771b76f2db07c92e2b87b6ff551d779ade9563a25ac979a7f8734efed1b68ff007c906a6d37d8f3c6ff002bf1ae0ed7f77156781e4e49720b105b8eafc75522ab71d6d5082ddad757e07ff8f6bdff00ae895ca5ad757e07ff008f6bdffae895e7d7f82459d0514515e5805145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514515a0051451598051451401e59fb447fc78e8dff5d26ffd06bcfb4cff00901d97fd72af41fda23fe3c746ff00ae937fe835e7da67fc80ecbfeb957d0607f828ce655baaa173feaa4ffae757eeaa85cffaa93feb9d740cc6ff0096547fec9447feaab734d9fc251d8c7fda1a5ebb25d7fcb6782fa38e3ff80a94349817f48f1a5f47736771ae5ac3e22fb1488f0bddfcb7116ce46db85f9ffefadd51ea56ba3dc5b5c6a9a3eb5f3f99be6d36fe2f2ee177b7f03afc92ff00e3b56fc8f03c7e1eb7d63fb2bc49b26bd7b5f27edf07f02abeeff57fed554bd9fc2d258c9fd9761af4175fc0f3dfc7247f885415cf0dfdc8b4590d8ffad8ff00e59d7a2e95e3c4b58ee2fed3c39a75bf882e63d936a91cbd7d64f2fa2bd79d58ff00adaf4af01f867fb43ecfe5c5e7ce924375fbcb568648b67df85d5fe568d97a3ff7aaf12a9f27be14f9fec1078352d63d4a3d5eef59860f277bcd0c9bbce9f2adf28fefeeaa36dfeaa3addf107873fb1ff77245e5cf0c7f3f971348d7121f9999b1f2c71afdd5ac68bfd5d694a7ed3df22a7f296e2ab71d548aadc753500b76b5d3f82ffe3daf7feba2572f15751e0bff008f6bdffae895e7d7f82459d0d14515e5805145140051451400fa65145001451450014514500145145001451450014514500145145001451450014514500145145003e8a651400fdf4ca28a007d328a2800a7d328a007d14ca2801f46fa651400fdf45328a007d14ca2801f4511d14005145140051451401e59fb447fc78e85ff005d26ff00d06bcfb4cff901d97fd72af41fda0ffe3c746ffae937fe835e7da67fc80ecbfeb957d0607f828ce655baaa173feaa4ff00ae757eeaa85cff00aa93feb9d740cc68a8a3fe5956cd8ea3a1dbd8c76f71e15b3bb9d3efdcc97f3c7e6ffc057e5a00b727fc939b3ffb0d5cff00e888eb2a2adcff00849b47934d8f4bff00842ecfeca972f7489fda973feb0aed3fcaa0b9d4747b8b1f2ecfc3567613bfdcb98efe79367e0df2d654f9ff0094bffb788ec7fd6475e9fe03f157d8e5b7f2eea68e77921b5ff4bba69a4959fefcbf37cb1c48bfc3fdeaf31b1ff5b5ab6b4ea53854872c8ce9d4f6677be21f11ff006a7ef3cd9bcfb98fe7f22e9a3f2a41f2ba489f7648dbf86b1ad7fd5551b6abd6d5a53a70a70e58054a9ed0b7155b8eaa4556e3acea0cb515751e0cff008f6b8ffae895cc45feaaba7f05ff00c7b5effd744af3ebfc122ce868a28af2c028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0048aa4a651400fa29945003f7d1be994500797fed07ff001e3a37fd749bff0041af3ed33fe40765ff005cabd07f683ff8f1d1bfeba4dffa0d79de99ff00203b3ffae75f4181fe0a339904bfeb6a85cffaa93feb9d5fbaaa173feaa4ff00ae75d0331bfe5956ceaf6b69a7e87a1471c5fe9d7b6ef7b7337fd3376db0a7fdf29bab2a2ff575d1f910789348d2a3b7d434db4d534cb7fb14d6d7f75f6759610ccd1491bb7cbfc5b596b3a8edca033c351dad9e91a8f892f2d61bbfb3490dad85b4ff00342f70ff00316917f8b620fbb57bcf4f12687a8dc5c69f6769aa6991a5d24d616be4adc43bb63ac88bf2fcbbb706aa3e219ed6df48d3bc3fa7dd437ff63926babcb983fd4cb73271f27f7951176eea9f4878f4ff000aeab7924bfbfd4f669f6d0ff1796195e690ff00b3f2a2565fdff32c82d6b4ad6b36c6b4ad6bb8e735adaaf45546dab462a00b715588eabdb55b8ab9aa1a9622ff00555d3f82ff00e3daf7feba2573717faaae93c19ff1ed71ff005d12bcfaff00048b3a1a28a2bcb00a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a280194fa65140053e9945003e9945140053e9945003e9945140053e9945003e8a65140053e9945003e99451400fa28a2800a28a2800a28a2803cbff00683ff8f1d1bfeba4dffa0d79de99ff00203b3ffae75e89fb41ff00c78e8dff005d26ff00d06bcdf47ff9015bff00d73afa0c0ff0519cc64bfeb6a85f7fc7b4956e5aa97dff001ed25740ccaff9654515250024556e2a823a9e2a00d2b1ad2b5acdb1ad5b6ff9675a991a76d5a315675b5695ad005ab5ff005556e2a82d6adc55c550d49e3ae93c17ff001ed7bff5d12b9f8aba0f05ff00c7b5effd744ae3c47c059d0d14515e5805145140051451400514514005145140051451400514514005145140051451400514514005145140051451400ca2a2a28025a2a2a28025a2a2a28025a2a2a28025a2a2a28025a2a2a28025a2a2a28025a2a2a28025a2a2a96800a7d47152d003e8a651400fa28a2803cbff00682ff8f1d07feba4dffa0d79be91ff00207b6ff81d7a5fc7eff8f2d0bfebe66ffd06bcb6c7f7763e5d7d0603f828ce6492550beff8f692adcb2554beff008f692ba066751451400f8ea78aa08ead45401a7655a36b59d655a36b5a991af6b5762aa56b5762a00bf6b56e2aa96b56e2ae2a86a5b8ff00d55747e10ff8f5b8ff00ae895cfc55d27843fd55c7fd744af3ebfc059b54514579e014fa651400514532801f45328a007d1451400514514005145140051451400514514005145140051451400514514015e8a651be801f45337d1be801f45337d1be801f45328df400fa299be8df400fa299be8df400fa299be8df400fa29945003e8a28a002a5a8a8a00968a8aa5a0028a8aa5a00f35f8f3ff20dd1bfebe66ffd06bca6d7fe3dabd4fe3cff00c78e8dff005f337fe835e616bff1edff006d2be8301fc1467319552fbfe3d6add57baff575d0328d15245492c7400c8ead45ff002cea0ab71d005fb2ad5b6acdb1ad2b6ad4c8d3b5abb1552b5ad18e802dc557a2aa36b57a2ae2a86a5b8aba4f087fc7b5c7fd744ae6e2ae93c21feaae3feba2579f5fe02cdaa28a2bcf00a28a2800a28a2800a28a65003e8a651400fa653e994005145140051451400fa28a2800a28a2800a28a65003e8a28a00a1e651e65328a004f328f32a3a28024f328f32a0a6506a4fe651e654151f994016fcca3ccaa9e6533cca00bde651e6566f9f479f401a5e653fccacafb5547f6ba00d9f328f32b2bed547dba80367cca3ccac9fb5d49f6b4a00d6df46facdfb5d3fcf4a00bfbe8aa9e7d1e7d0645ef328f32a8f9f479f41a1c2fc79ff8f1d1bfebe66ffd06bcc2d7fe3dbfeda57a27c6b93ccb1d2bfebe5fff0041af38b6ff0055ff006d2be8303fc1473cc496a0baff005753cb4c93fd55740ca9154949152d0032a68ea1ab515005eb1ad2b6aa36d5a56b5a991a56b57a3aa36b56a2a00bf155b8aaa4556e2ae2a86a5b8aba3f087fc7adc7fd744ae53ccae97c2127eeaf7feba2571e23e02ce928a8fcca5af2c07d14514005328a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a7d328a0029f45140199e5d2d4fb28d94014e8ab9b2a3f2e802a547e5d5ff2ea3f228342ad47e5d5ef228f2283332aa397ccad6f22a3f2283532aa3ad6fb251f64a00c297cca8ff795bbf64a8fec340185e649504b2495bb2d8d325d3a8030bcf928fb5bfa56acba6d412e9d40153edcf5622d46a3974e7a8e5b17a00b7fda5527f69564fd95e99e43d006e7f68d325d46b0a58e7a825f3e80327e2cdf7996da77fd747ffd06b89b6ba8fcaaeafc67a74faa699fe8ff00ebe1937a2579df9ef1cbe5c9fbb74fbe9257b980a9fb9f432a86ef98925472565457553c5775d8416e8aafe7c752799400ff002eadc69553ccab1149401a56d5a56b58d14f56a29eb532376da44ab71491d61453d4ff006aa00e8629e3a3ed75cf7daa8fb72565eccd4e865baae9fe1f4fe6457bff005d12bceec7ed5a85cfd8ece29ae27fee475ea7e15d1ffb1f4cfb3c92f993bfcf33ff00b55c78fa90a70e4ea2a66ec5254f1bd411d3ebc33425a4f32968a0028a28a002a2a968a008aa5a28a008aa5a4f2e968022a968a2800a28a2800a28a7d00328a29f40051451400514514011f97479752514011f97479752514011f97479752514015fcba3cbab1450057f2e8f2eac514015fcba3cbab1450054f228f22add140153c8a3c8ab7450050f212a3fb2569d140193f614a8fec295b3e5d33cba0d4c2974ea825d36ba4f2e8f2e80394974aaaf2e95ff004cabaff2299f648e80385b9d1ab9fd73c2369aa7fc7c5a798ffdff00bad5eadf648ea096c529dfd9fc007cf5a9fc3dbeb7ff00907ddf99fec491573d73a36b967feb34f9a4ff00ae7f357d45fd949ff3ca8feca83fe79575d3c7d6f532e481f25cb3cf6fff001f114d1ffd748a8fed183fe7ad7d5b2e81a749feb34f864ffb655465f05f8724ff0059a2d9c9ff006caba3fb4bfba1eccf99e2d4a3ff009eb5245a927fcf5afa265f873e1193fd6787ecea0ff8565e0eff00a00435a7f69c3f943d99e0916a29ff003d6a4fed14ff009eb5ef517c35f077fd0bf6756edbc07e158ffd5e8167ff007ea8fed387f287b33c062d563ff9ebe656958fdbaf3fe3df4fbcb8ff00ae7157bf5b787347b7ff008f7d2ace3ffb6557e3b1823ff571431d67fda7fdd0f66789699e11f11ea1ff002ebf674ffa692ff8575fa1fc3983fd66a97535c7fb11feed6bd22282a4f2eb9ea63eb54f20f6664e99a55a69f6df67b3b586dd3fb91d6945054fe5d49585ee041e5d3fcba928ac808fcba3cba928a008fcba3cba928a006514fa28019453e8a006514fa28019453e8a006514fa28019453e99400514fa650014514500145145003e994fa2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a28019453e8a006514fa28023f2e8f2ea4a28023f2e8f2ea4a28023f2e8f2ea4a28023f2e8f2ea4a28023f2e8f2ea4a28023f2e8f2ea4a280194fa28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00ffd9);
INSERT INTO `productos_imagen` (`id_producto`, `imagen`) VALUES
(80, 0xffd8ffe000104a46494600010101006000600000fffe003b43524541544f523a2067642d6a7065672076312e3020287573696e6720494a47204a50454720763830292c207175616c697479203d2038350affdb0043000503040404030504040405050506070c08070707070f0b0b090c110f1212110f111113161c1713141a1511111821181a1d1d1f1f1f13172224221e241c1e1f1effdb0043010505050706070e08080e1e1411141e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1effc00011080200020003012200021101031101ffc4001f0000010501010101010100000000000000000102030405060708090a0bffc400b5100002010303020403050504040000017d01020300041105122131410613516107227114328191a1082342b1c11552d1f02433627282090a161718191a25262728292a3435363738393a434445464748494a535455565758595a636465666768696a737475767778797a838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae1e2e3e4e5e6e7e8e9eaf1f2f3f4f5f6f7f8f9faffc4001f0100030101010101010101010000000000000102030405060708090a0bffc400b51100020102040403040705040400010277000102031104052131061241510761711322328108144291a1b1c109233352f0156272d10a162434e125f11718191a262728292a35363738393a434445464748494a535455565758595a636465666768696a737475767778797a82838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae2e3e4e5e6e7e8e9eaf2f3f4f5f6f7f8f9faffda000c03010002110311003f00f35a28a2bf6b3f220a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a284d0d8a28c5252d55d1218a4a5a4a4da00a28a295d156614a2928ab56134c5c5252e78a4a99e8823b851452d671bb2a56128a28aa4c428a3140a5cd6a912c4c5141a2a5d800d2529a4acddee3414e029b4e15ac1771cbc808e69b4a4f349513690450528a4a51531771cec18a4a534946ac841451456aad6d46c28a28a829214518a052d5244b421a31c52d21a1b4b712d44a28a2b3d5bd0a685029296948ab246d14528acf5b9ac92e5b876a4a776a4aab333418a0d0283556109451452d4d6360a28a284c5241451453330a28a2914828a28a0028a28a04c28a28a620a28a290c28a28a39061451452e515828a28a4e2341451451c85f320a28a2a9441c905145154d5d58cc296928a8f87400a29c290d5285c2e25145152ea72e85a85c28a296927714a36128a53495ac5137140a33494544e56d8718dc28a294d4ca378dc4f4602969052d444421eb494a692b7e5b2b94b60a28a5c56527a8ae2514b83486a93b97195c29475a4a29f3598e56b0ea4349454545cc445d828a5141ad69ab442f76253b34da2a64ec394453d68a4a2920be961d9e292928aae7487185c28a29455b7a0a5a011494b8a052dc4b612969c290d425664dee368a28a7700a28a2914828a28a01851451412c28a28a0105145140c28a28a6e401451454dd8052e29297229a4c05c518a01cd212053e5648628c50083439da32696a8a516068148a72334bd2852d4a71b20238a4a56200cd221ddd2948496838521a14fcd8a1ce0d5a9122514e914a2e4d228caee153285f52e32b094a05227cc78a33f3edf7a886e39ea29a4a795a6b0da335a4a5656335a89450a770c8a73a955c9ace2aef5358e83697ad203919a158135be8d58892d47521a5ed9a68e6a79522428a5230334a8a587150db1a620a502907dec5381ab8d3e6130a6b75a5141a72835b0968368a534878158d9f5355a8a28ef420df9c76a4c8dfb7bd5af325c58ea1b18a4276f069198019aa7e42b30a2903034aff28c9ac9bd752f5685141a54e4034e22ba1a4a17336ecc8e8a7b0c0269abcf4ae6e56f52a3362528a46f9464d2a1dc3229a9df4093bea06929c45262b55a090a0d21eb48e768e68fe1ddda87241ca1452c43ccce38c7ad0e36824f6a8b8ec251447f38c8a53c53062514514c4145145200a28a28105145140c522929d487ad6ae08425145159b562d052420f9e3cc04479392781f9d2d2cd26f80c78c7419aca551c4a5116e4a071e490571ce0e690007ad7a17c25f8552f8e344bad4535b4b0105c98361b6326ef955b39dc3fbd5daafece9700ff00c8db17fe001ffe395e4e233ba34a4e0e5aaf53b2960e5257b1e0ce1836141c7d29c36b70e463eb5ef6bfb39dc15ff91b62ff00c003ff00c7290fecd973ff00437c5ff82f3ffc72bcf9f10d3be8ff0033d1a79736b6fc8f057da14ecc671c62996e5ceef3411e9918af7c1fb375c2907fe12e88e39ff8f03ffc72b85f8c1f0e24f0145a64926ae9a87db5a4002dbf97b366dff68e73bbf4adb0b9cd3ab51453d5fa915f01689c2620298dcbbbd37546f843f2719af61f08fc049f5ef0fe9dae2f89e3b717b02ce223645b66e19c6778cfe55b0dfb385c1ff99ba2ff00c003ff00c72aab679874eca5f9ff00918d3cba76dbf23c11beee5396f6e6840c47ef01cfb8c57be45fb385c2387ff84ba23ff6e07ff8e52cbfb3b5c16cff00c259174ff9f13ffc5d651cfa8ff37e668f2db7f48f03dc5f873914f5c04c0af49f89ff000925f03f87a2d5df5d4be125cadbf962d4c78cab1ce771feefeb5e665f636cc66bdbc363e15e973c1dd1e655c3b84f944e57eed0b8de0b7af35dc7c25f00c9e3fd42fad23d5174f36912c859a0f33764e31f7862bd09ff00670b839ff8aba2ff00c003ff00c72bcbad9cd1a337194b5f99e82cba528dcf0a72a7ee907e94d38230dd2bdda3fd9c2e173ff157447fedc0ff00f1ca56fd9cee08c7fc25b17fe001ff00e39592cf68396b2fcffc85fd9cd7f48f07000fbbd2889999f137dcf7e2baff008a9e077f00eb56ba63ea4ba81b8b713ef587cbdbf332e3193fddaadf0ebc24fe36f11ae8697eb625a1697cd31799f771c6323d7d6bd2fafc3d97b58bf77e6633c2b52e53979b025c467e5f6e6a474451f28e7eb5ee71fece3718ff0091ba2ffc003ffc72a71fb38dc371ff00096c5ff8007ff8e5799fdbf453f8bf33aa1973923c033279a1403b491daa49542630319af7aff8672b846cff00c25b11c73ff1e07ff8e5327fd9dae25c7fc55910c7fd381ffe2eaffb7a83fb5f9ff9113cb9c7a7e47832365c6e3f2f7cd48e541fdd10477c1cd7adf8d3e074fe1cf0adfeb4de248ee45a45bcc42ccaeee40c6779c75af2044f286339cd7a384c7c312af077396a6139371a37efc9071f4a78a52f918c536bd1559c4e4953173466928ab55992a02d1c77e9495a7e15d24ebde24d3f4659c5b9bd9d611295ddb371c671919ae7c455e48b9334a71f7ac661caff00abfc71cd37073bb0735ef717eceb7033ff0015645ff8007ff8e53ffe19cae0f3ff00096c5ff8007ff8e57cf3cfa8dfe2fccf51606525b7e4782282c32413496db1e6db211b71dce2bdf47eceb70a31ff00096447fedc0fff001cae3fe247c1e9bc13e1c6d71f5f8ef809962f285a98fef679cee3e9e95ad0cea9d4a8a0a5bfa9956c1ca11bb479aceb12be10ae31eb48987387e453ed2d0dddd4310936798ea99c671938cd7bb0fd9c2e07fccdd17fe001ff00e395d38dcc69e19c79ddafea6786c2caaa7647839daadb548c7d6827deb77c7fe186f0a78b2fb437bd1766d0a66511ecddb915fa64e3ef63ad73e4fb57a34b170ab49493dd2392a61e719b561e0827048a4930b8d95b3e09f0eb7897c51a7e8cb762d8de49b04a63ddb3827a6467a57b01fd9c2e0ffccdd17fe001ff00e395e6e2337a387972cddbef3ae86027357b1e0df2118247e751c9bd5b1103b7d866ae6afa71d3b55bcb233090db4ef16edb8ddb588ce3b74aaa24f2c6dc67bd744aba8c799321611decc7dcf11e63eb9edcd5743312090d8cf276d7d007f673b83ff336c5ff008007ff008e5397f675b811edff0084b22ffc003ffc5d798f3fa1fcdf9ff91dd1cb9ae9f91e0b2856036f3f4a6f01769fcabdde3fd9cee2324ffc25b11cff00d381ff00e395e3fe35d01bc39e2bbfd19ae85c9b397619026dddc03d3271d6bab059953c4cb962eefe6736270becd5cc71bd3ee0233d78a729573b5c839ea3340931da991c7ba7ce7a926bd83cfb0e7050e231c7b73400472e081efc51712792c171bb2334fb86df0e318e95684d0c38cfcb8c52524630b8a5aa2428a28a4c028a28a940145145301d486928a4e4c6a2145145249b2b60a572853031ba8142440b8e4f34dd3ba053b1aba0789bc47a1dabdbe8fac5f58c323ef748252a19b0064e3be00ad37f887e38c71e2bd5b3ff005f2d5ccca7ca214739e6a266e3a57978ac352776e2afe87a187adaad4faf7f676d5752d67e1ca5eead7d3dedc9bb957cd99cb360630326a8fed37adeb1a0f83f4db9d1b52b9b09a4d4023bc12152cbe5b9c1c76c8149fb2eb7fc5ac8f8ff0097d9bfa567fed6cd9f03e95ff6121ffa29ebe1f917d79c6da5d9f4509af6373c37fe162f8ef6f3e2cd5fff00025ab275ef116bfe20585759d5af35010126213ca5f66719c67d703f2acb66ea29d01c66bec3eaf4a3454a3157b2e8785eda52ad66f4bb3ed6f842bff16cbc3791ff0030f8bff41af32fda7bc4faf681aee8f0e8facde69e92db3b3ac12940c43632715ea1f08cff00c5b4f0e7fd83e2ff00d06bc63f6be8c3f88b42c9c62d24ff00d0c57c5d1d716efe67d0a4bd96879b37c47f1b9185f16ead9ffaf96a13e2278db1f3f8af56cffd7cb572a6009f386269add6bec30d468b5ac57dc7cfe26552fa33735df16f88759b35b4d5f5cbebdb7570e239a52ca180201c1ef827f3aabe178a0baf13e950cd1a4b14b7b0a3ab0c8605c020d66dbc62e5cc6c768033915b1e128443e31d1e30c4817f0727feba2d77d78c69d16a0ac72d07cd51731f6b681e16f0f68134b368fa2d969f24aa15da088296039c1c57ccff00187c71e2bd3be25eb9a7e9fe24d4adade2b80b1431cecaaa368e00afad76eeef5f14fc74842fc5cf10cbb8922e81c7fc016be1f27929d76ea6ba75d7aa3e9f1f4dc692e5298f885e3c5fbde2bd5c7fdbcb5759f0b7e24eaa9e39d30f88fc577874d1e67da04f33327fab6c647fbd8af2e53e775e31e9512c6127df9ce09afa6ad4a84e0e2a2b5f23c5a529c5dd9f59ebfe28f83fae5cc773ac5ee8b7f3469b11e784b155c938195e9926be60b3d5351d1b5c9efb46bd9ec9b73ac72c0e54ec27a0c76c62a816cf38a6a48646d84015b653818d1524db69db4673e3abb95ac751ff000b0fc73dbc57ab7fe04b57acfecc3e28f11eb9e31d4adb5bd6afafe08f4f2e893ca5c2b79883201ef826be7f65c1af69fd90c799e3ad541e3fe2587ff46c75cf9ee16953a12946297cbd0df289ce75926cfa0fc7b2cb6be05d7ef2d5da29e1d32e648a44386465898820fa822be3b93e21f8d9719f15eac3fede5abec3f89236fc37f1377c69177ffa25ebe1161e6f5e315e5f0dd2854e6e657d7f43d0cee5eced6edfa9d1eabe35f16ea5a5cd6579e22d4ae609970f149392ac3d08ae72dc3e0f9d9cf6cd3d7e550be94923904715f694a8d3a6fdd563e65d49f502533804669297ca0a37e4e692b59455c5ed130a294518ad63cab725cbb0953595ddcd8ddc579673c905c42c1e2923386461d083eb50d28e4e2b2a894b42e33b1d21f889e3a1ff00335eae3fede5abec7f00c93de780fc3f7772ed35c4fa65b492c8e72cecd129249f524e6be1391071cd7dd9f0c8ff00c5baf0c0ff00a845affe895af88e25a30a3cbc8adafe87d3e48fdb5eff00d6a78c7ed33e28d7fc3fe2fd3ad74ad66f34f8a4b01232432950cde638cf1df815e27adf8b3c53ac591b3d5b5cd42f2d4b06f2e698b2e47438af52fdb0973e3cd279ff009858ff00d1b2578ac4de7b79446d1d722bd4c868539508c9ad4e2cde4e151c4b3a2091b56b22b9c7da13ff004215fa0291ae79415f0069521b7d6aca2501879f19c9ff007857e812364d78fc51a5487cff0043d1c81425177f2fd4e1fe24781f42d5f42d7af22f0ed95d6b33d84c2097c9532b4a22223c13df2140fc2be5bff8551f117fe855befcd3fc6bdebc51f17b51d2be302f81e3d1ed64b76bdb5b6fb434ac1f1288c938e991bcfe55eb3bcfa5791431788c345767e677e22851949e8709f0bbc0ba3695e1ad0aeaf7c39676fadc16a86694c2be6acbb70c491dfad77fe58eca2bc834ef8bba8dc7c61ff841ce8f6ab6e2fded7ed0246df85079c74cf15ecfb31deb8ebd49ca579bdce9a1420e1a23e11d5347d5f5cf881aae9ba55a4b777525f5c148908c901d89ebec2bde3e07fc34b18bc213af8cfc296ada8fdb5ca1bb855dfcad898e79e33bbf5ae0be104a5bf68ab84c0ff8fabefe5257d46838af671d8fa8e0a92db43ca8d18f3dcf0ef8dff1334c9bc21027837c538d47eda85fecaec8fe56c7cf381c676fe95e32bf117c70170de2cd5b3ff5f2d5ca87cf6a46196afa6caf034634b95abefba478b8cad353d0f6df81bf12a58755d48f8d3c5539b7302fd9fed72338ddbb9c75e715bff12f59f855aaf86f5bbbb39b48b8d6a7b67314a213e6b49b70082475af9db60f5a6ab13208b1c138cd1fd910f6ded62dadb6399e2a4e3caf5188b21ce013521caaf1c30a74edf662028ddbbd6a289ccb2852319af711c8d122146199b04f6cf34c8c3eff009f3b3de9f2c4030e7b53a5188eb4443631b19f97a5250bd28aa2428a28a4c028a28a940145145300a28a28dcab8b494a283d6ab644deec4a5624ae14fcd494a38e6b38cae54a36d4233b4625e4fbf34a405f9987148c371c9a4762cb835c78dd20d9d1845cd347d5dfb300ddf0ba32bd3edb37f4accfdad3fe448d2ffec243ff00453d6afecb43fe2d547ff5fb37f4ac9fdae0edf03e9447fd0487fe8a7af8083e6c7fccfa994546869d8f9a372fddfe2e9d2a29014c678cd2af2c1bbe6a5d825fbd9e3d2beceafbb87f923c187f1bef3ed4f841ff0024c3c367fea1d17fe8355be2378b3c0be1dbdb487c5a9034f3465a0f32c8cff28383ced38e6ad7c241b7e19f8714741a7c5ffa0d78b7ed7fcf88f42ffaf493ff0043af88c3d055f14e12f33e89cf9295ceca4f895f070a9fdc59ff00e0a0ff00f11511f88ff074f220b3ff00c141ff00e22be62272b8a6162bc0c57d6c320a1cb7e697dfff0000f9ec463a7cd649134dc28f2f839edc53229244951d6475915815607041ec41ab57b02451065273bb1cd540063777af75d2528d99e751aaef73d97e047c44b5f0eeaba94de2dd6efda19a05583cc324ff00306c9e39c715e857df14fe10dd5dc935c7d9e799ce59e4d299998fb929cd7cb3e73b750290005831eb5f3f3c868cea395daf46bfc8f66a667371b687d423e237c1efe182cc7fdc20ff00f115a1e19f187c2bf116bb6fa2695676335f5c1611a3697b412aa58f2531d14d7ca2ec5318efeb5defecf11a9f8c5a0bf392d39ffc81257363727a5428ca7193ba4faf97a1385c5caad451696b63d23e39fc2dd7b5ff0011d95cf85345b24b48ecc47288de3846fdec7a64678239af9fef1446cf060096362ac0762383cd7dff00b07bd7c0ba9a83ad5e0ffa6f27fe8468e1dc64ea5e9cb656fd4d735c2aa694979951480b86eb5ed5fb1fe478ef56cffd030ffe8d8ebc65a25eb935ecbfb2093ff09d6adff60c3ffa363af538817fb24bd3fc8e7c9e56aebd4fa0fe2591ff000ae7c4d9ff00a045dffe896af84d597b57dcff0012989f87de254e30749ba1ff00905abe1a96258f1b49e7d6bc9e158e92f5fd0efcfdf35bd3f5226c924034f8488c112753d3bd301c3d127cc466beb15d48f9a6eeac48d9ebda9b4b9240141adac4071466928a16a5b8590a681494a39354e24584635f77fc33c7fc2b8f0cff00d822d3ff0044ad7c24ea062beebf8667fe2dd78647fd422d7ff44ad7c3f156bcbebfa1f57c3da27e9fa9e05fb5ee0f8eb4affb060ffd1b257888c0391c7d2bdb3f6be2478ef49ffb060ffd1b257895b9f325dadd31dabdae1d4beab1f4ff0033ccceddebbfebb16749e759b32793e7c7ff00a10afd024eb5f9f9627cbd7ac917a79f1f5ff7857e81a8e6bc1e2bd2ac3e7fa1ea641f049fa7ea7ca5f1148ff86a88cffd4634effd060afa74483d4d7c9bf1cafe6d2be3eea7aa5b2a34f67756b711871952c9144c32076c8abdff000bfbc6bff3e7a27fe03c9ffc72b9d65957154a9ca9f642c463153ab252eec9f4223fe1aab3ff0051a9bf9357d679cd7c61f0a754b9d6fe3be93abddac6b7177a834d208c10a18ab138049e3f1afb3549af2f34a0e8ce317d8f6b2dadcf4dfa9f277c1f1ff19177181ff2f57dfca4afa8d781cd7cb5f0798ffc3464ff00f5f57dfca4afa95791935389bf32bf639b4e6d0fcfc5e0f353d95b4d7b7905adba8696791638c138cb31c0fd4d46a809c1cd59d3ae64d3f50b7bc802992de5595030c82548233edc57df61a5cb4db47ce6263cd52c776bf04be231ff00984c1ff81b17ff001555759f845e3ad1f4abad56ff004c823b6b588cb2b8ba8d8850324e01c9af6bf80bf11b5df1c6ada9daeb10584696b02c886da3652496c739635d97c5f007c2ff001291db4e9bff004135f38f3ac546b2a734ba77ff0033d15975270e6d4f8a3703f7b9fad2100720629b09dd9cd3b393b7b57dae165cf4eecf9fc543925640b9229a723af4a783b7814d43bdb69e95ba3996a0391c529a52a14e0521ad64acae4b128a28ac536cb8aba168a05069917128a28a630a28a2863428a2928a2fa092d429d8e29b402d9c0fe5530562a5a8a4629641e5a6e6e9ed4873fc4314ae43aed2722b1c5479a1635c3cb96699f55fecbce1be1646467fe3f66fe9597fb5ab01e07d2baffc8487fe8a7a7fecddab69361f0d23b7bad4ecada417929d92ceaad838e704d67fed41aae93a9783b4d8acf53b2bb75d403158675720796e33807a57c1d3a32598edd59f472ac9d1f91f3aec2d11718c60d4014b74c54ad23893ca5ff579c74a6dc03185f2c1e7af7afb2ab0bd1b7a1e3295a773ed7f847c7c31f0d83d469d17fe835e37fb5bcaa9e21d0c1079b493a7fbf5e9df0a75fd1a0f873e1e86e759d3a2952c220e8f728aca76f4209e28f1a689f0dfc65736f73af6a3a7dcc96c852329a904c02727eeb0cd7c2536e8625ce49daecf714d54a7647c84df3ae077f5a744e225dadd739e2bea01f0d7e0d01febec80ff00b0b9ff00e2e9aff0d7e0d31c89eccfd3573ffc5d7d2d2e21a50567197ddff04f32b65929eb747cb9f6771dd7f3ab7a65a4b777b6d6311512cf2ac4858f1963819f6e6bd83e35f84fc03a1784a1bcf0c4b6ed7ad7891b04be331f2cab93f2ee3dc0e6bc620bbb9b3d461bab63b6482459233b73860411fad7b386c52c651e7a6adea724a83a52b48f569be0178d1c002f344e3fe9e24ffe375e73e26d12efc3bad5de8f7ef0bdc5a3ec90c4c4a9380782403dfd2bddbe057c4bd635fd575287c59acd9243140ad0f98b1c1f316c1e78cf15d2ebde0df855aeead73aa6a579632dd5cb6e95c6abb4138c740f81d2be796615f095dc310afa745ff0c767b08d58de07ca70c8bcf5aee7f675707e35e8239fbf71ff00a224af641f0dbe0caf4b8b2ffc1c1ffe2eb4bc2fe0df853e1cd7edb5cd26f2c61beb72c6276d57701b94a9e0be0f0c6b3c666d4ebd270517769f4f2f537c2e19d2a8a4df63d64b0afcff00d7ff007da9dea275fb439e7fde35efff001dfe2aebfe1ff1258daf84f5ab26b492cc49298d23986fdec3ae0e38038af9e647796e1e793efc8c598e31927934b87f05520dd496cedfa9ae6d8b84d28af3208ed640b9caf1ef5edffb224aade39d54007fe4187ff46c75e2cd23838078af5cfd956f6c74df1a6a72dede5bda2369c5434d28404f989c024f5af633bbbc249797f91c596bb55523e8af896c3fe15c789bfec1177ffa25abe1585c0ce735f69fc42f10e893f807c450c5ad69b23c9a5dca2a25d212c4c4c00001e4d7c5eb1afa579bc2d4a494afdff43a33aaea565fd6e2b9de840ef4b6ee20043e4e7d29fb502f1d7eb51385e3757d94a9db53e754ae2aa1dfbf8c1a791512b499c1076fd29fb8fad4a57429277194b494566b7348c5c90bd68e9cd02b67c1169a7ea1e2fd2acb552a2c27ba44b82d26c1b09e7e6edf5a7567ece0e4fa13caf9b94c290eec62beedf868c07c38f0cffd822d3ff44a5799c7f0d7e0db6733d9ff00e0dcff00f175e8fa4eb1e17d334bb4d36d35bd312dad204821537a84aa22855192727802bf3ece7191c65b922fe6bc8fa9caa9bc3a7767827ed791b4be3ad2997181a601cffd7592bc5a49159368ce6bec2f1a689f0e3c5da8437dadea3a7dc4f0c5e52326a4130b9271856f526bc9fe327837e1d689e0d7bef0ccb6cfa80b88d408f50331da739f9771af4726cc634a31a2d3bedb1cd99507526e773c8741955354b2520e7ed09ffa10afd00dc0d7e7ee8c225d4ed1e460b89d0924e31f30afb97fe128d03b6bfa57fe05c7fe35cbc4919549c1a5dff43b327a8a94249f91f28fed12c07c64d7ff00de83ff0044475e7de62fbd76df1f2ea1bcf8bbadcf6d3c53c2ed0ed92260cadfb88c1c11c5715e5a7f935f4995d3b61a17ecbf23c6c75453aeedddfe6769f03587fc2d8f0f7fd7c9ff00d01abed20e075cd7c49f066e22b5f8a7a14d3cd1c30c7724b3c8c15546d6ea4d7d7c7c4da077d7b4b1ff006f71ff008d7cae7f465f58565d3f567b596d650a5667ca9e12f12587857e355f6b7a925c3db437978acb02867cb175180481d4fad7d3df0ffc5ba678cb449355d2a3ba8e049da022e102b6e0149e013c7cc2be34f16b46de28d5a689d5c35ecccaca72082e7915b1e10f893e2ef09e96fa66897f1416cf299995add1cee200272c09e8a2bbf19957b6a4a71f8b43928e2ad51a7b1a3e3df85be22f05e8b1eadab5c69b240f3ac005bcaecdb8862382a38c29ae01a363287e3008afb4fc631f817c59a5269badeada6cf6c9309955750543b80201cab03d18d723ff000adfe0d7437165ff008383ff00c5d6184cd7d9d2e5a9177f246b568734ae99c8fec932abf8835c001e2d23ebfef9af62f8b8c3fe159788c7fd43e5ff00d06b2fc17a27c37f07dcdc5cf87f51d3e096e1024a5b5212640391f798e2bc67e30fc4cf12c9e22d7fc3969aa5b4ba2c84c0aa90c6c1a32a3387033dcf39ae1a74658dc573415b67afc8daa545469d99e4a92ac79ce79f4a431b6e32f1b4f34b1a46f9dfdba734d2efb8a7f00381c76afbdc352708d8f9bc44f9ddc5dc29bb0a1dc718f6a7a2a91cd2659b86e95d5183472a761339e4514b803814956df41b61452d14e2814ac25145150dab8ec14514504851451430414514522c29cae2321c8ce3b536803270dd2a911d47492898ee008c714d0bb4e734a540fb838a453cfcdd29495d149db542f9c146dda6982129c96069e44679e2852cc70726b9e544de355d81461777a734e46f333818c51ec7a77a0ed1feaff1c5690826accc2551dc639c929f866841e5e41e7340c6fc9f5a5939236f3f4acaae160cda9d7944566f3176018f7a233e52ed3cf7a43803e5fbd42e48cb75ae6965d0674bc74d211e718fba6a5886f877f4eb50aaa31c601a7ee28360381e95d94a97b28e8724ebca4c686dfd0631415e314a800278a692de7639db9aca74954f88ba752480405bf8853dd7cb8f7139c52b1c7dd351a966936be4a13deb35848c76369e21a4087cc191c62a795b31e314c2aaa708001ed413918aeda34925a1c33a8e6eec6019e697ef7148490703a53c6d1e95957a0a7b9d14eb382d08fed011fca2a49e99a955c1ed51b4685b7ed04fad3a3c73461e9aa5b19d59baac14665cfbd25cc45d8720714dcb8973c819a7b3337439aea94eeac67669dc533868fcbda7238cd36930b9f7a5a8bb40c4a28a3be28512a32e50a319e29594afde047d6939c7144d5d5857bbb8a1bcbebce682f9e71446339f307d334d00f99d3e5cd703c245bd4eb8e29c51246e3078a86da22f3900e3ad3db83f2d264a7cc9c1f5ad2182827714b12e43a780ac98dc2971e47cc79cf1c533748ff31249f5a52c5b873915bcb0f4dee42c4496c293b86fa69907a53947181f7694a2f7156e9a8c7dd328cef2bb103606ff00d297fd7f23e5c7ad37a9dbdbd297263e17e5cd71ca8f33d4de559ad1098c7e14e542c339c5350ee7c75a5937ab6172056ce969a997b492771ac7029be597390719a9142b1c75a770bc7434bea30944a8e2a698810dbf24eecf1c504efe7a669242cc0672685ce05461f071a722eb629cd0c74231cd4a4fee42fb0a69ff006a937738cf15dfeea396ed8274a7cc711d3707f84500eef949cfb50e485cb76354e4669694800e00c5039e959dc6d0a3a521a33838ef4371d78a1cac4d84a28a2b257b97d028a28ad490a28a2818514b494ac170a7ba6d8f7e73c74a652c7bbcc1bc929e84f14d30b046d91d2875e3ad1725778f2f818edc512472aa6e6040fad30b76248a0dd1eedd8fc2a257d8738cd341971f2b363eb5226d439940c76c8cd174c766840fbce318cf1449fb9c7f16691b0cfba3fbbdb1c50c0ff1f3e99e6928ea3b805dc376719e690b794718ce69e08c0a47da4f201a89abb26e294dabe6673ed4a8770cd34872bdf1f5a6f9731fb80e3d8d68e3ca877b896e70ff008548e324b53e4689d710e377b0c71517cc0e1b35a43de44bdc223bc91d295b86c52ca381e58c1ef8e29141c02df8d6552872971a961339a51d68254fdda17ad67b2094aeae2d369e4532b5a1a99ad42976e68a51c53a80c6efc37958ea719a73af958e739a69c16c81cd0c1cf5c9fc6b38c2e6919242a9de76f4cd2487c8207decd0aac0e7143f51bf9fad0e22e6d4544dc41cf5e6890ec6c75a5278c29e6a36ce7e6eb56b41751ee368cf5a45191bfd39c53981c734d0707d077a5299495c269fcd006dc63de954610353d9e06fb9b7fef9a6020373f76945dc4d5801dfed8a71e052978bf871f9547224bb4b8076f51cd13890936c09a7aa79876e7145b14087ccc673dc66a32594e7240fad445bd8d5d3b2b8e73e4b797d7de9522de71bb1f850bf38c9f98fa9a8ff00791f2c4a83c75aa9c1ee4c473bf9527958ce3bd3d0efcf6c52aec68b79009c1e48e698acbd8d14deb66292ec284c499cf7a255dc4738a1f2ca76f53d29b1aca01df9fc4d5cec8517dc117cb6ddd714935c90d8d9dbd69f1b2a3e64fbbdf23349318a47dd1852318e9512a975636e5d07a45e59ddbb3dba5364e589a8e112abe642d8c7739a7b30ce33cd6b4e5a18b5ef0bbb3da909c0cd21565ea314e52a46ce0b1e318a8bdd972a761d0a7da33ceddbf8d36487664eece3da9b2ac91636e533e8714bb652809c9c8ee69342411b6074a6a0dafba8dac2a695a22985c6ef615095cae61b8ddcf4a8f7ece719a519ec4d2bed23a0ad12b10e5a898ddfbcfc714a3f7bed8a6293bc2e78cf4a9586de831f4a495cabd842368c75c5341cd38039c9e94a40ec0569cba10e4328a28a800a28a284531d8a434e5a43deadad085b8da19b0b452a70e09e95845dd9ac9590d41bc64f1524f3b345b4818a1c6e395a8e121a4db4eacb9622a6b9a4496ea1a2dc7d69b8f3be56e31cf144a086c534027a56346a73337ad0e5b0e2a23181ce29158c99cf18f4a3a706862056f3a8a3ab335152d83a1c53954352075c52338ae2962e3cdb8de1ea761431276d38485060014dc8c501d40c1af41d48f2dd997b36242363647a52b9cbe691a45986d4ce7af34aa422ed6eb582c6d28e97365869cb5b085cfa0a78f9979ef4d475079a08dcd91deb5957f69b194e9386e0542f4a17ad054af5a51425a19b7a0ea653b34ca74dd8a80a295f81480d1903ad152492bb05172959001c6ea15c9eb8a42c37529c5650ad17b153a528ee29620669a3f79c9e31e9403cd0580aa9d4e5d58429b96c09f7f14ae3269aec0a6075a7c0a4a7e3592c5d3dae6ff559daf618921738205291938a48d94354c06e8cb0f435d12941a39ddef64462154e4134aaa19821e84e2a00dee6a70a5a0c0ea4572ac44232b1d0a8b944596058f1824e7d69dbcb208c818c62996aad186f339cf4ef4c7864526538db9cf5ae89558cd7ba62a0e2f5126f91801cf1526c0c304d109054e7d69c9c355c124b526736f419feafe51c8f7a56fdf0dadc639e28948df481847cb7434dcae28dc3ee0f2874e99a046077341f9fe65e8693695eb595acc1b1518f9817b66a49490453090e9e5afde2314d45684624ea7a77aa7560b49151a3296a90b220642093cd2451855c027ad2cc7745814d84109cfad73d4ab4e3a9bfb29b5644d20c2fe3516d19dd45bab2392fd314b2b02e48e9554b174a5a5cc9d0a91dd08f216ec29a3e53e60ea39a746cac4e29c707e51d4f15552a461a9508ca6ec35a569bef0031e9419d82ecc0c0e294298fef639a50ca4e2b9feb90ee74fd51a57b0447cc049e2a34e5f14e7466395e2a469a3917cb4ceefa56f46b46471ce0e2ec30f1c5247f39c1a0820f34290bc9acebe2544d29e1e52d490c4aaa6404e40cd43e7b3f5038a4e4ce1f3f2e41ab133a36368e9ed4f0d579c552938ee845e501f6a6b5289147ad23306e95d7cc7359dc6d145152505281494f51c5348ba9a00c8a693cd2bd36a25535b1308df50a09f4eb45397e421cf41571a5a5cba8fa0b19e39e2bbcf82de0bb5f1278d934ed6ad2f56cdada4932b94f98631ce2a3f007c33d5fc77a64fa969b7d636d1c13790cb705c313b43646d53c7cd5efff000c3e28e8de25f10c7e16b4b0bf86ea0b76dd24a1361f2c00718627f4af98ceb349538ca9d2d5abdf5d8f532cc1aa934e5e466ea5f037c0b158dc4eb16a3be389997373dc027d2be578fad7e80eb284e9379c8ff8f77ffd04d7c0328f97f1ae4e1ec5d4abcfcf2bedfa9db9b61234d46de7fa0814bca11016662000064935eadf027e1e695e2e9f574f11dadf46b6ab11876318f258beeea39e82b86f87084fc42f0d9c8ff90b5aff00e8e5afb80213deaf3acd274d7b28e97eb7f330c0e093f78f256f829f0cd18a493dd230e086bf0083f95490fc0df873700980df4a0704a5eeec7e42bc07e2e4817e25f88d483c6a12ff00e855ecdfb20307f0eebb8ff9fb8fff004035e1d5956a74fda2a8d9eb469425a729e07e25d265d3758d4204b5b84b582e648e367438da1c81cfe55460b1bab9432416b3cab9c6e48cb0cfe15f59fed24a7fe152ea47fe9b41ff00a356a9fec943fe2d9ddffd8565ff00d17157a33cf66f0fcd6eb6dffe01852cae35276fd0864f817f0eed17cd97edf129e373de607ea2a35f82ff000c64703ed372598e001a80e6a7fdadbe4f865684ff00d0562ffd172d7cd5e0d42fe2ed1a4078fb7c1ffa316b9b094ab6268fb5f6ad0ebb861eafb3e53d4be3c7c30d0bc25a569b71e1cb5bf925b89d925dee64c285c8e00e2bc6a4492190c6e8c8ea79561823f0afd0800bf03b57c7bf14343b9d6be3c6a9a5dbcb1472ddea09123499da0955193815d393e6d36dc2a3bd95ef7f3166797ae4e6479b9666eb46715ecbff000cff00e273ff00318d1ffefa93ff0088af24d7f4d9b4bd66ff004a99d1e5b3b992ddd933b4b23152467b715f474b34a355da12b9f3af0738ad8ab9cd25777f0d3e16eb3e35d22e350d3f50b0b78e0b830b2ce5c12768391853c7353f8fbe126b9e0bf0fb6b7a86a3a75c402558b6405cb65b38eaa076a9966b4633e4e6d4b860e695eda1e7c012400324d7a5fc0bf01d878b7c497b63e22b4bd4b786cccb195263f9f7a8eb8f426a1f875f0cb58f126851f8a6d2fec22b582662d1ca5f79f2c82718523f5af7ef859f15745f1e6b573a6e99a7ea16d2dbdb99d9ae02052372ae06d63cfcd5e46699bcf91c297cddf63d2c0e062e69c8e53c63f04fc11a5f84f58d4ed62d405c59d84f3c45ae7237246cc3231c8c8af99c815f747c4a5cfc3bf12ffd822ebff44b57c30108f4a387abd4ad1939cafafe85e6b878c1a490451bcb22a468cee7a2a8c935ec7f02fe19e87e2dd2b52b8f115b5fa4b6f3aa45b5cc7952b93c11cd71df044e7e2c787d7bfda4ff00e80d5f65952296779a4e1fb98697eb7f3160f0692e767921f82df0c43156b9b90c3820ea0322a783e087c3d91375bfdba54ce32979b867f015f32f8bbe4f176b0c7a7dbe7ffd18d5f4a7eca077fc35ba23fe8292ff00e8b8abc5ab3ad4e1cfed19df0519fbbca7cc37d61716908964b59e205b1974207eb573c31a7dcea3ab69f6cd6b70f6971731c52324671b4b80dcfe26be90fdabcffc5b5b5ffb0a45ff00a2e5addfd99549f83ba61ffa6d71ff00a35abd2a99dcd50e74badb739e8e53194f7fc0c3b8f81bf0ead8069cdf440f00bdeedcfe62883e0cfc367648a39ee5d89c055bf049fd2b3ff6be18f0ee859ff9fb93ff0040af17f83e3fe2e8f86bfec2317fe855cf4235eb61fdb3aafafe054e9c69d6f67cbd8eb7e3f7c3fd37c233e8e9e1bb4be916e96633ef265c1529b7a0e3ef1af276797718255da41daca460823b57e85ed26be13f893111f123c4ad91ff00217bbffd1cf5db90e653ab2f673d6dd6fe6639be063463ccbfad0c38954038a6027343388ce082734a8406cd7d9dae8f98b3dc6b72d934a407e1a893e66c8a117cc381c7d69c51a465a027cae107ddcd2dd7ca176d230da761eb49feafaf39f4a2c24aece87e17e9169af78f748d2750590db5d4db24d8db5b1b49e0fe15f47bfc07f014872d16a5c7fd3d7ff5abc0fe06caadf167c3cb83cdc9ff00d01abed58d4906be138831b5a9574a12695bf567d56578484e1aa3e32f879e16d2b5cf8bb2785efd663a7acd728023ed7c461b6f3f80af724f811e0203fd56a5ff00815ffd6af2df83a3fe322e7ffafabefe5257d42e39ae1c763ab4a49464d2b2355878d3dd1e51ff000a67e189ff0097ab8ffc180aafad7c13f01c7a15f5ed88bf95e2b691e22b77b8165524741cf22be6269028ce0d7d73fb35b06f843a691de59fff0046b53acebe1529aa8d84610acace27c997d653d8a2bbdbcd16e38cc88467f3afa13e187c1ff07f883c0ba46b7a8c77e6eeea1df294b8dab9dc47031ed52fed6df2787b4327bddc9ffa00af48f8180b7c24f0f1f5b53ffa1b56f8fcdead5a11947ddd7b9183cba2a6ee72779f047e1cc257ed0f7b1673b77de85cfe62a99f835f0c41245d5c7fe0c05607ed8b19379e19e47fabb9fe7157cfa01593e86b7cbb075b174954f6cd5ffcfd4cb1d5d509b8729f50ff00c29ef8683a5ccfff0081e2be667b461aadc41691c92ec91c2851b8e01f6a8c0dc2bd3ff65e43ff000b4e3391ff001e537f4af4396ae5f094e5372f5d36fbce4a708e25ad2c74df077e15786fc4de0b5d575eb7bf4bb3712210b298c6d18c718aea4fc19f8627fe5eae3ff0602bd5359ff905de0ffa60ff00fa09af8326536ea19b904e38af1e8d5ad8e9ca5ed1c576df73b670850495ae7d27e27f831e07b3f096aba9e9ab7f2cd6f633cd01175bd4baa311d073c8e95f384f6b3dbe0cf04b16ee9bd0ae7f3af6cf863f19740f0c780f4ed16f34cd4e69ad564def12a6d3ba466e32c0f46ae63e36fc44d2be2043a547a5d95eda9b1694c9f690a376f098c6d27fba6bd3caeae2685574e69b4def7feb739311184e37479a000b73d294a85e94bd17677e9498c57d5c15d5cf1aa593b0945145598853d4f14ca5cd3f4095d8ae69b4a692a39752a3748514ac7298a6d00f35a3934ac4d9c99d2f847c71e26f0b58cb67a2eadf6286597cd74f2636cb600cfcca4f402bb9fd97d924f8b4b3160d23d9cecc73d49c66bc8c41e6fcdbb18e3a57a87eca87fe2ecc63fe9ca7fe95f359e5087b19cd257699ed655392ad14df547d61ad1ff894dee0ff00cbbbff00e826bf3fa4f330386fcabeff00d68ffc4a6f0ffd3bbffe826be016b9047dcfd6bc9e174af3bf97ea7a99e36d47e7fa1bdf0d89ff008581e1b04e0ff6b5af1ff6d96bee384673915f0cfc386ddf117c36d8c6756b5ffd1cb5f73c4d8cf15cfc42d7b656f3fcc595af775feb43e5bd5fc213dd7c75bfbbf126857d1f86a4d5257b9bbb88a486dbca39c3197801738e722bdf7e1de93e06d26ceee3f03bd83dbc920371f64bd37037e38c92cd838ed5e4ff001a7e2fc5716be22f037f60bab876b5fb57da811f2b0f9b6edf6e99ab9fb22b6df0f6bbc67fd2e3ff00d00d795385574b9a47a929c22f43aafda54e3e11ea67fe9b41ff00a356a8fec9073f0caef9ff0098acbffa2e2abbfb4afcdf08b52ffaed07fe8d5aa5fb2327fc5b1bbe7fe62b2ffe8b8aa1ff00bb3f52e836ea685afda8f4cd4b57f8756b6ba5e9f777f38d4e37315b42d230511c809c28271c8e7deb90f83de14f00db681a6378b2decec7c4e9725bc8bdbd6b7b807cccc7fba2e0f236e3e5e78eb5ea3f16bc6c9e05f0cc5ac3e9cd7e24bb5b7f2d66f2f1b958e7383fddfd6be62d67c569e31f8bba7ebc962d6427bdb45f24c9bf1b4a2f5c0f4f4aefc0c2bd4c3f2c6ea3aea9fe070e2e54d57bcb7d0fb45060fa57c97e27bd4b4fda8249eeee2382d63d62269249582a2280b9258f007bd7d6a2be27f8ecd9f8bbe225c7fcbd0ffd016b972c5cd524bc8edcc3f86bd4faeb44d5745d65653a4ea961a88888121b5b859766738ced2719c1fcabe4cf1f783bc5d71e3af105c5b785b5c9a09753b978e48f4f9595d4cac41042e0823bd7a67ec7636d9f89bbe64b6fe52d7d020e40144aa4b075a5189cf42953ab04da3c63f666d2357d27c21a8c1aa6977d612bdf9754b9b768d997cb4190180e38355bf68ed7fc3ba8fc3996cac75cd2eeee85e444c305da3b8c673f2839e2bdc08db5f016b09bb57bc19c7fa43ffe846bbb2c87d6f10ea4ba34ccb174e34a1646b687e3ff0016787f4a3a368dac1b6b062c5a21046f92df7b965279fad7a5fec891c2be39d54a633fd987bffd358ebc41e1f9bef7e95ed7fb20ae3c75ab1cff00cc30ff00e8d8ebddcdf0d4e18594a2926d763ccc05493c425d2e7d03f12ffe49cf89b1d7fb22ef1ff7e5abe11769ff008437e0b5f76fc4a38f875e263e9a45d7fe896af85e29fafcbfad70f0cbb297afe874674fde8fa1d8fc0be7e2bf87777defb49cff00df0d5f691507b57c5ff04173f16bc3f267add138ff0080357d9e1bdab833d4feb0bd3f5674e065174b53e55f0e7836393e2c5e4fe38d0eead3c38f7574d2dcdf2496d6fc96f2c994ed032d8c73ce457d15e00d33c21a5e8925b782dec9b4d33b3b9b5bb3709e690a0fcc59b9c05e335e15f197e2ec5e23d0f55f082e82f6ccb7423fb49ba0c3f77275dbb475dbebdebb9fd9438f86b743fea292ff00e8b8abcead1aae3796875c7d9ad1117ed640ff00c2b4b4da0e7fb562ff00d172d6e7ecc65bfe14ee980e7fd75c76ff00a6ad591fb570ff008b6d6bff006148bff45cb5affb3549b7e11e98b8ff0096d3ff00e8d6a272ff00654bccba117ed3e473dfb59691ad6ade1fd123d1b4bbfd4248eee46916d6dda52a36752141c547f06bc33f0eacf4ef0f4fab269f6be2f8995a482e2fda3b949c31da0c25c61b18e36fe15da7c64f8831fc3fd36c2f24d29b5017733461567f2f6e06739da735f3af86b581e28f8f9a5f8816dcda8bdd5a190425f794e40c67033d3d2bb70b4abd5c3595d455ddd3dfc8e5ad529c311aefa1f64bb0e36107d71cd7c27f129dbfe16278979ff98bdd7fe8e6afba234db9e739af85be262ffc5c5f1373ff00317baffd1cd5bf0e25eddfcbf333cf5de9af9fe460050fcb0cd213fdda7c03e53f5a8e2199315fa129743e4143dd1cbd39a25dcab98325b3ce39e29643b5b14eb73b189ebc544db5a90ac98d420c7990812770783f9534e0fdff00c334d99775c97ce391c53dd37639c54c2ba93e53a1d3b46e76df03161ff85b1e1dc15ddf69fef7fb0d5f6b44383c57c47f0263c7c5ef0ef3ff002f47ff00406afb7a3e01afcfb88f4c42bf6fd59f5d922bd27fd743e4cf83593fb47ce0f4fb55ff00f292bea77519e95f2f7c1d8b67ed173be73fe957dc7e1257d4679af3b15a497a1d324a478fb7843e0130c7da3c3a7fee3adffc76b7a1d6fc09e17f06dd69de17f10e876b1dbdbccf6d126a31ca448416e373124eeedcd7c778d9cf5a70b8c2ecdbd7be6bdec36532aff14db479389c5c692b451d1f8cfc71e26f155b5bdbebbab1bd8e072f1af931a6d24609f95457d67f01ce7e11f87013ff002ea7ff00436af8a045fed57dabf02fe5f84be1d1d716c7ff00436a38830b0a34e2a0adafe8564d8894e6f99f4fd493e27691e00d4e5b03e35974e478d64fb2fdaefcdbe41dbbb1f3ae7a2fae2b866f0a7c062c7173e1e273ff0041c3ff00c76b07f6c4fde5df867b623b9fe7157cf861f2d8cbbb3839c62b1cab055ead34e351a5e4fcfd4799e228c6a3ba4dfa791dff00c72d3fc29a5f88eca1f053d9bd93d98698dadd1b85f337b0e58b360e00e335abfb2f97ff0085a51e73ff001e5376fa5797249b86715ea3fb3049bbe294631ff2e537f4af5730a52a5857093bb49eace1c2d48ca7ee9f51eafce93787bf90ff00fa09af856c34cd5f5c95adf4cd36f75195177b476b6ed2328e99214138e47e75f75eafff00208bc3ff004c1fff004135f1e7c20f1e2780b5dbbd4e4d31b501716a60d8b3797b7e656ce769feed7cf602728426e3be87a9563195ae6447e0af198010f84b5f0bd08fece9bff89aa7ace85ad68ab136a1a3ea1a78989086e6d9e3df8c671b8738c8fcebed1f00788d7c5be0fb1f10a5a1b35bb0e44264de576bb275c0cfddcf4ef5e45fb5cc9e5da786f8ce64b9fe51d7a580cce72aea9cd7f5638b13874a0dc4f9e119bcc018f7e6a47ed43459fdfeeebce314dddbabede9558b8e87ce558b520a28a2accc5c1f4a3069d9a3355126ec6d2529a4a993d4b4f40a561b936a72fdb1494b1fc92071ce2b3aada45c2c99bfe15f07f8a75eb296e749d22e2f228e4f2d9d0ae03601c727d08af58fd9f7c0de2af0ff00c444d4756d0ee2ced85aca86572b8c9c60706b8cf86ff14aff00c17a4dc69f6da55b5dacf3998b492329076818e3e95d6c5fb456b2ad9ff8472c3feff3d7c9e6553175b9a9c62b97faf33dcc0fb38c949b3e8dd495e5d2eea35059de17551ea4a9c57c64bf0b3c7a0f3e16bcfcd3fc6bd09bf68dd6738ff846f4ff00fbfef5137ed11ace3fe45cb0ff00bfcf5e7e028e3706df2456be7ff04eec754a5552bbd8f38d02d64f0c7c46d221d762fb04b63a8db4972b2758943a3e4e33fc3cd7d7de17f16787fc46d70ba26ab0df1b70a6511e7e5dd9c6723d8fe55f19f8dfc43378a7c5579e209ede3b696e8a168918955da8abd4ff00bb5bbf0b7e225e78125d41ed34d82f3edab18612b95dbb3774c7fbd5e9663964f1145557f15b6e9aee79d85c62a753956c6ffc49f875e37d4bc7dae6a163e1dbb9ed6e2f64922914ae1d4b704735e9ff00b36786f5cf0de8babc1ae69b2d8c935ca3c6b263e601704f06b894fda3b5969447ff0008de9f8ce33e7bd3e6fda2358423fe29cb03ff006d9ebc8961b17521ecf957de7a72ad4fe2b9d2fc7cf1af85f53f006a7a2d96b56f3df89e3530286dd95946e1d31c60d52fd9c3c75e14f0df80ee2c35ad72dec6e5b5192511c81b254a4601e07a83f957cffab5eb6a3a95d5eba046b999e52a0e42966271fad53270715eabc862e8f2ddfe07053cd9c2a5ff00ccfaf7f68dd0f54f11f80edec345b192fae57508e531c78c850920279f723f3af09f0cfc33f1d5af89b4bb99bc35771c30de4323b92b8550e093d7d2bad1fb446b07fe65cb0ffbfcf4d6fda2f5956dbff08dd87fdff7ae0a14f1987a7ec9417dff00f04e9a93a75e7ed1b3e80f1278a742f0e4314dadea9158c733158da4cfcc40c91c0af97b52b8d13c49fb422cb1b41a869f7baac4395ca4aa4283c1ed547e287c4ebef1d58d9dadd6976d66b6b2b48ad148cc5b2318e6b8cf0cead2687e27b0d662856692cee16658d8e031539c135d382c9e74a9b93f89a6ba1189cc54df2f43edbf0ee83a2e82b32e8ba65ae9e272a651046137e338ce3d327f3af96fc77e3ef1b5978db5eb6b5f146ab0dbc1a95c471225c3054512b0000f40302ba9ff008688d617fe65cb0ffbfcf5e43e20d49f58d6750d52489627bdb992e1914e429762c40fceb9a86535b9dbaabf145471d18a5cacfa77f665f106afaf784352b9d6b54babf9a3d40a23cf2172abe5a1c027b649ac5fda23c2de1bd2bc0136a1a5e896369786f230668a10ae41273cfbd797fc2ff8a57fe04d1ae74db4d2adaf12e2e0ce5e5919483b5571c7fbb567e227c5cd43c65e1c6d1ae747b5b58da5497cc8e466395cf1cfd6ae8e5988a389538af76eba8ab63e156167b9ca687e08f17ebf62350d1f45b9bcb52c5048857191d4726bd9bf66bf07f89fc37e2dd46ef5cd22e2c6096c0c68f215c33798871c1f406b83f879f17f51f05f875744b6d1ed2ee312b4be6492329cb638c0fa574e7f688d647fccb961ff007f9eba71f3c65752a5cab97d7fe099e1fd9536a77d4f7af1cdbcf7fe09d76c6d63335c5c69b7114518eaecd1b003f126be4893e15f8f8636f85af07d0a7f8d7767f68bd647fccb761ff7fde81fb45eb2dff32dd80c7fd377ae2c0d2c6612ea114efe7ff04df112a589576f63cf7e1bc87c31f1634cfede63602c6ed96e7ccff96442b020e33debebbf0d789345f114134da2ea515ec70b0591a3cfca48c81c8af8a3c4daac9adf896ff5b9615864bcb869da35390a58e700d75df0cbe28dff00816c6f2d6d74ab6bc5ba956466964652b818c715e966996cabd35557c565a7438b0d8b54e7c9d07f89be19f8f6e7c49a9dcc1e1bbc7865bc95e370570ca5c907afa57ba7ece9a16b1e1df025c58eb7632d95cb6a124a2393192a52300f07d41fcabce57f68bd649c7fc23761ff007fde87fda2b59071ff0008e587fdfe7af22784c5d68f272afbcf4557a7177b9a9fb4678dbc2de23f025bd8687addbdedcaea11cad1c7bb21024809e47a91f9d6c7ecfbe37f09e97f0f34cd1351d6adadf5233caa2070dbb2f29dbdb1ce457cc729f2d770e79c559d1eedacf50b5d4550335bcc93053d0956071fa57ad57208aa3c89bdfc8e58e6ae32bff99f507ed29e1dd63c4fa2691068ba7497f24172ef22a63e505719e4d794fc37f877e37d33e21e877f79e1ebbb7b3b7be8e49642576a283c9eb5b89fb43eb07fe65cb0ff00bfcf437ed13ac8c8ff008472c3feff003d7250a58da147d8a82b6bd7bfcca9d4a7567ed5bfe91ef5e26f17787bc36d02eb7abc3626e03188499f9b6e338c0f71f9d7c5de36ba86fbc79aedf5bca25b4b8d4ae658a41d1d1a462a7f10456f7c4df88979e3e92c24bbd3adec8d90902889cb6edfb7ae7fddae2656f90d7a193e56f0defcb77fe671e3f1dedbdd5b0dba5999c1b6ddb71cedf5a680e9c9c8a92de628a4051d69d30ca57d3a5d4f21cfa04655972d827de992ee5008e2914605498f3383c639a1ea8cfa9ef5f075be15dd784345d3f5b83469b5f9dda2749a0dd2bbb4cc10138ee0ae3f0a9fe3e7c359268347ff008423c2d12b869bed5f648d538c26dddd33fc55e0fa15f3e8de20d3f55891657b1ba8ae1518e031460c01fae2bd93fe1a23586ff9972c07fdb67af92c461f1387c57b6a2efab766f4d4f7e8b854a3cb2f232fe107c3df19e93f11f43d4b52f0fdd5b5ac13ee96572b851b48c9c1f7afa43c4be34f0cf86a7860d735982c64994bc6b26ef9803827815e05ff000d15aca9c7fc23761c7fd377ae07e2878f6efc7d7f677777a7c164d691346ab13960c09ce4e6b831383c4e36aa9d68dbd19dd43170c343962ce97e09dcfda7f6826ba8a5325bcb3dec91b83c3295720fe55f548907f7abe21f00f89e7f08f89adf5cb7b58ee64815d44723100ee52bd47d6bd2dff688d601ff009172c3feff003d3c5e515eacd3a6aeaddd192cc22b73c48e71cd48860f2f0db77fd298bf39c1e2868806ce4f15f6785a2a9ab1e2d7abed3510eff7afb4be0631ff00854de1e04f3f663ffa1b57c5e1b3dabd67c1bf1c754f0df876c3418342b39e3b44f2d64795816e49c903eb5e2710e1a75e094175fd0edca6b2a7277edfa9e85fb4c7857c43e25b9d09b43d2e6be16e93894c647c9b8c78ce4f7c1fcabc4cfc2df889e71dde18bed993dd3fc6bd0e5fda2f595c7fc53761ff007f9ea3ff00868ad658e3fe11cb0e7fe9b3d79781ab8dc341538413febd4edc5e1e956939b6cf3f97e177c40046cf0c5e81ec57fc6b63e03eada5f873e218bcd66ea2b1852da58d9dc1c0638e38fa574b27ed0fac03ff0022ed87fdfe7af1abbb832dc4b705403239623d32735eb42962319094711149797f4cf3a2e18797b8ee7dc165abe9be22f0e5cdde89771dec1224912bc79c16c631cfd6be4a8fe157c41cfcde16bdc7d53fc6b6fe1cfc5ed47c1fe1a5d1edb47b5ba4595e5f3249181cb638e3e95d143fb46eb323107c376038ff009eef5e0bc06270d392a71baf367ab0c442ac55d9ec1f0634bbed17e19691a66a76af6b7702cbe644f8cae66761d3d8835e6bfb5e18c5a786f763fd65cff28eb35bf689d679ff008a72c3feff003d709f15fe22de78fe2d3a3bbd36dec85934854c4e5b76fdbd73feed6980cb711f595524b4d7af919e2b1308d3691c4b162bc13b7b53169ca71181ed495f71468f2c4f9ca953998514515b190b45251530d4d3990514a28c55ecf521b40052d1499ab934d121834734a39a0f02b9b921cd765c6a496884e68c1a33466b4e5a6f61ca727b8628e94a3a6690d54e9a71260ddc4ef9ef4a493d79a4a2b8d61e2d9d4eac9214507ad380a6b75aeb70d0e4e6d4326928a2b99e1e3b9d0ab49051819e9452d6d4e9a339cee07de800d14038adb9209ea4ddd8701ed4d39a70634d26a2a462f62136989f852e4d251584a946c6eaa4920a28a2ae953821aa920a28a2aaad34d13ceee145145614e9450fdac80f3d79a51c0c0e28c518aea9c558cdcee149451597b28d8d15595ac145145384353393003da97268cd256ae3626d70a5cd252e2a1c4366145068acd5057bb3b1557c9a06334629547229fb454d4c3a7b1caeacae454529ea6929c60a1b9a293920a5a4a5a77e67a19bb863149df34fda0d348c1c55ce9a92d474eab8ec079ebcd251454469538b3675a720a28a2b5972f432bbea140e3a71451512a509234559a1726928a29d3a7188a555cb70a28a2b5725b18b414514540828a2945382e5dca946c028cd045254cd5ddc84ae29a4a28a5b9bc62921cb431e290529a8944c5fc4368a5a4a29c4d934d0a0d06928ade4eeac45b95dc29451495115614a5cc381a0f34da515a264b560c52529a4a990e3b8514528eb5307a9738a4831494ea434ea6a888bd44a5c5253c75ac6926d8ea0d231494add692b4a91690277414b494b5953f306edb077a51cd369cb5d3177d086211de929edd29959ca367a0e23a8a4069ddaaf72469a4a53495126d1b4360a28a5a749932128a728c8e948456b364a7a894f26994a0d28c90e407ad2529eb49557b85f41cbc114fde3dea3cd19a99489b5c534da71e94dac92737a95176014b8a052d69c8a2824ee1b8504d368acdcae2e5614514b8e2a5c5b434ec252d2515315dc1b6c5c5281499a5ad16e48b8a4c668cd008aa96821314529a4352877128a28aa1853d7a53297269d5f7968393b8e34d3d6826929c348d898e814a05252e6a12d4b9cae069cbd69b4034dea45879151d3b3ef4da16838e8c2945252d11dcb93ba14d369734955377210528349454ad018ea4228a2adb109451456515665b61451456971053a9b4b4a36426068029296b4724d5856022929734958b4545d828a28a6b42ae828a28aab92c29c0f14da5a51d052d456a6d2e69294b505a052d2515295807a74a57e94cc9f5a527dea9ec4db512928a2b2e5773441451456f7f76c170a5a4a5acada92c4a28a2b64c105145150f5290514515362d490a2969b4b9ada2d2464f5606929692b39ebb151d028a28a6b4436d30a28a28b895828a28a420a28a2810514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401fffd9);
INSERT INTO `productos_imagen` (`id_producto`, `imagen`) VALUES
(81, 0xffd8ffe000104a46494600010101006000600000fffe003b43524541544f523a2067642d6a7065672076312e3020287573696e6720494a47204a50454720763830292c207175616c697479203d2038350affdb0043000503040404030504040405050506070c08070707070f0b0b090c110f1212110f111113161c1713141a1511111821181a1d1d1f1f1f13172224221e241c1e1f1effdb0043010505050706070e08080e1e1411141e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1effc00011080200020003012200021101031101ffc4001f0000010501010101010100000000000000000102030405060708090a0bffc400b5100002010303020403050504040000017d01020300041105122131410613516107227114328191a1082342b1c11552d1f02433627282090a161718191a25262728292a3435363738393a434445464748494a535455565758595a636465666768696a737475767778797a838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae1e2e3e4e5e6e7e8e9eaf1f2f3f4f5f6f7f8f9faffc4001f0100030101010101010101010000000000000102030405060708090a0bffc400b51100020102040403040705040400010277000102031104052131061241510761711322328108144291a1b1c109233352f0156272d10a162434e125f11718191a262728292a35363738393a434445464748494a535455565758595a636465666768696a737475767778797a82838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae2e3e4e5e6e7e8e9eaf2f3f4f5f6f7f8f9faffda000c03010002110311003f00fb2e8a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a2a3b8952081e695822229666270001d4d00494647ad7cb7e3efda135f9f519f4ff000c4305b423e549026f95faf209e33c7a579c6b7e3af11ddadecf77e22d52e6e942061e7baa065bb68b01410bca0cd7d7e1b8331d522a555a8dfa6eff000dbef3cb96694ef6826ff03ee39efacadf7f9f796f16c1b9b7c81768f539e9555bc41a0afded6f4d1f5ba4ff001afce3d5f52bdb9d49b2eccd25cdd272724855f941f5c573775793359ca4b7cdfd9a8fc766dea33f5eb5ea4b81634e37956ffc97fe0931cca72da3f8ff00c03f50a3d774490e23d634f7cff76e50ff005ab26f2d042d39ba8044a32cfe60da07b9afca9bdbd952e2e021da3cf886067904723e87d2a98d4ef4279293cf867752a243823e95e657e1785376557f0ff8274c71526be13f5a11d1d15d19595864107208f5a5afcc5f087c62f881e1d5b7874ef14eaa904410240d70d246147180ad918e9c62be89f82bfb525dea5aedae8de35b587ecf7722c715f45c344cc140122800105980c8c63be6bc9c46475e927283e65f89bc6b27b9f58d14039a2bc5360a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800ac4f1f123c13ad61777fa0cc31827f80fa56dd607c46768bc09adc8ac148b29393f4e6b6c32bd682f35f99157e07e87c097ab135d4e56560c147cbb7be48c7b75abd7f1a2e9522c2928fdda28dc32a09d464c1c9ebc003f3acd957cdbdddb70777233d33228c7eb5b77a932e84cac58f9915b34784fbabfda1367a7bf3cfad7f4062e56f67af547c8d0d99c35fe1aec920126e2f48c7fbb581759369275ff00905a1cfafcebfe35d0dcc322cc85a329892f09c76c8c0fc33d2b0aee197ecae0c7cff672460772db94e3ebd6a71717c874d192beff00d5d946ff0099ee49e3f7f0ff002359d20e771e9e6b8eb5a17e8de74f85fbd3c5b7be40cd51b8528fb48209958f20835f278b8bbbfebab3d2a6d588a11b8c386e49518e98e78ad4d358ac964c3aacaa7ff1d8ff00c2b2a0e0c7c13f77ff0042ad0b5720db7fb2c0f1d7a27f8570c55cdd9fac1a4bb49a5da48e06e6850b60e464a8efdead550f0eb07f0fe9cebd1ad6223fef8157ebf3696ecef4145145200a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800ae5fe2b4c20f879ad3b6dda6df6b6e381b4900fe84d7515e59fb4d6a6ba57c3c1732ea096701ba54937e7120d8cd8e3bfcbc576e5d4fda62e9c6f6d51862a4e3464d763e55b0b112788a38ad561cf9d80acbbbe5c9e4e78ea07f915eb9ac43a73786d0c92fdaadfc8cc7242c891677365404c1fbc093ee6bc4fc09e28fed3f11c874cb592fe58938472cb95f6c027bfb75af4a9349f186a9a24562ba445a5e9d103b4794e1b924b12ce4eec924e7debf54cdb1f41d7a69cfe1ea8f95c1e16b283725bf73c675b7dee4b4688db8e36b6405fa73eddeb16fc40d23889fcb896307f7a3259b8c818fa93cfa57a76a7f0fcabb79fa83291d7e68ffc6b9bb9f085a090ab6a4783fde1fe15eb4f8870b3872c149fc8ba582a917793479f6ae5098a78adbc88241955328723ae338e8783d6b2ee1773f98492718e4e6bd39bc0ba6cbd750e7fde1fe1576d3e14d85e43b92fe727fd878ff9135f3f8ac742a36da7f71e953872f53c8ed45b865695d88c9caa8e7dbf5aeaaf2cec5f4dd3648e2c4a6e0aca029560a7660e73b7d46383d7b574d2fc1dbc94bfd82ee6665e42bc6b93ff008f0cfe1583e2692e340d26e7c33780fda2678650dcaecd9bb190475c3570c6a29d44a28e84f43f46fe19df47a97c3df0fdf42d2ba4da740c0caa039f900e40e01ae8abcbff0065cbf96ffe0ae845d6109046608cc726fdcabd73e8776e18f6af50afcf7130f675a71ecd9e941de2985145158141451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450015e59fb44c9349e1fb4d3e4d1c5fe9f3cbba676883ac6cb8db9e38ce4febf43ea74d9111d4aba8653c104641adb0f5951aaaa357b1138f346c7ca9e1b13db69b7a6c1574a585d563168be5601cf3c0fd38e95ea1f0d7c3875ad1e5bcd4eeee2e581c0f35b793f9e6ac7c4f8349b492eb4fb4b48619278e1765890282d997afbf4ac9f0778cec7c3fa0cf6ad3c0b2b21788cb26c5276fcb9cf233f4e9cd7d1d6c44f1187e7a6acdbfc0f3e3050a9696a731e37d26486ee64b468e2504f263e7f9579adee99aa89dbfe26623c9c0f91c7fecb5dc6b3e36f0bfd8bcd9354b486e725e65975159b273d893fa579d5f78c3c3f1c4cc7c476ae913b49b63957321cf4da3b0278c7d6bd2c3e25463693464e949bd11235a6a915dc76c75469247191b6062147b9238aec3c2d673cb185fb5dbdd0ced2c2dc601efc902b8997c6ba43dc79726bb605a4dd80c56311f5c2900827bf3f4e6bb7f016ada36a528b693c41a4a064001176809247a13fd4d6b5713071bf32fc05eca4ba1d0daf875a3bb86e52fd55a42191edc90147f781e07e55c5f8aee25b99d52f618b5582e19c486e62590f18c1191c575e6dedb50820b3b5d46d6fa59504513a308c2618852793c823afb577df07edb439a5b9d36fad2ce5beb699da1595158804f2533ee3f4ae49e315083aad735871a6e72e5d8bbfb38cf74fe0116d269474eb4b69992d17c9118743f3160075e49f9bb9cf5af4da4550a0000003b0a5af90af5556a929a56bf43d684796295c28a28ac4a0a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800ac2f1b788e2f0de8ef742ddaf6f1fe5b5b38dc2bdc3fa0cf4033c9ec2a5f1578934af0cd87db7569da288e71b50b138fa7d47e75f287c42fda174cb9f176ae935895805a186c04adc8207cea4af03713bb1dc0033cd54637df61a4dec79bfc7dd57e25c7ac5d6a9e24be26d25b8266b6b4bb29e48cedd876f04700679e82bc6b51bdbb96686e25bbb8b92aa84348de602c00f97273d338e73c576baff88f50f881adc5a7e9a21867ba90ac7670ab0dc554b060e7a73dc9ede9d767c65f0d9f4af05cb29f14bdc6a36ac649ac980dac49cb8c8e41ebd73d3b55d47296cf4474d35cba2479a5dc0cd3110caefc10243114e483bb271db07f2a8eca7921dbba7106f5311910127000207427ae38fe555a1dd2cc6dede379b059b2a0e58f383ea00f4ae8f43b04bab48c9b3896685b7c924b21dd29249e9e9d3a7a7bd70d4a8a2aecf470f46555e863e9c973f6395f62b5a23e2563b77374e39e9c7f3acfbd712cbfb98dd6103e55273b7d6bbf9346c405441138dc4ac85403d3d7ae3eb58d3d95c5b078d2511a4846fc8ca91ee3bd631c4c5b3ae597cd42c6258cb32cc915a4b306651b846769071db079ea6bb8f879f143c4de08f11e9dad5bdd1bd82090131dd02f8da0a103272328c475ef9ae6753b368b5233a4b6f700630f1c5b50fa718ebdff002a4b5b285a0961b92c6391095607eeb81c1fcf8fc6bd2c3d66d5933cbc5619c3747ea8f83fc45a4f8afc3763e20d12e45cd85ec42489c7047a823b303c11d88ad6af80ff00658f8d37bf0e7c411f84bc433993c3b75704485d4e6cdd801e60f45ce030e98c9fafdf30c91cd124b13abc6ea19594e4107a10694a363ce6acec3e8a28a910514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400504e29b23ac71b48e42aa8c927b0af12f895e3c4b88a4537f75a52da5c79aa54f967cb5c8dc4e7393cf1efd3bd5462e42b9c67ed91f11b4bb511786a055177672a99ee59f213cc53f2051c9e30493d38c75af91b4ef06789bc51ab6a375a65b25cc16ae59eeb2561727eeed2d8fbc3047b1a8be21ebbfdbdac5cb49732c8eb2b9334b2b399172319ea777539279af7ef0cf8b7c33a3fc27b1d3b4668cdb9844d70b7938f3247c0ce3a9c8da4639000c71c62b4f84e8517b23c2f42d47fe113f195bcda8e8335a4914062648dc9656e8644278e4023d393478b3c4b0dc4771069ff006c64bacb79b727e601bafd7d335af069571e33d56f2fadfc8b5b5b6886e96e5b680090b9e9c924e40fafa5731e28d167d2759934f796294a101648c92ac30318cfd6b29e88eea516ae91d3df78064d3f454be1ae5bbdec764b73341045b542b8cec0e3ef103af1d69de19b55963cbb202a7273d5b3d856768cfaa5d5b98e7b995eda1511b31c1e0f4527ae3e53819ec6baef0f5882e5155db6217184f98e067d7a75e7d2bc5c656e87d565b84ba4cd586d97c8dde5ee2c0e002401daa85f5ac76f14acb6714b34981bdb24a2e0e70338c9c8e4fa57456e3ccb6e41f948214753edc7d6a3bdd3676b65b828a91c84ac4c5865b18ddc76c6e15e24710d48fa77838f2d8e0e7b70c858dbac5133646231f7b8079f4c83c76cd5016abe600d186cf6f5aea7551742e7ca964880893661b6818185c71d4f1f5ef5877b1e4e2546407b8ea0115ee60f12ee7cce6383567a19be22d29b508ade7b32f26a909f2e7842852e9d15b2001c720e79afacbf638f8c875ad33fe105f176a3b359b475834ef3800658d571e567bbaed3d7920fb57caa917993a3cad32988e4988e188ef83f4cd561acea5e05f89369e20d175013182e56e6de43820e70c4363be0f3ec6be8e2e35207c46269384ac7ea6d15c4fc1ef889a2fc44f0adbea9a75d40d78b1466fad50fcd6f230ce083ce0f383ffd7aedab9da69d99cc145145200a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a28039ff001c78a348f0ce9324fa94d116653b2dd9c0697af1cfe35f07fc71d7f51be3349a5d99874abebc7f2842a485248c4671c9c0232067ef0f5c57d11fb576a10e9f7a92bdfc121fb060d89e1f9902e4374cb67001c743d6be2cd475a7796eedae26bb8ee2e6e97cd78a4c05556185d8080486e7f2ad6368c6e694e3d4e7e26513f9052118dc8eee84e4e7afae7f0fc2ba1f0a68ed75c9dcd1961bc6df9475c73ebd6b3748d2263aa4b697713a489205752b92a7383ec4fe35ed1e12f0f4fa7d8fdb2711c56b1219ae01e5feee739cf619e303af5c5671d35676a461c5a4b451058e4112b80181e70b9ea57b572daad93ff6acb31325dac792d2720e07438eddabd42e25b8884f06a314504eb7060f2236de531d72c38278e7e95c65e5b96b99a4bab362abcabf236e7043fb8c63f3cd72d7ac944f5b07849ca693f533bc3b6aab3949622c5090143e00619c75cf19fd2bb7d3ad214b4667590dc1750aaaa0a95c1c927af5c7e66b13430628e31bb7a46fbb0c9b932719c86ea7a0aecb4c855761552fbdb070b8001ef5f298faed1f7f95e1528ab96e0b63c6d50a31c0150ddd964020b64363238c0efce7fc6ba1b3b76cbeddc3048c95ea0fa6452dfd9819d9c9f6fa7d0f6cd7cf2c4b53dcf6da8ec79b6ad68d1b32a0014f53b0123fc2b067432485a562ca71b72fc81c0c633e95deebd108dd970c194fcacd839ae46fe03185321478b3f2c64f438ea703be6be870588e64785996196e62a2401cabb1452ac7705dc54e3807ea78fc6a69ec60d57c3f776037a5eb0ff42658b779ac07319e33c83c73c66aab80ab22a965eccca411b7b91ebf4a5d3afa682f60bd8b114f6afe646c0e1187439e79ec3f1afaec1565a267e7999e1aedb4765fb23fc50b4f01f8efecbad491db58ea2ab6f74c23036609084fa618e49f466afd098dd5d03a90ca46411d08afca9f88ba73595f5a788edd17cabf0266f281312ca796404fb60fe26bec3fd857c69aef893c39ac69dac6a0b736b64f1b5824936f9911b7065e79d8085c7a6715dd5637bbea8f9dd99f4ad14515ce30a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800aa7ae6a56fa468f77aa5deff00b3dac2d349b064ed519381572bc4ff006b0f13c3a7f84e0f0f2c8cb25f169a72bced8631d08ff698a8fc0f7a695dd8695d9f2b7c7df18dd78935a9ae6fa5746ba6f36658d77792bc054504ff000a807eac4e6bc8f4eb76d4135273a859db08e3594c72295333e701630a3af3ec3ad59f136ab7779aa4d34726d9195c3328c650e77038edcf7ab5e01d15b50bc8d4ab365872013819f41552d5d8eb8c123d1fe19786a3bd2b1a4f72b64258e7f21c8dd2488382db4738cf4f7af4bd10c9328917ecb75652ab24c91200cff36cce390540e33939c1f4ab1e164b7d174b0638e1530ca897ac4f312b0e08f7381c0fff0056a6a9716e96538b189fcc86db2264622391cf5018f048231cf4e7a50d5cd149f63cbfc4ba2e95a1dc5c4d66f3cacdb9c0965327979ebb41fe6493fad7213de6a174d34d713ef8e7c053d4900050a4f6e001ebc5757af489a94d70f7b7f1da8b7b669dd88eae3808a0f5c923f0c9ed5c149bed5e16570d2b39748c80db79ea41e0e7d0fa57978ab3d0fa4cb6ea376fc8e934841110be623a1e415c8181e99e79cf4c5769a3b225cfd9e559a39546e21e32181fa1faf7c76ae074c6cc071213b482d9500f1f8d759a433bcef73e6bc924b2052f2499f98fbfe15f2b8f8735cfbccba6d4525b1ddd837fabdc3195c37cc386ec3d49a967c89657d8c7202924939c74c67b62b9bb0d4146eba791184d2e152350aabcf600f419ea2accba8f99712982da5b7837bf968cd92173f28dd9e7a8af9e9d0926ec77a8b94933375f5f36699238a565e36b10300e07e992dfa570dafc513283148c8589dca5318f4e9d41fd2bb4d4a7431b6f9502724b3360600fe55c4eb2c8b2315f9c63202f2a7f1af732d5247166715186f7312e10285732ac9b80230fc8c7b7f88aaa0ec70a814a17cb9519dc3bd58b996de3ca3248cedc021b0178fc3a7eb50c92c8f8f324894e0ed046091e99ff003d6beb3093d51f0798534ef62ebd8dfebfa4cfe1f8cdbf9713c9750824ef77298c0edd5475f5e2b2fe0378eefbe1ff008fac75cb60aff677d934523955789fe575247d411d7902b5342b958b5685e7030cdb182f276e0ee2323ae0f5f5fa573ff157c2777e0bf11c3653c8b750496eb2dadc22ecf3233c0cf3d41afa18fbd1e7f933e36bc7967cafa9faa765736f796915d5a4f1cf04c81e392360caea46410470454d5f3e7ec43e3e9bc4ff000ee4f0dde4445ce8211124540a8d0be760e31f302ac3a73c7bd7d075c938f2cac649dc28a28a918514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400138af84ff0069af14bebfaeeab7e0aa45e7fd9e1467dceb1c40ae001d3249639f6afb2fe24df4fa6f80f5abdb494c5731d9c9e4385dc44846178efc915f9e9f185a0e1619beccd1451ab452ca6492498615d43741b4ab1e3e5c000751571ee6b496a79dda4d234779140d1b2dda88e4620e5543a9daa7dc819fcabdb7e13f84d6f6c5cc8f24104a499a68e2044718396c337dd3c7519239e2bc4b4396e27bab59a4993cbb46508aec3e62cc4f03bfa9cd7d6ff0517c387457d375095127ba80ef52c77b4793b9971c03990f3db22882b9d13972c6e8ee34fd4f49d434bba82deda58cc6c62992787cb21805c313ce0e3a679c8ed8af2df15ea3a5e97a345608ac563ddb0ccc0bb16ce4b050074ed8fcabb4f136a5e1fd12d5f42d11a42e419a77924df23f60cc7be7038e31e82bc17c5b7bf69bb933208f1bb976c05f7faf6a26cac353529596c61f892ea1b825dde2da002c33c92738201ebebf8d6669f2c43508c4327ee8b15432ed3d7819ec3a939cf155673e74c810ccd23bec58c00cc49e00c753d3d38e3d6a0b79eebcd8e095d89815846bb3a7cc73cfe673cd79988d4fa7c2fba91d369d3c6ad1f9824233c9ff0064376fc335b56f79e5aa0898ef663f26dcb228e849e86b9bd33cb5991e54709fc47a64e3a64f4ad7d3a49de02148f2a11e795da3a838c938ce39fa735e1d68a6f63e930f5e504acceaedb53440103970a1497d84638e57a75c9c679a967d433e582c55c92c029191803f11d7f4ac6b68e496369a67e1d8b6400a189e4e3d3af6156da1b85844be5b88d86199b9c923b7e15e44e9c14f447b70c5b705ccca9753a138561c377cf1fad615f112ca634704af3c9c2e4903fa8ad59e09c8000621d73903fc7e958376b2e40f2c4815be6191dbd6bd1c2c353cac7e26f131af9e5333c447dc6c707ee9e98cd448c0a33aa16451960781d3f3ab376938767119285b9639e9e98c7b55169a62ec11d61500ee6fba580e98cf7af6a95d6c7cb57945eecd0d32457994bc6a0a7cc9c723b1adff008bdbb5df879a46a86f2dccba51364f6e49f379395603a6ddb81db903ad719a434cb3be59db1c021f8e6b4b5fd464ff00841aead6568e4f32e55d0e79039fe9815f43869de9b4faa3e571d4fdf4fb1de7ec41e3793c35f15adb489987d8b591f649013f719b9423fe0581f46afd0eafc8bf0b5c5c69dacc12dbce6291a32f1b0f94ab1071f8e4707e8457eaff0083efa4d53c27a46a52c724725d594333a48a5594b20241079079a8aaaf152387ad8d5a28a2b118514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401c67c70822b8f84de2459a69e058ec5e512c270e8c9f32b03db040e6bf3f7e2bd9e92ba95acf07dbd6c1d4e7cdc19d9b92d93d092fdf0072715fa4be250ade1dd495d7729b4941071c8d87d78afce5fda13538af3c451e96b6b0430d85b436d1f951ed2db50659b9fbc78af470180ad8ce654fa0d5554f73cbedede58ef9606956dca4a01dc7250f43c77e95f44fc21f0b5e6b5616f72750922d9f23110e5c2f071f438fd7dabc3f44b2b34bbb63770f98b36d73893732aee20e0762707aff5afa57e064732e9f13946531a952c3a0ddd071c67039af5e9f0bd7549d494d597a933c7c57ba9167c51e149b4d77115e28942c7e74b2c7fc24b701bf88e40e0f1cd78a78834c5fb5b8964691f764b16c6e39f6e95edff0018e7d50449f6737a1b29e4b46098998312e8f8ef80b8cf182c7b71e55af23191e4c0081f6e4b73c8cf03af6ff39af4b01c172c6479bdb25f2bfea44738547ecdcf3db9b65b6bd12a4c51a01bd1a2930ea41e307d73cd3ac4c1b248e6490b31c267f80e4f5cf5ce7d4574ee98f30b90acbc90d905b27fc9aab75118f724adb5d47439c9f6e3f3a55bc3e5d6bffe4bff0004efa7c4ea3b53fc7fe01584f25d5cbb48e815cf98635e157d801d31cf4abf0c90189f33281b026ddf82dc8ebdb03038ac4f153d9cfae5f4ba7031da8902244e36950a02f4f5e0e7eb5cfce8be611e62e3190707049edfe7d2bc9abe1fc5abbaed7fdbbff04ee8715b5a7b2fc7fe01ea314de55a24b1731bc9b11491b07019b273d7a7ad48dacc91a1292a92ab95024c02c73f871fe4d791c980876cd93f782f38cf7e318fff0055466326455d801c063b79e38f5af2a5c069356adf87fc13a57163ff009f5f8ffc03d79f5bb8686412ba1902f055473d0f4cfd6b22fb50632ab3b4654ae5be52307d3835e79e433cb27d955e58e3192d8f7c67f3c52aa9590e1f7a8eac9c815a53e0969ff1bf0ff82673e298cd5bd97e3ff00eca6d4dd66c176116e2b947604718ce33e86b2af2fa5693cc24c8a31b49c91edcd416f13465048d19de8186d70c39f71dfdab623b6d90c4b35b85dc370dc3865278238ae95c23523b55fc3fe09c52cfa9c9df93f132ecdda62e57e52a70db9781e80f7acaf11afd9ad07952aba190a95cf423a8c7e35e8fe1dd36cfce024b388330c93b30706b33c5da7e9779a66a861d32283ec373e5a152c1a438009c6707907f315b4b20af4a2d73267154c7c2aea91e7be1804eaaaceab26ce5964e430f4e6bf563e17aea4bf0e7c3abac24b1ea2ba65b8b95908dc24f2d77038e339afcd6f855a469d77ab8fb4dd0814700b80549ea010457ea3da1536d19420a951b48e98c57998ba13a318c64629a6ee8968a28ae12828a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00c0f88b7096be03d766790a016132821771dc508000ee492063debf363e2349713ea6527b0892481029789b797ee5b23ae58939ed903a62bf4a3e2158da6a5e07d6acaf98a5bc96529775382985243023a10403f857e6efc52b38ed75a921b35996d2d9238d59b83f74633efdebecf85795d2aabae87357dd1cff87f79995522ce32db80fe11d4fd38afa53e154ed691e9f3a584b3d9cd3f92db5b94e0924fb71f857ceda3da8b56b666bf19b8dcac91b72b19254e7ebcf15f487c21b458e19aeed6f8130a84113b6d56c124f18fbc0f1cfe95f61557261277f2feb43cda93f7d1b1e38ba4f3af6078e780c6aaf19604a364f4e78ce0fe86bc6b5e07fb42ee577b7bb795d5de689b0172323681c1ce7071d302bdcfe25caf359dcbccd6337991248cc48ca8047ddff6abc17c4325bc6ef22a430a101879726e5552338072739c8ef5db90b4e9f33d2dff0000e6a9794bfaf228dcbfef6525da40cff7651f3e07a9edc76cd64df5d467529b4fb37378a5d7c9485373b9c0c8c0e7a93f5af59f85ff0006f5af19da8d7bc4174fe1ef0d91bfce7c09ee53fbca1b845ff68fe00d7a547af7c3ff0087e8d67e02f0e5a4b72235492f597e690818cb487e77e9db02be6b3ce32c361a4e1435b75e9ff04fa0ca387f19984b96841bfc97abd91f3dd87c23f89baec714d63e12b9b6472416d4196d828e3070c771cf3d076add87f664f888f6e259b52f0f41296c797e6caf81c739098f518aeb3c5df133c677e5c2eaf259467a25a01163f11f37eb5e69e23f10eb17662f3752d41a4180cef79236fe4e49c9ebc8e9e95f078ae32c4d4d537f823eee8f875898c6f56a457a5dff0091a9a97ecc9f112dd9fecda87872f081fc13ca99e39fbc98cd71fe27f847f123c371bdd5cf846ea6b5438335b3c7758f7210923f102ae5c6b5af6917cd0dbf886f95909db25b5e3ed6c1232083d3bd749a07c5ff001ee92ea5f561a843c9d97c824dc3fdee1bf5ae7a5c5356fef37f8339711c118882fddd48cbef5fe678bee4f35639242254054a3a95319c74c7d6ac6577b8595a4ca003cb1853823191e981d7d6be8e7f167c31f89f10d3fc79e1f8b49d4cfcaba943c61bb7ef40dcbf46cad79afc55f841ad780e06d62ca46d77c3ceb98efa1fbf002460c8a320af6dc3839edd2bea72dcf69577ef3f9ff99f238ecb2be0e5cb5a2d3feb667296de6446e0a7916e0c68ad106ddb81c7ddce7d3279addb7fb1c73becf36f6dd62c06394d8e47f206b9ad3dd0c6fb122dae140666e57dc7f9ef5d75a5cce20bc45b9b28a29e448a544030474dcbedeb5f5316a5aa3c4a978ff5e9f3363c35653422386f23713c88a617047e7f5aa5e3e8edce957376963f66b9b91b9c1c8ced214f19c6ee9d3af5ed5b5a05bc11de5c4726aa247b745f22453904f5c0fe58155be25dba2f8755e3b85591c34aeb9e55bebeb5cb8a8eb634a3539bfa660fc0c311d764dd0b32bab29006703d4fb0ea7dabf4b200042806000a3a7d2bf363e07c8f1f888cad13cb2081cc610039223240cf41e993eb5fa4964ed2da4323a84664525739c123a67bd7c4e70ad389e9d27a13514515e31a851451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140195e3096383c29ab4d2c8b122594c59d982851b0f249e95f9bbf1a248a7f185dccf8c1217ef6e230a07d7afad7df3fb4045ab4bf0b7546d22ddee65876cd2c2bd648d0ee618ee38048ee0115f067c40891bc6518beb7765596113cce4f7e707b02554e2bedb85292f675277d5e9639312f54731e1d57175188ad4972be5107190dd6be97f85908974bb43269f6f1c0a4c4ed21c067e724fe7dfb135f38c172d73adcb74f707cd9a569b620fe32c78e2bdffe1d424e9f1dcdb0914aa9789647fbe40c30233df040cf7c57d95757c334ff00afb8f326af346f78d2546d296395a3622264625763100e0b638c7b11ed543e0cfc3bd2f5285fe20f8ce258fc35627fe25d692af174ca71e630eeb91855fe23ec399b4cf0beade35f1bd9e9b35db416d7d1f99a8c28dfea23523781c601fe00c393bb9e95d07c5ef10c37fa845e1ed242c1a2e940430c51f0acca319fa0c607e3eb5f0dc499e4b0787faa527beffe47d5f0ce412cdb16a1b456adf65fe6fa195f107c6daa78aef258406b5d2632160b5ce030e32cf8ea7d3b0ae22f55a58a3937b0f28970bd892319f5e957ceece31c1cf39e955a6ddb1b381e82bf2ca952551f348fe83c0e0a860e92a346368afebef39ad67a1ae4f55562e32c38e073c5761a8085a61f68320887df31ae5bf0fa9c0fc6b91be576b76958a08d18065dd82c7079c67f0cfd2a25ac4aaf2b19d7f6d35a012ca8d1ee5528770270cb9038f506a0592154903ab33be0a946da17af04639e71f97bd58ba6b66b7540b334eb21ce4e536fcb80075c8c1faf15494ed2c54f43c1e8688ab23c4aaef32478e778d5cc4a8a88092b81918e09f7e2bd13e147c4bbef0c3c7a55fc46ff0041932b3dbbfcc554f52a0f18eb95e8726bcd4804f5e339c9ab566738196e3900f4ae8c3d6953a8a517a9c18bc1d2c4d274eb46e99db7c63f87763e1eb9b5f17f84e4493c29aa3062064a59c8d9c7fdb363c60fdd3c1ed5c9e94e4794425a36c76948917838fe127d38e07bd7ad7c16d6ad2e60b8f0378836dce8dac46d1a23bee11c8dc607f777607d0ed35e5daf68577e14f156a3e19bd70cf692ec8e561feb223831bfb65719fc457e9fc3d99fb78fb36cfc6f3dcaa580aee93dba3ee8ea3c3e2e96d238e0d1e29ae1c9ba84ab0cb28c90bec323bd33e26f9c742b89af2d88fb5ca2784aa8ca4581f2ff005fc6a0f0e48015912d65469a4088d03f08807ce48ea7b7eb577e23b3ff00c23d2182f16e023f93121007c840f7afa1adacac7ced35cb2bff0099ccfc192c9a9cdf60224778e45653d31b7238ea3804647b57e92694231a65a8850a47e4a6c5208c0da3039afcdff83d677335e5cdc6977315addc29b312b103206e3c8ec4061d3f9d7e90e9c653a7db99b6f9be52efda7237606707d2be2b3c569c4f5e8ec58a28a2bc3370a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a28031bc70243e0cd6fca7647fb04fb5946483e5b74cd7e777c5b592e3c5f7c968ea2046f3412e064edc6402793d6bf443c7723c5e0bd6e48da2575b09c8329c2e761ebed5f9cbf1523822f175d4535baa96c796901015491c63d32704fe35f6bc20afed4e3c53d8e73456097c1a255850c9b9588c9dea3a0c7bd7d07f0e0ff00c49c8589995f83b8073e8723238e73f415f3d68d93a8061f7f7e2438388db77047e55ee5e01bcf264b588bb8f30cb14b1b720b052c777fdf27f1c7ad7dbd5b7b099c297be8fa23e15e8b7f278735ed62c5a3fb7de96b5b4964e02c6a319c8ff689ff00be4579a6bbe02f1769f2b19b45b89941fbf6f8941ffbe727f315ec76be20d2be1e7c32f0fdc6ab0dc149618d0adb2038765321e091c75ae62fbf684f03419f32d75ae3ae2dd3ff008bafc531f058bab29cdf53edf22e20af9326a94534f7bff99e4371a76a303324da7ddc6cadb486818739c7a5576d27559d48834cbd909fee5bb1fe95f45780fe24784bc6fe72e857e5ee205df2dacc8639557d71dc7b827ad79a5d7ed35e028a4689acb5e6233cadbc473cf4ff0059fceb83fb322f791f54bc46ac969415ff00c5ff0000f359be1ff8cf506c5bf872fb693d645110fcdf1427c06f1b5ea096ee6d2b4f4040225b8dcfcf1d101cfe75dddc7ed43f0fd0ff00c83bc4048ffa778bff008e56d7c40f8d7e17f0ae8ba26b7a9d96ab2c5e21b4fb55a08624cc6b843f382c0670e3a66b7865987b7bcdb3cbc571ee6357484231f937f9b38bb6fd9e07d8218f56f1606899b212d6d1772938cf2c73fc23b7f3ad9d3be027822052f3c9aadd3282cde6dd2a03ebc228fe758c3f6a9f00467e6d175f62c3f8ede2fcff00d65761f0cbe2df837c7534b61a35ec8ba82a163697917972ed1d597921b1ec4fbd7652c1e1568a28f9fafc4199d5779556bd34fc8645f073e1d46aa17400e00eaf75293f5fbd48ff0007fe1e32b7fc48da36c614c77528fe6d585f10be3df847c237f369d0db5eeb573012b39b5da228c83b482e4f241e0e0119e2b1bc31fb4ef82752bf4b6d534cd4749493e513c9b658d09eedb4ee03f035b7b2c3276e55f71c7fda78fdfdacbef674d71f05fc3cade7695a8ea36132e1a2cb095430e9d403fad721fb52e8b3c767e19d7e410b4d186b0bc9634c6f2ca1d0fd32afc76dd5e9de39f893e10f0658db5c6b5aa0dd751f9b6b15ba19649d3b32e38dbee481ef5cf7c55bbb5f1afecf97baed9c12c51bdbc7a85ba4a06f409203ce38ced0dd3d6baf07ecf0f594a1a196271d89c5c52af2e6b6d73c1bc33746cee44e564890a10d2c4df700e092bd4e466b47e253c2de1e37221842b4216d66878de158e588ea33fd0d667851d32c4ca628dd183cb8ca84c10723b8ed5abe3d7f33c3dbede38e2966425601c2471940415f4cf5fc6beea7acd1e24a3695cc5f825e6c7af3c4f2e600b26e751932650fca7d3ef76afd1ad21123d2ad238d0c68b020543d54051815f9c1f044a0d62e0c018db2db3b4c8464e76f381df18afd1cd0248a6d0ec6680b185eda368cb673b4a8c673ce715f21c42bf7b167a187d8bb451457cf1d21451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145006478d63497c1facc722aba3584e0865dc0feedbb77afce3f8acb2278b6e616b859d3cc4df2e36f3f4ce01fc6bf47fc5e71e13d5cffd38cdff00a2dabf39fe2735a2f89e74b985edee434456389942638c9038c9eb8fa8f4afb7e0e7fc5f91c58be8733a404593779a5a407f76bc1f306492cc73c600fcf15ed9e081145e1cb990b8ff0056ff00348bc12c39dc7938c9e7e95e1da7bc6d7adb11913204aa58121b27a7e3cd7b7f8366f2f4895a6962f25a3c28dc01690e3681d073e9dc915f65885fecb53d0e487c68f75fda8e66b2f865a108ada4b8d97318658b190a216e793cf4af2ef0bdbfc2e9be10ea1abf8a9a17d5267996c4473b89d8796a536a038c6e279231eb5e9dfb4e037ff0c340649e589279d0b18c80594c2c719ea3af51cd79dfc19f843a578df499755d52fee6decadae4db0b4b755567daaa73bce703e6c6319e2bf18b6a7ae711fb32596a577f186d24b1127936f6b70f78ea3e558cc4cbcfd58ae3dfe95e4ba05ed8d9f89eda7f10e9a2f2ca2904b3daf9a63f3e3e7e5dc39527a66bf447c35e13f0ff00843469b4ff000ee99158c5221f30ae59e4383cb31e58fd4d7e77e95a81d1fc4d6fabcf696baab5bca1dadef13747205e8ac076a1ab02773d53c25e21f82fe26f15e97e1f8fe12cb6efa8ddc76c267d5e560858edce01e473577f6ddd3ad74f87c0fa469d1082d60b79edede20c48550615519279c003a9ed5cf27c77b7d3ef22b8b0f863e0c8a788874992cb63c6e0f0411d0fb8ab9fb5c6b33788bc25f0e35fb9863866d434e9ae1e38f3b559c42c40cf38e6b46d72b275b991f0c2c3e0e5b7c1ebfbff008811d9c9ad7dae78e058ee1fed4ea11366c456e9927048c7a9ae27f675b1d4ef7e3268034a5943c371e74f220fb9081f3927d0a923dc902bbafd9f7e05e95e3cd0dfc43af6af776f6c974f6ff63b640aedb429c990e78f9ba01d8f35f4ce81e0bd0bc09e15bd8bc0da3585bde98d822ccedbae2403e4f324396233f80f6ab85372b36272b5d1f0f789741d77e1d78fb6f89b43fb6c505d1904774ac6daf937673b87de53d7ebd47515de69de31f821e24d7ac6ebc4be01b8d03cb5dae34e9435ac878c191502b0c60fdd19e79cd5dd5fe3a7c45d1bc597b65e36f0ee9d3da6d28da55dda7948b83f7918e4b67d49606bcf3c73af58fc43d7ecd7c29e01b7d16f18046b7d38990dc313d4a850076e8077cd436a3f08f7dcf4cfdadd34b5bef06b6882dce9834b6169e41fddf95b86ddb8ed835ec3e115fb5fecba0498fde787ae73ff007c495e0ff1d3c31ab7873c2df0fb47bd86496e2d74b9566280b04769776cc8f4ce3f0af73f0acc6cff0065312caa51a3f0f5c0c30c104ab81fa9ae8a57f6ac97b23c0bc16970f2c49108f968caa38cac838ca9addf1d2463c30ab1c9b6d415065236b236cc151ed585e1888b2989a61146d1a2b329f9d48eebf87b8e95bdf107cd5d18105259c2a858c1182a14f248ef5fa0457bd1bf91e754dcc7f817f2eb7e74f1ed55b3944381c4a769e0fa751d7d6bf46b4c6dfa7dbb950bba253b41071c0e38e2bf387e09ca8baaed89a37636af9f3892a8d83dbb76c7d2bf46b44599347b24b8647996dd048c830a5b68c903d335f27c45fc58bf23b70db32e514515f3a7485145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514018fe3762be0dd6d94648d3e720671ff002cdabf3b3e24dcbdb789350b8bab05bb325b886090ae443950371c6416033823b8afd01f8b5ab45a2fc3ad6af245dc5ad5e145ce32ee362f3f535f9e5f145ccbe2cbb960db999b6ec192aa080786afb8e108370aaeda338f15d0c4d387973c652569155fe491782afd4e7b9c0ef5ec9e03d2edee5269ee16330cb1c51a451315f35e225b71c9ea723f01f97933c36969af7d9ad4981544716fea8c7680eff9e6bda7c0d6ad3e8ceb11920328212580e76aa8e481d73ef5f6adaf6327fd7f5fa1e7a95a68fab3e136a11ea9f0e749918891e087eccf9c1f9a3250fe3f2feb5d048aaa085503bf02bc53e11ea9a93daf88fc216d79f61bf9a16bdd2e618c07030c30463190848f76f4af3993f68af1ee8534b65abe95a5df4b6eed1ca258da290329c10769c751e95f9ce1386b178ead569e1acdc1ecdd9d9ecf5d0f4a7898412e6ea7d4f2824b6d5fe0c0e7bd67cb6f6ec01304473fec0af99c7ed65780113781edd9bfd9d4481f918cd51d47f6b0d4980fb1f826d223b7fe5adfb3827d7010576be0acea0ed2a3ff009347fcc9589a6f667d373db5b92498222d803ee0e9504f146cb831a10a3e50541c57c7facfed45e3fba5616561a25803dd60791bff001e6c7e95c2ebdf1bbe28eabb84de2dbcb753fc368ab07ea801fd6b4ff5471d4d5ea597ceff00907b68b7a1f77dc08ada013b84862ce0b9c2a83f5ae6752f1f782f4a94fdb3c57a2427a6d7bc8c91c7a6735f016adaeea7aa46e754d4f51bf95d810f7174cf8e0e46189ee47e559b246c8a8cea42b8cafbf38fe944787d2f8e7f720e73ee4d57e2d7c25915e0bff13697788a7eeb5b3ccbf86108a8f46f8a1f089098f4af1068f645f83b6d9adc1fa928057c38c3d29cbd6baa9e41424ece4ff013933f48f4cf1268fae586348d4ac6f94b2b16b5b85900c023f84f15c07ed27aa0b0f84d7f6e1b12ea33456718f5dce19bff001d56af8d3c2767ac5f788b4fb1d11ae22bfba9d62b76899918313d723918eb9af76fda275666d6740f04457b35f7f625a2bddcd231779ae1d42a963d4b6d05bfe075c78bc96385af4e119df9ba79029dd36723e1270970bb9d61608ceacfdc0e08fc7fc9abfe3df2dbc372bc1318ed3749e4bb91e66f4f9594fe22ab7842156902b79314728c892439c151c818f53ea297c6d7d0dee912c515ace04d64afe64a98db7264c32fb60024fe15ed493e75638a52bc8caf83af6f06aed737103a5bac5e54881727730c647b73c9f4afd23d2628a0d2ed618576c51c28a83d14280057e707c1a024f1033dc14999e396368f240521700fb7247e55fa3da4aaae976aab9da21403273fc23bd7c8710bbd58ff005ff0c7a3875a16a8a28af9e3a428a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00e63e2be9f65a9fc37f105a5fc0b3c274f99b6b123e6542ca723918201e2bf3b7e27cb6971aedd5cfd96658c1548e68c6d456c0c03f9313debf45be284822f873e2273b3034d9f3bce07fab35f9d1f12a5dde276f30cc1060cb195c94ce3a0cf38cf7c1eb5f6fc26ff7554e4c4ad5195a4a4d36a8c96f22f96d27d9d048727079ce7fad7bf7802d256d25a58ace28da4716b1346d905c0e7e5ead9e7d2be7bd1620af24f2d95c6c860df2305239c800fe6715f427c36fb0cba4a4f1585eb471403ed041e37f66f604ff009e2bed2acbf70dafebf23c8aadc669ff005f997356d4af7c3faada6bfa41637ba64fe6c719ca891324321f50c320fe14cfda1fc3163e2af0ddbfc5af07279f617d183a9c283e78241c17603a608dade8403dc9a6f8921be934e596eac6ea078e27695038c282d8493a74236f1ea6b9af863f10efbe1cf88aea2bcb637de1cd438d4ac3018a92399501e376d2015e8c07af23ce54f1184a91ccf06b9a50d251fe68ff005fa1d50a90ab1f6727e8788cc0839391556639072178c57d13f143e0a596af62be3af85122eb1a15cfef65d3eddff7917f78479e4e3fb87e65f43d07ced7914b04af0cd1bc7223157475daca475047635fa0e073bc266d4954c3cbd5754fb35fd231f632a4ecca726718c6053b58b34b3ba9218ee23b858d54b3a7dd2480481f4271f85014cafb140dc727a802a199235751e6175da19b8239ee3f0f5af1f3376bdce9815980073c7b520e4f4cfa54b6f1c4ecc2593cb0a858646771ec2a2270720f20f0457cbbeecd87a79a8eca1486ee0ad228248cf5a9acadef6fef63b5b4867b9ba9982c71c40b3b93d801c935f40fc3ef84ba3f80f498fc77f16ae2dede088092db4c2c1cb37550e07de6e38419f7e845635f1b4b091e69bf4409362fc1bd02d3e19f822ebe2a78b61db76f118f46b27e1d8b8c0201e8cffa2e4f7af35fb4ea1ab6a579aa6a0d24da85f3bdccae17ab1393f801c71d3157fe2578fb53f88de255d46ea27b5d2ad0edb0b207fd5a9fe36f576c7e1c0155f4cb6dacad3d95d3ac72949543633d3e41e8dc9ae1c2c2ad7aaf135b77b2ec8ceb4d41591d6783eda57be16f159409e7225cc3248e198282723f3f6a97e267db5f469daeefe0f26ec7da15634c79640e99fcbf2aa9e1a8ed90b5b4fa6dcfda219f74a4e788873b4fe639c7ad1f111ad13c3f71fb994832ab2123385ea547b0271f4c574d7b295d9c74ef295ffafcfd0e7fe0da1b8d4a682dc488f240ca1f38f9f693d7b6718fcebf4a7467326936723020b4084839e0951eb5f9d3f05a07b1f1f4d66ee0c3b5dd40185652995207d08afd1bb20059c20000045c7e55f199e4af38a3d9a2b426a28a2bc2360a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a28039ef894377c3cf110c649d32e30300f3e5b7ad7e71fc577371e279b7ce5406da8ac71b14e4f7e83273f89afd1df89471f0f3c4676eeff895dcf1ebfba6afcdef8b0c1fc5532108515b024dbb49181d4d7d9f0aff000aafc8e6afba286937b752c93450cab04575cb2b1dd8db8c0cfe55efbf0e1ef1bc35248b72a96f2edb79a246c3b28017807d057cf3e1efecf1a9c2278ee8c3c9604e091db18e71f4af6bf8526f96deda69e28da08dbf791b3e0b8cfcbd39e80e7dc8f7afb78b7530d2bf9799e5d6a49cb4474de349747b34d4c5a4b777fbc2f94d9c6e2bb43e77632395000ef9ebcd793ea8e6496793ec7f630640a6295be788e08c63393cf700e38af52f18a9bad299bcd1040662e238641b87704123a63f502bcaf514b785e548119d04842c9213b9476efc93ce7e9ef5e8e53171a6f5feb4399c5c5dbfae9f22c7837c59e26f026a4fa8785b516b70cdfbfb7954b5bdce3fbc9c73cf51822bd2ef3e21fc1ff8931ac5f133c36de1fd5d86d3a95b82518faf9883763d9d481eb5e4570d992498133157126e0b84e739c8edce2b2efd1172a5c4b2348c5c20caa83839e063a9c63dabc8c7e494a557dbd06e9cfbc4eea58876b4b547acde7ece3a26be86ebc01f1174dd4a061958e62b2103d0bc64ff00e822b98bff00d993e25404ac2746b8033f3a5e15e3e8ca2bccf51b358a4fb64111b619da92c2e5771500311df93cfe35359f8afc63a74a82dfc55e228d23218c435298211d704061c1af32b4f398c6cea466bcd6a7445d37b1e8363fb337c4799c09e4d16d573cb3dd3363fef9535ba9f003c2de1b8d6e7e217c45b2b489393040c91123d033e49fc16bc6aebc45e35d46de7fb47897c477702286943ea1332a824004e5bd71587e40694bcb867dbbb73b162d9e9f8d7972fed2a9a3928fa177823e829be2b7c31f87b69259fc2cf0caea57e54a1d46e55950fb966f9dc7b0da2bc77c57e2af1078bb58fed6f13df9bd9429f263752b1420ff000c68381f5f6e4d63ac63955187036957f9483d3815348a6de49a372c8e15136b8dc7b1fa0e79fa56b86cba3097b4aaf9a5e64ba9d11a56f6af142d23c0ac36a9df1c9b963e71ce33c9c56fd9b582c572ff006dbab5659636b689cf56e859be9d7e9eb585611da7da996f2736d1496fba3587e7fde6dca86c9ef8cfe35ae6f18dd0babc58af9a58554e0f318380381fc4076af5afcaf538e7194bfaf4f91d8e88d7f0dccd6d7179139d4e21e6c81b90082bd7b706a9f8f2f3ed7e1c125bdc4724280c29329c0700e33fa75aa1a5c4d269f7766862df3c7b56624fcbc74e3a0ea0d47e2983ecde1416db635d9f2222367b9e09ee726b97152b26ee69468a8f4fc04f81170f378dd669db7b947079e000a401f41c57e9459ffc7a447fd85fe55f98ff0004e716de2759414550183166c0008c63ebfcebf4cf479566d26d26560caf023020e410541af8ace57bf167a548b54514578c6a145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500737f1466107c38f11ca5257034c9c623196e63233fad7e79fc67d324b1d552e77473bdcc114fba21cc68f1eed98efc30249f418e2befbf8e932dbfc27f1048d218d7ece14b0cf42ca08c0ebd718efd2be19f8d5144fac410d8d94f240d0af928f2b3ba8c67764771c9c741d39c57a182c7d7c2465ec9dafb951a51a8f53cd2c2f93ed8824dec532a5cb8e8a000073d057bcfc3e7826d251ddc84539ea47b7635f3b58a5b9bd8d50e0ee2a371e411ebf8e3a8afa9fe0be9ba15c69245f5f5bdb49d8bcb927e51cedc71823a7b57ad4789f1d0838ab6be44cf094ad77721d6d2231b0460d2942e14484820f39c1af2fd5d1a19dda5c0049c57b9789b43d1209925b7d6a036e91b24914736ecb13b8b7ddfd38e475e6bc8bc5d0e9fe7116f7a5d5467e68fb75aeaa1c6f9861938a8c5fc9ff99a53ca685677bb3969a64c8477db95dc4371c6320fe5cd526b98999d55d88da5980ebd38cfb671f8543a832f252e99cae38ce38e83f2a5b5825ba6fb2a3177ce4316c291863ce467a679ae5c471e63d3d611fc7fccf5a8f0d6166be27f87f915aeacee9d3cdfb392a4e01c8193edebf8551fecad4dcfcb6ce4b7070c071e95d5da4eca4c0c7ce49a2589b31e4a0520f1dc1c8ce4633ce7a9ad3d361dfb90dab6d505864f5c7a1af1f13e206362bf871fc7fccf52870861a7f6a5f87f91c55b786b5f9df647657386f95b120e9f4cf38a97fe10dd684c04b6735bdb03b9a5655f957d48ce7a62bd52c01865678b4d9559b0a0ab9c03ea3f0ad19cbf94243a7ca4afca10b6778e98e9dbdf15f3f57c43c7f3d9538fe3fe677c782f06e377397f5f23c5ee3c29ad0b68a7f21a46932cc3cc5ca8c0209e7be6ab2681ab2924da10075cba8faf7af5bd5216112c5f6368e46c28c1039c76c0ae7ae11949558c0007058fdefc2bb2871e636aabf247f1ff00330a9c2184a6edcd2fc3fc8e3edf45be522436a323be54fd2aef96f6e3320518eb8606b69d642cc7cb29df0011c567df4332a30d8194aaee19e993c7d6bba1c618d93b72c7ee7fe6613e16c24637bcbef5fe44fa35eda4772e666678d90c6ca13208ff0039a87c5daee9434a36f68b2c6cce4863d03139cf5c8e6b2e06647da0164c7cc08e39aa5e213a60d1650f0c82e84aad0e0e10af70dfa74af4a19d626bc2f2b2f91f3b8ccbe961e568dc93c05ac0d2f5f7f3ec1ee705849083f7baf03f1c57ea8e91b7fb2ad3cb88c2be4a6d8cae0a0da38c76c57e4c783ee645f11c134d9025386e3b63dfd8d7ea6fc2c7793e1af86a4937ee6d2ad89df26f63fba5eaddcfbd71e2eb4ab423293ee79e959d8e928a28ae12c28a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00a9ace9f6dab69377a65e4624b7ba85a1914f7561835f9eff11f48b9b6b3bfd327e6e346ba92c9d9bb056619f539c679f5afd13af90ff69fd05f45f8a53ea105a25c5b6b56a2e560276a34a9b524ce463b29e7bb9ab87635a52e591f1f5c330ba1b708e1ce31c1d833c923bd767e06f166a16aa2059958018c950315cceb76778f2bcdf67d8049b195028c1392075f63f954d6973136af6e96f6ab6ec218e1f2c2fde70a1493ea49e7f1a85a3b1d705ad99ea173e2eba31b6161c498ce5335ca5c6b8e6f6613c48cb342d12b119280919603d400df9d4b1bfee81f503b81fad646a11235d1dea81cf001c11d79efec7f956757667ab864ae8a22e99a499604dc83e6ddb32428eb9f4152c57f2176936c7f36391fcbdbff00ad4db3b89f4c9aea0386175088260bc663deadf9e50534c012ed47dcce1d48e4104023f4fcab827667a54e535d4e8b4ebb9d6d23789712866f30e01182381eb9e0fe75d6689a95ecd2798f0c6770e38c735c569e4798308814671d7f0aef7c396ad3de42ebb02aaed60bc6ee7209f7ebcd7cfe63caa2db47d4e57ceda499d7d849746d86ef25439db9284f51f5ebcd6ec2db6d51dd37ed500829c8ef9fe5c532c2d13ca5c1000e471903d0d5db91b201b02316c796adc927ebed5f2329733d8fa1a8d276392f11dd4f6f7015530accc07c81b3c7ff00af8ae0b56d5751b6bc66431a285dab888607bf4aeeb5fb536d6eaac15da570f8e061b1cfa03c9c579beb01c4b2348f8ee1718ed5f49965b94f9ccd1c94b72bbf8a75801d0dd32e480bb635c63b9e9fe735877baadfcc19a4ba2029c0c63927d00fe7525cc2f2be2242c4fcdf2f40319eb546f616cb48ee88491803af3cd7d15268f0ea5ec44d753ec666776ee3be6b23579da7db080142f4cb7f3fd6a7b9320ca2b1dbcf24e39ac6bdf95f19c9f5c75af6e8b7c87ca66124a563abf85ba10d7fc79a5688b3053797515b872c1400ec01e4fd6bf55743d32cf46d1ecf48d3a11059d9c090411824ec450028e7d857c1dfb06f83adb5ef89a75dbc942ff62406e6388360bc8df229c7a0f98fd715f7ed6d55e8a278fd6e1451456230a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800af14fdb03425bef8796baec716fb8d22ed5feb1c9f2107db7796dcff0076bdaeb8ff008cde1cb8f157c36d6345b38965bb962df6ea5b6e6452180cf62718e78e79a7176635b9f9c5f1174f86d75469e5f3144885d0a30c16238ebd8673fe15c558238d4625551e6161b472724f4e95ea1e3fb3b9fec643770f97796aef6d3c64804329c119f63c1af3499a38ec2da48462e96690c9267e6fe1da3f99fc689dd48ee56b291dc690fe65a2318a42839f95c7ca3bd55d596345dc312a2b67e6f9413cf4fce9fe14b9926d0eff004e864f2a4be10c625db9daa8fbcafb6484ff00be6aec9673346c56332151c12704fe1d39acaa6c7a9867aa672f79b5d43a386901cb601fe7565613f658a75752ccc40456cb2003afb039e3e8692f2d9d576496ce198020e096e063f0e878ff000ae87c1fe0dd4b59d2b55d452582d61d3153cddec773991b6a8007e2735e7d46926cf5e17724bb943498de5b8b5b74c192560980fd4eec0cfa76aeefc33766dd8ed0c319dabce58e718cfebe95c7d8e9a5e47134c919c6de39cfe5d6bb3f0bdb26f5558fe41825867775fe75e1e61c9286a7d16571a919f63d43489830523715c738e79ff1ad0bdb70235e17ae50b82704f6e3b77acdf0fb84b5562bb49c920f51c9a8fc47ad186d89560c4305f93af240e9f8f5af988e19b7647bd8895a57660f89e7b60b245ba26cf511fca5493939efe95c1ea51dbb48ec14364f5241ff003d2b73597f3df7aa94dc77918c93fe7a5614f033a9675e475553818c0c67f5af670d4bd9ab5cf1abcb9ddda30eec485764409639caaf6c565eaf8458936825131b548c64f526b53539a44cc4b844ce085e33f5f5ac6b93fba3b4fcdd89e99afa2c2c56e7cfe36a3774b439dbcdcd21693e51fc5ec3dab25d5e4bb1b3be36d6eeaee042ec540207e63bff009f7aafe12d22f756f1559695671acf75733c7142b9c2bb3b00bcfa735f434fde491f118b5cb367d8ff00b0a7c2ebcd2e1ff859179308a3beb47b5b5b747c975f339761d0636600ebd4f15f58d60fc3ff000be9be0df07e9be1cd2a010db5942130093b98f2ec49ee5893f8d6f54ce5cd2b9c890514515030a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a0f4a283d0d007c23fb4669cb1f8e7c65f6580bc4d7ebb999c128c630c40ee4124f1dbbd7cd4f1b021496009e07ae7ff00d55f447c71d5650bab5f5bdfa793aa6a9793c03790cea24c070d9e576803d8f15e096111bbbc2a9b00126eca6769f5e0d54d6c8eea4fdd3d5be1c786e0934833381e76ccfce30323d71fe7eb5e9a969a7d9e99b5ec2db76d5058a83bb8f988ac7f00c0b069b0fc843151db26a7f15df9b5b6994020b7403ab7033cf6ff00f5d454d15d1d145a94f959caea7a58d4b4cd43528de1805bccb1888f59490cc71e98dbff008f0ae5f4dbcb9864fb3c6a56da47469ed839db214ce377d327f5a2f2f65835159ed5d90e0b05c8604f43c74eb9f7a6d8ee91de460abbb2c18800fe15e162a6eefb1f5d83846314badffe18d6813cf95ae544600c93b580e148e83d7f5aebb4253146b22b01cf5ea4d73d62b0c8205b7825475c89017dc18f623d38e31ed5d9e97a46a37532c3e4fd9d1c1db2b8c0fc07073f957cde371118e927647d360e5c89cba9716f58af940e1c9218e36e4f4cd52bb82eee832468fc82bbcf1cf6ebd6bb0b0f0bd8c107992ee9265c72c3a11ed50eb96425544485711fcde606da54f6e3d2bc759c5372e5a4be6cde1fbe97bece19b48106c69cb919e47fc081c8f6aa1abc16f1c2536eedbf773dbd6babd4e66899f7731e79caf4c77ae47c4174d287fbea00e33c7f5e6bbf095275649c99b57a70a74dd91c1ea8d999813c66b1eeb6852338cf6ad6bd19762e063af7ac6ba19f9b00fa73d7dabedf090d11f9ee3ea6ad983adcc7688491f31cb62bd73f635f0edbebbf1a34637722ac76acd76aac397312ee503f1c1fa0af17d558cb76c4838e8302bd7bf655d4a4b3f895e1c7fb4797b7568631952461c3230e0e070c473eb5ee5057bfa1f238995e5767e938a281457398051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400567f896e96cbc3ba95db32a886d2593730c81842791deb42b8cf8dd7a6c7e15ebf2aeddf25a9817271cc8420ffd0a9adc0f82fe2cea37f65a558694b15a1b5458eee22583cbb9901dae48f9940c9c741bdb239ae13c2d6e65d6d23563b891e60e07e0303d73fa5769f1416de4f884fa53ea5145009d6de49e32a8122180ca06793c76ea7af7ac4f8756f14fadc92c10f931172c8bbb3b47240c9f41deae5f11db4b489edda44420b040846428007a572bf106f374a2dfef2281df1f9feb5d8ee1059027e5014939e3f3ae4355d16f2fae6492e1b62b0cb2e7e6033ffebae7af2e58dcedc052752a9c38b7b993f78237c64282bce3be3d8f15d5693a1c738596e0b08a341f2aa8240e0718a78b4b7b1236a06653b7240e95a36bb5c28da1b9cedc57c9e3ea4deda1fa2e5d85a76d753adf0fdad8d9a66d60456ce0c84658f1eb5d55aecc162abbc8e1b1cfe75c56933c6318ce558861e841e6ba9d366924906cc84dbd5c00723ae3d457c0e3a9cdc9c99edd6a692d0de0ea1029eb81d6b3b508b862763718cfa9a95275e51c927db8aa97d3129cbf41f7bdbd6bcca516a471d38352393d5525f36662f2f96c0ecdea030ebf2f1c74ae23c471aa90b8c8fd40aedbc43728622c4839276f3deb85d4a0bdb8bc78045b0ab619c9f954f3d4d7dae53194da66d98558d3a3a9c7df6e0c180279e3359ed64b2af9921c05f9b00e3247ad74faa582da21dcc1db1c9c715812c87cb658f893076fa1fad7e81858dac7e6b8c9f35d9ce78a231e5ab46aa1148cf4041ff3fcea4f02ccde75e40a583b40ec0a8cb02172369ec738e69fac5b81632b1604c8fbf04e369e2b3bc2122c7ae5b872f1ab36d7656c1da783fa1af628fbb55799f3589d533f56be1ec3a85bf81342875699a6bf4d3e0173231259a4d837673ce73eb5bb5cff00c36bff00ed4f87fe1fd40b6e33e9b03b1ce724c633fae6ba0ae496ecc905145148028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a002bc7bf6a1b6ba9746f0ecb0dc48628f555f32d0121672119c138f4d87820f5f502bd86bc7ff006ab8dd7c19a45fac9244b6baaaf98ea384478a446627b001bad5477435b9f03f8e5a0d5fc4f7b7524f1c1e465e5f3a5ded23960382064e492d8ec01aea7e1743109d8c44101cecc46791ea4763fe35c3f8aed0daeb37a1c6e61391b1befe47623a8e49c8e2ba6f87576193600e825631e7393c8273ebd01e7e94efef33b60b4d0f73b4b45bab32b701954ae650a9927190412473918eddbde99ad22855c46588505988db919e33fad49a6dc6fb48a640432ed4dbf52060e3a76e9e959faf894de4a259648a2202a2ae7e6248f98f18e3000e7fa573d682946c76e06ab85447377d1a099d94b16603033c0fc296d51f7a856c1f6a8eed3c9966757dc59ba60e14630300d411cec8a70d818e9d6be671d49f2bb1fa165988574759a5c96d6f0b4ac4c8d82c7b9381cfb9ad7b1bd0702363b58e720faf35c0c77a4a84e403db1900f1ff00ebad6d3ef5d1db0372b6dda4e739c723dfa75af93c5609c9393dcf7fdb4676491dd1b83e482870f9f4c81eb9e7f9555d46e55b3e5286240cee0704551d3c5c4f1617083dea3b9914cad6cac5255c9ce32707d3b7e1ef5e651c2394bd089f2d3d5985a8b42a443332361b98d41efdbaf1cd44ecab642085028243300c5b91c7527b74a875202298991dd76860003927ebc5496f20601d811bb1cedc631c7f3afb4cbe1185ac7cee6739548d9b39ed6ede49556251991b8519c64f619ae367492295a395424cac43aa9c85e4e3a5777ac9dc5d6350c98c12477ff38ae22fe071ba6453e5e4066030013d3f515f4f424d493be87c9558a71696e63ea03e47598ab48c095c7523fc9ae52cdfc8d411c31cab8c7b735d84ea3e720104820f3c7e15c75c295bd90a8e77e3e84d7b2eeb959f3b5ed767e9dfecbba85bea1f04f421049bfeca8f6ccb820c655db0a727a852bfa57a75794fec9d64d69f0334292589239aebcd9e4da854b65ca827d4ed5519f402bd5ab0ab6e77639a3b0514515030a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800af38fda4eda79fe0eeb52dac51cb3d9f9576ab20f94f972ab367db6839f6cd7a3d617c41d3c6abe06d774e2a5bed1a7cf1800649250e29adc68fcc8f88315ce8fe239241292d329795629b7305627ef3763838e47439ee299e059d96e93ca3f2ee18dc7a73d338e78addf894904d36977f7304463961591e388956299e4163d7b8cf518e6b8ef0fdc347ac067568b2d9da1b247b0fa0f5a726f9ae77538e87d1fa0043044b24e58b38c038c39238078f5e7eb5a3ab5bbac2ed26d1b6301589dc012791cf3e9df9ae6bc3129bbb58e59644c05cfcc48191c826badbb781ec439ba84c2e159189400861f7c7d58d6753446d875ef6879bea4fb667e36c8ac73d48f6aceb8bc58c0ddc0ea48f5ad2f1638b6ba659776ddc4160a303d09f4cf4ae4a69d279b76f202f61debc9c6461cb767d5e5d5669d91b16b2b4c498f7e3001c1e339ce7a71d71f85755e1eb62fb1e5f9bb8c0e95c6585f292b1b00a4f603815d57872ec6c0c2419c0c93fddcf1fe7debe631b4e528ed63eb303521cdbdcec6eb505d3ee2d2d5e26db3a06570df74162bd3f0350dd48214b96999770c0790b00000320fb7a7e55992ded92912dc5d4a2232802366caefea00ef8ef8ce2a2d6af81b376ba6054f270480b920ae40e49edf9d71d2c236d591bd5ab14b577650d6d9268768602461bb7a1edcf191ed54b4c936178dd0873c124f39c5477ae4152bfea766d299e983d46466aaadc7fa4614313d171d6be870949c743e731f5149136ab3011152cdbc72b86e3dc7bd719af43b2473bd4367396fe7eb5d1ea57d6d15b34b2dc460212a42f2e1b83c7e75c1eb1a9c97d724ee658c9e9dcfd6bdda51d4f98ab2d082f2ecedf901da17afb7e15cc591dfa82173c17c9c9ad7d41f65ac8492481c64527c3dd366d63c5da769b6d1a3cd75731429bf3b72ce076e7bf6af596f147ced7776cfd4ef857a77f647c35f0de9b98c9b7d2edd18c7f74911ae48fa9c9ae969b1aaa46a8a005500003a014eae76eecc028a28a401451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001583f112ff0051d2fc0dad6a1a4da9babeb7b392486209bf7305feeff163ae3be315bd41e9401f9a7e37586f3c21677b1b0102b32233afcc07de00800723774c0e47a5799c7244925a2f96cb30662e77e41f9b80147dde87eb9afa23f68bb13178b7c4f67656b25c449ad497325c6ccc4bbe1188db18c10c65fae2be6e7291ea28b32b88f700ed1e338cf3b474ce2aa7dcee8c95933ddfc057714b02a3299640004182bcb1395fae013f4c74aecfc472d9d9f86c5bddc64c2aea225518efc0e33c0f5ae13e13593b59095d0fcca554601233dfeb8fa704d749f10ef23874d102ed8d73f2edede951515ce9a0fdfd19e6fe36d55ceae63b81b6578965518c7eedb907f1183f9560497486d63682764983fef108c87438c638eb9ce79f4aadaeea0d348165daefc29973972aa30aa4e7a00001ec0566413013600639c85c739af3ea534dec7b30acd24ae7556771bf956c9ed8ee6ba5d1eef7c7960b91dd8f4ff38ae16dee76c619b3827e418e0e067f4adcd3aed8025c0040e46e008c715c13c3739ec51c5fb357b9dddadc89404bb31b14fba9cff9e94c96e0470e0c62463c6e2a4823a8ea7d40e6b06def02bc8cce880ae4b1c9233fceb3754f10dbc16e22840970c49024ca8c9e38f6f4ed44708913533094b6372fee8244cc0003716ea39c9ac09f5b30a3c96c893153825d801dfeeaf56c573baa6a72de302d316cff0000e02ff8d46ccab0a93bc5c4636ae3eee3924fae7935d50846279f56acea750bebb7bb93cd95dddce4b135401dce36f6cf029f237cbc6011c7bfbd3631ce7a003807f9d775086a8f33112d0a9abc805bf5c86607ae722bd07f64dd2e4d5fe3a786a0895488ef5676c8ce1630643ffa0d79b6b0d8644c8e724d7bc7ec156104df1b6de6b80736f637324243606fc05e7d46d66af4766fc91e054776cfd0a1d28a0515cc6614514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500159be26d5e3d134896fde279d832c71429f7a591885441f52473dbad69579e7c7cbd92dbc1b1476b70b6f78f771c904ac48f2cc677678f52157fe054d2bb03e44f8fbaa243717ecd73149717b7b3cd33c594df872a09e4f2769c13d88af08b3d3e59b5a86d9eda4899995955b20e18020e0fa8e7f1aea3e2b6b4351d65a1b80c0c402fcb20c8c718ce3e63f974ab9f0e6d2db50bfd15922965bc492517f24849057a201dba01f99ab7abb1d71565a9eb1e1db68b4ed192dd8121d022a94c9562086391d383dffad705f12756637ae8b931a70573c57a0ea5722295d961548614237051bcbf2a7241e9f2e3f015e29e2eb9926ba6990ab0de723b2e3a67ebfe3436ada9a514dcae8c6bdd40cd6ad6ce8b24692bcb130c0f9dc00771ea40dbc73c73eb5422925deac13951d941e31ffd6356af6c8432c42d9c5c1783ce6f9082a4a6e61ea76fafb1a8619505adc23db12ec01470c405e9c91df233f9d70b4e5b1ea29f2e8f4268cbcb22cae4844da0316c81e809e993fd2aedb6a1b63330706551c296c16fa71db8ff0026b21e79995d84ff00ba6c0603819e7191edcfd334c80852fb663819dbc03ce3f4ef428584f1093b17a4d42f2e8ecddb831daaa0f423da98d204895ca9de4f0470011fe41fc693cc3023452431979402adb06477041f5350afef2239dcafc6dcf423a7352d2348ca4cb2f2a392233b11792adf78f3dcf7c531d8eedd202acc320e7fa55611b21cb9046dc821b8356e0b4925049523b0e7f9511895cedeac1e46313809f348701c8e5877c7e9f9d22a048f043671838f5a490ac4cca159dc70401d315a3e1fb65bbb9845f4cb0db31c305520f718c9fa1fcabb28a57d0e2c4ceeb539bd611fed21821da1719ed9af7bfd8eae6cf49f108d6dae01b8b5b88c30ec91b7caff00f8eb1e7b54f3787f4cb8f861ade9f6b68aad004ba1b47cee17a827a9fa570ff052f56dfc4d0dabc212deeb7a32a8c0192060b67dc0c57b187a0a355736aa4bfe01f395eab9464e3d0fd3a078a2b88f825ac9d63c036b1c8f7725c69cc6c2792e7ef48f181f3e7b820a9cfbd76f5e55483849c5ee8da325249a0a28a2a0a0a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800af9abf6a6f15dac5abcb626fa58ce9d6e142c670048f827dfee9527a74039cf1f46ea7790e9fa75c5f5c3aa436f1348ecc700003279afcf9fda37c5cfa9ea37625431b5f49f68757e5e3247dcddd957246319e073daae0ba974d5e4791eb376b2dd5edbabdace269f0d384e4e338da48e073f53815ebbf0874a920b28ee6475c6e05b7ae4bf1dbdfbe7ea2bc6f4695e5be49276fdd2ab13b9b3c0192064fb7d6bdafc35e32d2e3b036763a6dcdeb229da18900b81c7caa371c9c0e08e0d3474bbb35fc7725d4b66969671c923b31212304b7e95c2e87f0af5ef145dc6649edeca2963332f98f9664076960a3d0f1cd7d07e0bb1d404315f5fc76c6dcc5b4da242a1bcc76e4973ce006da393f2e4727af337135c6996eac25b4d3668cc9f6881c85945b13f247fc580486279ce4e4e7355caada931aad6913c9b5cf04693e1fb719b97b9930caccc0a3118c74eb8cd79feb921242c2a102120a8231d78c7ad761f1075eb696f905b6a0248604652a1b83f5038c01c0fa579edfcf1b48b207f30b0cb065c6d393d3f0c56536a2b43b29ddeb2645b4049cc88ce4fdd39c6d6cfa77e334e7897ce6f211976e015639e71cf3c75e4d2daba8ba8a69e36785719556da587d4e7f3a7a288e40e59be4190579193eddab95b763a2314ddec3e28435b97dd1704f04fce0e339c669919f302aca19e35c81c919c0e9e83d6a49e216f2c89710cab3a0f986ec15618eb9f6fe755a394c5bc15565618507b739c8f7a46a9ab58b50ef9e448238cbc9b49e473b40c93f8007f2a3732ac2ee72b221284938c6483fd6a152eb2b488db0853f3212382391ebeb9a7b18e524b6e5c01b406e0703a7eb4fa0d4b51d2aa25b06cab1c329403907d7dc7a7d2ae684eff270b8c94c1e491df8f4acfb831f9636c6ca78c8e4823eb52d8ee575f90aaf5ce3fad6d49da4635b589ef9f0f6f60d42e67d30dc4452e6036ee157ee865e320e41af19f26eb42f1ccd000a1ad2e5896fbbb002703f957a3781aebc88adaebe543163b7be4015ccfc77b616de379f54b667586fe08e54503ef9206410467a57b6a5fba52eccf9c9c6d55aee7d79fb32eb3e76b77d1bead2b5bdfda472c36b2e02b4cbf7dd3df695040ecb9ed5eff5f097ecd5ad417375a16a37716574dbe85d4898ab2e498cfd400e4fb8183c57ddb5cf98c57b45516d257230da45c3b0514515e79d0145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500739f139913e1f6b9239c04b3770776df980caf3c7702be11f8dde113a46a51c925d8d41e78a39598a98e4cb139db80576eec2f6eb5f74fc598bcef875ad2e7005b1761b436e0a412307d40c57c85fb475c5bda5ae8f79265a036b0bb43bcaabed65273eb95c8c67ad6b0f859506d491e156de1dbdb8bd5c2aa0f33aef5650d8e84a8c03d3df915ef7f0bbe0978b358782ed8d869d22dcb4d2c7757321324649030501c1272704827a8e840f1fd235a4b5d552fa12210d2b4b2e3901c827cc00654004f1b71d0702bebef869e33d22c2d965fec9863c5b0883a64c87612c231939391d3683d3e94d2d3436a93696843e27f86bab4c5ac9bc4f696b0c491c92416f6e16525482026f63b87de209fe25ed8e3c2fc67e0cb0d3e14b9d775cbdbabeb9527cb9e62a1a3538000c03f747d4719f4af72f1df8cb475f1869f1c5a8eb462b081ae5b4f8dc470b6e6382ccaff3942b8da7231dfa8af15f889a8787b58d685da5a25b31565ca8f940624e4a8e9d39f6cd3b69a914a52bab1e65acd868b1c28f67630232ab33091d8f987e6c7de3e98c7f339c0e327915549f2dd37f4da836b723231d3b678fa5745e29d7e4171369e92cbb4607ef3e5c1cfcc33d70727d3803d2b8f033712bf2912b1f941ddb7d3f0f7ae7aa91df1a9ca89a225641b53631c8fbb91b0e413efd6a59916048fcb904c5930ea14a98db2460fbf4e7dea9a38598ee6cc678c91d3b62ad08ae1ac8dc1ded02384675c1c3104aae7df693f81ac5a37a73d342577deb86c264700f739f5ff1a82e14188b893386fba7939f5f6a94c3318bed255c46ce4248c38623048dddc8c8fcea0014c65a41b58631db3f51fe150d58df9f996a4eb2868238bcc2c14602e3a03c9fd735080c5c94623fbdedc52411c8f70a88ab24a7e51195fc2a582ce5ddb0b63046e2b93c1efc75abd5a324fde09252093092a807ddce7f3c524132e54b1ddb78c6ef5eb8f7ad34f0e6ad7a07d8b4cbe998a8660223927d07ad48be0ed7a19375c69d3431ff00b6369c7e35508b4f609cafa36757e0790fd988966011595f6900e307b77e7fcf5adcf8c96d697fe0bd2f502cd1c96fb9328305c93df8ec39f5e2b95d0a0d4ac0092078e49948023cf5e704fa74ad0f1b4925c68a5c31f29b21222762a16ea4fe5fad7af465ee38b3c5c4d3f7d486fc0ad55aca4bcb69216f2a5478fe51ed9c03edd6bf473c0ba89d5fc17a2ea8c5775dd84331dae1c659013c8e0f5afcc4f87e4c5f6b68a574621b943c6e507907bf5fcabf42ff00667f134fe2af837a2dfdcc1e4cd6e86cdb08155fca3b43281c60803f1cd4e25b7421e5739e314aa37dcf4aa28a2bcf350a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a28030be20dadd5f782359b4b270b3c967205c8c86f94e57f11919ed9af89be38dd2ea9e09d1cda491ee68cc2a1946e65c8f9771e011c9c938e3ad7de92287428c010460835f047c56f0ecdfd89ae69914e8afa15ecc0a9e3f76242a5bf54381d89ad69f5438ee78cf87eeee5eee0b68985cdac2a30704ed1d4039ee3a6071c57ace93e2ad3f4495b519994ee09b72df7986e5c28fa1c7a735e2abf65b5bd778819430062936e0018e78207ff5b1d4f5a5b9d4ee65b9f31264548785040249208c807a0e3f0e29dec8df7d0f5ed67e2958eafa9dcd8df6fb69d64f2d5b72b265491c30ea339ef839ae3bc457cd36e76b958c4498c15e707392bc8cf5031ee78ae0982bdca3941d7047552b8e3f4addb8d4f3a20d327b149c46e1edef1b76f09ce53838c65bdfa0a519df7294790c5d62cf51b311cd78922f9f12ca8c5f2769276e71d33b4e01c1aa722931abb095e46c05073d3b1e9dfb7d2b4353d6efef34efecc9da364f315da5232edb14aa8c9fe1038005416fa8cd1e88fa6b2c4f6ff68f38e07cc1b6e01cf718ce3ea6b196e36d396fa093db4b6eb199d9d63772d1c9ced75c952ca08f552292daee6f2ded9267587787dab9c330e0363d704f3ee6a163b8c30998ccb9c003240c93c7ebd3de8da2291658c6e8c632541e33db9ef50d1709d9e869c1303e5a3b79906d6658fccc056dbcf5f7c67d715b9a646b3ac6b3a2911e576151f2f39e98f5ac3d32d5a56fdec60b632b8e091d3f1e7fad76da169836fddc9c671d6b4a71ea7639d96a5db3b5b5640258234525573b01ce7803deba1d0cc363a8b0482de08c42482e01fa60566c9a7858a3dc81ca7cc1997a11fcab97d7b5796d6668964dbc1e028c907d33cf4ad1d9231d64cf43d7fc6f67691848fe69e104ab46390720f03d2bcffc51f12f56d7ae374fc45bb1b57ae3fc6b9c4866bf4cc9bd487c92e38207bd623810cf22a90e55c818e87af358b9be85ca2a07636dac42d2b1824dc8cd81bd30dc746ea477ab3e2fbff3f448e1461be460a0c87031ebefc57102e18329c642638181c7e5cd5fd42f924b08d24dce18800673b40c127ffd58aeda535c8ce0afabb9d27c3583cdb936c8c8aec7cb258ee5dc780700f726bf50740d36cb47d1ed74cd3ed61b5b5b78c247142bb5140f415f9bbfb386876fe22f1ee93a55d42f35bdddfc693a44092635396c770300927d326bf4bd46d5007414621fbb1472adc5a28a2b90a0a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800af8c3f6bed15749f1c6a372a408b548a3ba58fb16da11ff54cff00c0abecfaf02fdb4fc309a8f812d3c491c3ba5d2e531cc4704452719cfb384fccd5d37690d6e7c1da9a5bea57b6ff0067babbb9b9f25125471d1b9ce18f01578cf1ebf5aca9a161398e4223390a72b8c9f5fa56cbea77967a995b3945b88cb46cccaad180d8043285c1c95ef9cf19e9592ba84aaabe6c48703cb67272d8f4fe5f95292364d2644efc9848e037193d2b534e912f34d6b3ba995655c2db87036a2f258ff87d4d63c6cc673182bb9cf048c714bff2d0e08257b8f6acd3e566e9a9a2c4d65190cc92b3610e3e5ce081dfd3ff00ae2abdad9dcdd65a28449847639f970146e272782703a56da6f984573a7c0cf332ee988e7690a492723a7ca58fb62b9e984916d21c95238edf5e2a9f9184d72bd4d1d26dee7554974cb6b2b792e006b869db08d1a4684b649206d0013ea481d6aa8530cbe5ba167c74278fad431cad6f219ade668dc0c30e84e7a8fa5395da67f31c33c8dce6a5a2e9c969dce83468dda43b941766e770e735e9be1d84240ac4738c62bce7406093aa8e42b6306bd234f9fc98959c80a062ba22b4369cfa0df165f8b0b6fde332c7824a86c64e38af37b457d4ef48ce1646e1b3d1719ebe98f5ad5f1aea2da85dcd6b04a5b8c9c7a67a63d2a99dfa6d86d95163ba9d46df9f2523ce318f7c7e43deb9ab4f5b236a2b4bb2bebf7210fd92dc948a318ebc9f5c9fc2b05706400a8e73800fe153dcc9924c8ebcf41daa95d4a32a0a32be3041e838a98dd9955ab660e46f5cf2075da3b55e7b9822ba8da3b8dd136402ebf36de832074359702c8ee554e71d7d2aee976d25e5dc76b0aee77ff673d7af6fd6ba29b6b439272e6d4fa7ff0060fd0e79fe21b6a86d6630d9d9c9234aa06c47701543679e417c63d3d2bee3af04fd8b3c296da3f802eb5d6b4bb86fb509fc9669815578621f2141dc659fe6eff415ef7575e579fa18851451588051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140056678af45b4f11786f50d0efd49b6beb77824c750186323dc75ad3a2803f28be23f8727f0d789af346d460786faca5759a19542f6ca9cf420f07fe0431d78e4ac2d5ef2e046b2a27ca482e4e38ec4f6afd09fdad7e0537c48d307887c371c69e25b48b618890ab7b18e4293d038e704fd0f623e08bdf0e6afa36ab369baada5c6997f0315782e6328df88355277d4d17bcca7e5491baa00b943d41c8eb4e8964804cc62591df80c7f879eb5afa6e957379711c11a26f6e090dc0faff009ef5ed5f0b7f66df1978ada2babf81b4bd3db04cd7085323fd907e66fc0007fbd512945e874a8492e6d9799e31e1b0d70e63b53325d3294d88a5b23ae78e9cd64eb363241a9c966edb5924c1f94e5b9c671fe35fa65f0b7e097823c050c72da5825f6a2b826eee50121bd557a2fd793ef5f397edebf0ae4b2d561f887a359b7d8aebf77a988d00114dc05727d1c71fef0f56a9845adc9af5a33492fbfb9f2348abe6108c48c775c5481d1590a83b40f5e7a7f8d31c060db78ee3279c7a7eb51f43c1cd51ce9b4ce9f459a38a58f63ef5c1383db93f957537facc76ba69e4938e0f7ae074997ca90b3024e3802b511a6bf9e28921694cafb22446f989e38c73eb44aada363ba9d3752d62ef872ca0d5a7babd9639a410299a62abf75473c73c93d318ef599ad6ab777d72cef1e198f403000afbb7f641f84f6fe17f0c7f6eead6b1bdfdd03e5ef4ce3230c467b7f083dc6e3d08ad8f8b7fb357817c69e6df69310f0deacf93e75a463c990ffb71703f15da7eb59463cfab26b55f66fd9c7e67e78a5bc73c28b2394959be624718e7f2ed51cf6aeb95dc0ed1c60e703af5e86bd97e22fecf9f123c19249249a2c9aad82e48bbd354cc98f565037afe231ef5e517b6d708ed04a8e8e3828576907dc1adec92d0e74d331e3d913fef149da795cfdefc7b57a6fc08f0addf8f3e2059d9431326e9577344bcc69c027e8a326aafc3ff0085bacf8b6f523b446b867236dbda46657fc71f2a0f762057de3fb3bfc22b1f869a199658a23abdca6d9990e444bd7603dce4024fb0c70399a73d6e8ba94a54a3ef6efa1ea1a6595ae9ba75b585942b0db5bc4b1451af45551803f2ab14514ce50a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800ac9d7fc33e1df10204d7343d375355e17ed56c92e3e9b81c56b5140181a1f82bc1fa1c9e6e8de17d1b4f93fbf6f651a37e6066b7f028a2800acef12e89a6788f41bdd0f58b55bab0bd88c33c4491b94fb8e47d4568d1401f9c3f1ff00f674f16f80f59bbbfd134ebbd63c37b8bc1736d119248938e2555e4119c6ec60e33c74af108e36491a364018f0438e473fa57ec6e0563ea5e15f0c6a5319b51f0e68f7b21eaf71631c8c7f165343d4b8cecf547e54681a64d772c56f0c70172fd643d73db8e4d7d55fb38fecf7235dc3aef882dae228461b74f11899c7f76356c3007bb9c71f74771f58e97e1bf0ee952799a5e83a558bff007adace38cfe6a056a62b1746eeed9d9f5e71872d38d9f7ff00223b7862b78238218d638e350888a3014018005494515b1c00466b3efb43d16fa4f32f748d3ee5ff00bd35b239fcc8ad0a28020b3b3b4b38845676b0dbc63a2451841f90a9e8a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2803fffd9);
INSERT INTO `productos_imagen` (`id_producto`, `imagen`) VALUES
(84, 0xffd8ffe000104a46494600010101006000600000fffe003b43524541544f523a2067642d6a7065672076312e3020287573696e6720494a47204a50454720763830292c207175616c697479203d2038350affdb0043000503040404030504040405050506070c08070707070f0b0b090c110f1212110f111113161c1713141a1511111821181a1d1d1f1f1f13172224221e241c1e1f1effdb0043010505050706070e08080e1e1411141e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1effc00011080200020003012200021101031101ffc4001f0000010501010101010100000000000000000102030405060708090a0bffc400b5100002010303020403050504040000017d01020300041105122131410613516107227114328191a1082342b1c11552d1f02433627282090a161718191a25262728292a3435363738393a434445464748494a535455565758595a636465666768696a737475767778797a838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae1e2e3e4e5e6e7e8e9eaf1f2f3f4f5f6f7f8f9faffc4001f0100030101010101010101010000000000000102030405060708090a0bffc400b51100020102040403040705040400010277000102031104052131061241510761711322328108144291a1b1c109233352f0156272d10a162434e125f11718191a262728292a35363738393a434445464748494a535455565758595a636465666768696a737475767778797a82838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae2e3e4e5e6e7e8e9eaf2f3f4f5f6f7f8f9faffda000c03010002110311003f00fb2e8a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a2a3b8952081e695822229666270001d4d00494647ad7cb7e3efda135f9f519f4ff000c4305b423e549026f95faf209e33c7a579c6b7e3af11ddadecf77e22d52e6e942061e7baa065bb68b01410bca0cd7d7e1b8331d522a555a8dfa6eff000dbef3cb96694ef6826ff03ee39efacadf7f9f796f16c1b9b7c81768f539e9555bc41a0afded6f4d1f5ba4ff001afce3d5f52bdb9d49b2eccd25cdd272724855f941f5c573775793359ca4b7cdfd9a8fc766dea33f5eb5ea4b81634e37956ffc97fe0931cca72da3f8ff00c03f50a3d774490e23d634f7cff76e50ff005ab26f2d042d39ba8044a32cfe60da07b9afca9bdbd952e2e021da3cf886067904723e87d2a98d4ef4279293cf867752a243823e95e657e1785376557f0ff8274c71526be13f5a11d1d15d19595864107208f5a5afcc5f087c62f881e1d5b7874ef14eaa904410240d70d246147180ad918e9c62be89f82bfb525dea5aedae8de35b587ecf7722c715f45c344cc140122800105980c8c63be6bc9c46475e927283e65f89bc6b27b9f58d14039a2bc5360a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800ac4f1f123c13ad61777fa0cc31827f80fa56dd607c46768bc09adc8ac148b29393f4e6b6c32bd682f35f99157e07e87c097ab135d4e56560c147cbb7be48c7b75abd7f1a2e9522c2928fdda28dc32a09d464c1c9ebc003f3acd957cdbdddb70777233d33228c7eb5b77a932e84cac58f9915b34784fbabfda1367a7bf3cfad7f4062e56f67af547c8d0d99c35fe1aec920126e2f48c7fbb581759369275ff00905a1cfafcebfe35d0dcc322cc85a329892f09c76c8c0fc33d2b0aee197ecae0c7cff672460772db94e3ebd6a71717c874d192beff00d5d946ff0099ee49e3f7f0ff002359d20e771e9e6b8eb5a17e8de74f85fbd3c5b7be40cd51b8528fb48209958f20835f278b8bbbfebab3d2a6d588a11b8c386e49518e98e78ad4d358ac964c3aacaa7ff1d8ff00c2b2a0e0c7c13f77ff0042ad0b5720db7fb2c0f1d7a27f8570c55cdd9fac1a4bb49a5da48e06e6850b60e464a8efdead550f0eb07f0fe9cebd1ad6223fef8157ebf3696ecef4145145200a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800ae5fe2b4c20f879ad3b6dda6df6b6e381b4900fe84d7515e59fb4d6a6ba57c3c1732ea096701ba54937e7120d8cd8e3bfcbc576e5d4fda62e9c6f6d51862a4e3464d763e55b0b112788a38ad561cf9d80acbbbe5c9e4e78ea07f915eb9ac43a73786d0c92fdaadfc8cc7242c891677365404c1fbc093ee6bc4fc09e28fed3f11c874cb592fe58938472cb95f6c027bfb75af4a9349f186a9a24562ba445a5e9d103b4794e1b924b12ce4eec924e7debf54cdb1f41d7a69cfe1ea8f95c1e16b283725bf73c675b7dee4b4688db8e36b6405fa73eddeb16fc40d23889fcb896307f7a3259b8c818fa93cfa57a76a7f0fcabb79fa83291d7e68ffc6b9bb9f085a090ab6a4783fde1fe15eb4f8870b3872c149fc8ba582a917793479f6ae5098a78adbc88241955328723ae338e8783d6b2ee1773f98492718e4e6bd39bc0ba6cbd750e7fde1fe1576d3e14d85e43b92fe727fd878ff9135f3f8ac742a36da7f71e953872f53c8ed45b865695d88c9caa8e7dbf5aeaaf2cec5f4dd3648e2c4a6e0aca029560a7660e73b7d46383d7b574d2fc1dbc94bfd82ee6665e42bc6b93ff008f0cfe1583e2692e340d26e7c33780fda2678650dcaecd9bb190475c3570c6a29d44a28e84f43f46fe19df47a97c3df0fdf42d2ba4da740c0caa039f900e40e01ae8abcbff0065cbf96ffe0ae845d6109046608cc726fdcabd73e8776e18f6af50afcf7130f675a71ecd9e941de2985145158141451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450015e59fb44c9349e1fb4d3e4d1c5fe9f3cbba676883ac6cb8db9e38ce4febf43ea74d9111d4aba8653c104641adb0f5951aaaa357b1138f346c7ca9e1b13db69b7a6c1574a585d563168be5601cf3c0fd38e95ea1f0d7c3875ad1e5bcd4eeee2e581c0f35b793f9e6ac7c4f8349b492eb4fb4b48619278e1765890282d997afbf4ac9f0778cec7c3fa0cf6ad3c0b2b21788cb26c5276fcb9cf233f4e9cd7d1d6c44f1187e7a6acdbfc0f3e3050a9696a731e37d26486ee64b468e2504f263e7f9579adee99aa89dbfe26623c9c0f91c7fecb5dc6b3e36f0bfd8bcd9354b486e725e65975159b273d893fa579d5f78c3c3f1c4cc7c476ae913b49b63957321cf4da3b0278c7d6bd2c3e25463693464e949bd11235a6a915dc76c75469247191b6062147b9238aec3c2d673cb185fb5dbdd0ced2c2dc601efc902b8997c6ba43dc79726bb605a4dd80c56311f5c2900827bf3f4e6bb7f016ada36a528b693c41a4a064001176809247a13fd4d6b5713071bf32fc05eca4ba1d0daf875a3bb86e52fd55a42191edc90147f781e07e55c5f8aee25b99d52f618b5582e19c486e62590f18c1191c575e6dedb50820b3b5d46d6fa59504513a308c2618852793c823afb577df07edb439a5b9d36fad2ce5beb699da1595158804f2533ee3f4ae49e315083aad735871a6e72e5d8bbfb38cf74fe0116d269474eb4b69992d17c9118743f3160075e49f9bb9cf5af4da4550a0000003b0a5af90af5556a929a56bf43d684796295c28a28ac4a0a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800ac2f1b788e2f0de8ef742ddaf6f1fe5b5b38dc2bdc3fa0cf4033c9ec2a5f1578934af0cd87db7569da288e71b50b138fa7d47e75f287c42fda174cb9f176ae935895805a186c04adc8207cea4af03713bb1dc0033cd54637df61a4dec79bfc7dd57e25c7ac5d6a9e24be26d25b8266b6b4bb29e48cedd876f04700679e82bc6b51bdbb96686e25bbb8b92aa84348de602c00f97273d338e73c576baff88f50f881adc5a7e9a21867ba90ac7670ab0dc554b060e7a73dc9ede9d767c65f0d9f4af05cb29f14bdc6a36ac649ac980dac49cb8c8e41ebd73d3b55d47296cf4474d35cba2479a5dc0cd3110caefc10243114e483bb271db07f2a8eca7921dbba7106f5311910127000207427ae38fe555a1dd2cc6dede379b059b2a0e58f383ea00f4ae8f43b04bab48c9b3896685b7c924b21dd29249e9e9d3a7a7bd70d4a8a2aecf470f46555e863e9c973f6395f62b5a23e2563b77374e39e9c7f3acfbd712cbfb98dd6103e55273b7d6bbf9346c405441138dc4ac85403d3d7ae3eb58d3d95c5b078d2511a4846fc8ca91ee3bd631c4c5b3ae597cd42c6258cb32cc915a4b306651b846769071db079ea6bb8f879f143c4de08f11e9dad5bdd1bd82090131dd02f8da0a103272328c475ef9ae6753b368b5233a4b6f700630f1c5b50fa718ebdff002a4b5b285a0961b92c6391095607eeb81c1fcf8fc6bd2c3d66d5933cbc5619c3747ea8f83fc45a4f8afc3763e20d12e45cd85ec42489c7047a823b303c11d88ad6af80ff00658f8d37bf0e7c411f84bc433993c3b75704485d4e6cdd801e60f45ce030e98c9fafdf30c91cd124b13abc6ea19594e4107a10694a363ce6acec3e8a28a910514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400504e29b23ac71b48e42aa8c927b0af12f895e3c4b88a4537f75a52da5c79aa54f967cb5c8dc4e7393cf1efd3bd5462e42b9c67ed91f11b4bb511786a055177672a99ee59f213cc53f2051c9e30493d38c75af91b4ef06789bc51ab6a375a65b25cc16ae59eeb2561727eeed2d8fbc3047b1a8be21ebbfdbdac5cb49732c8eb2b9334b2b399172319ea777539279af7ef0cf8b7c33a3fc27b1d3b4668cdb9844d70b7938f3247c0ce3a9c8da4639000c71c62b4f84e8517b23c2f42d47fe113f195bcda8e8335a4914062648dc9656e8644278e4023d393478b3c4b0dc4771069ff006c64bacb79b727e601bafd7d335af069571e33d56f2fadfc8b5b5b6886e96e5b680090b9e9c924e40fafa5731e28d167d2759934f796294a101648c92ac30318cfd6b29e88eea516ae91d3df78064d3f454be1ae5bbdec764b73341045b542b8cec0e3ef103af1d69de19b55963cbb202a7273d5b3d856768cfaa5d5b98e7b995eda1511b31c1e0f4527ae3e53819ec6baef0f5882e5155db6217184f98e067d7a75e7d2bc5c656e87d565b84ba4cd586d97c8dde5ee2c0e002401daa85f5ac76f14acb6714b34981bdb24a2e0e70338c9c8e4fa57456e3ccb6e41f948214753edc7d6a3bdd3676b65b828a91c84ac4c5865b18ddc76c6e15e24710d48fa77838f2d8e0e7b70c858dbac5133646231f7b8079f4c83c76cd5016abe600d186cf6f5aea7551742e7ca964880893661b6818185c71d4f1f5ef5877b1e4e2546407b8ea0115ee60f12ee7cce6383567a19be22d29b508ade7b32f26a909f2e7842852e9d15b2001c720e79afacbf638f8c875ad33fe105f176a3b359b475834ef3800658d571e567bbaed3d7920fb57caa917993a3cad32988e4988e188ef83f4cd561acea5e05f89369e20d175013182e56e6de43820e70c4363be0f3ec6be8e2e35207c46269384ac7ea6d15c4fc1ef889a2fc44f0adbea9a75d40d78b1466fad50fcd6f230ce083ce0f383ffd7aedab9da69d99cc145145200a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a28039ff001c78a348f0ce9324fa94d116653b2dd9c0697af1cfe35f07fc71d7f51be3349a5d99874abebc7f2842a485248c4671c9c0232067ef0f5c57d11fb576a10e9f7a92bdfc121fb060d89e1f9902e4374cb67001c743d6be2cd475a7796eedae26bb8ee2e6e97cd78a4c05556185d8080486e7f2ad6368c6e694e3d4e7e26513f9052118dc8eee84e4e7afae7f0fc2ba1f0a68ed75c9dcd1961bc6df9475c73ebd6b3748d2263aa4b697713a489205752b92a7383ec4fe35ed1e12f0f4fa7d8fdb2711c56b1219ae01e5feee739cf619e303af5c5671d35676a461c5a4b451058e4112b80181e70b9ea57b572daad93ff6acb31325dac792d2720e07438eddabd42e25b8884f06a314504eb7060f2236de531d72c38278e7e95c65e5b96b99a4bab362abcabf236e7043fb8c63f3cd72d7ac944f5b07849ca693f533bc3b6aab3949622c5090143e00619c75cf19fd2bb7d3ad214b4667590dc1750aaaa0a95c1c927af5c7e66b13430628e31bb7a46fbb0c9b932719c86ea7a0aecb4c855761552fbdb070b8001ef5f298faed1f7f95e1528ab96e0b63c6d50a31c0150ddd964020b64363238c0efce7fc6ba1b3b76cbeddc3048c95ea0fa6452dfd9819d9c9f6fa7d0f6cd7cf2c4b53dcf6da8ec79b6ad68d1b32a0014f53b0123fc2b067432485a562ca71b72fc81c0c633e95deebd108dd970c194fcacd839ae46fe03185321478b3f2c64f438ea703be6be870588e64785996196e62a2401cabb1452ac7705dc54e3807ea78fc6a69ec60d57c3f776037a5eb0ff42658b779ac07319e33c83c73c66aab80ab22a965eccca411b7b91ebf4a5d3afa682f60bd8b114f6afe646c0e1187439e79ec3f1afaec1565a267e7999e1aedb4765fb23fc50b4f01f8efecbad491db58ea2ab6f74c23036609084fa618e49f466afd098dd5d03a90ca46411d08afca9f88ba73595f5a788edd17cabf0266f281312ca796404fb60fe26bec3fd857c69aef893c39ac69dac6a0b736b64f1b5824936f9911b7065e79d8085c7a6715dd5637bbea8f9dd99f4ad14515ce30a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800aa7ae6a56fa468f77aa5deff00b3dac2d349b064ed519381572bc4ff006b0f13c3a7f84e0f0f2c8cb25f169a72bced8631d08ff698a8fc0f7a695dd8695d9f2b7c7df18dd78935a9ae6fa5746ba6f36658d77792bc054504ff000a807eac4e6bc8f4eb76d4135273a859db08e3594c72295333e701630a3af3ec3ad59f136ab7779aa4d34726d9195c3328c650e77038edcf7ab5e01d15b50bc8d4ab365872013819f41552d5d8eb8c123d1fe19786a3bd2b1a4f72b64258e7f21c8dd2488382db4738cf4f7af4bd10c9328917ecb75652ab24c91200cff36cce390540e33939c1f4ab1e164b7d174b0638e1530ca897ac4f312b0e08f7381c0fff0056a6a9716e96538b189fcc86db2264622391cf5018f048231cf4e7a50d5cd149f63cbfc4ba2e95a1dc5c4d66f3cacdb9c0965327979ebb41fe6493fad7213de6a174d34d713ef8e7c053d4900050a4f6e001ebc5757af489a94d70f7b7f1da8b7b669dd88eae3808a0f5c923f0c9ed5c149bed5e16570d2b39748c80db79ea41e0e7d0fa57978ab3d0fa4cb6ea376fc8e934841110be623a1e415c8181e99e79cf4c5769a3b225cfd9e559a39546e21e32181fa1faf7c76ae074c6cc071213b482d9500f1f8d759a433bcef73e6bc924b2052f2499f98fbfe15f2b8f8735cfbccba6d4525b1ddd837fabdc3195c37cc386ec3d49a967c89657d8c7202924939c74c67b62b9bb0d4146eba791184d2e152350aabcf600f419ea2accba8f99712982da5b7837bf968cd92173f28dd9e7a8af9e9d0926ec77a8b94933375f5f36699238a565e36b10300e07e992dfa570dafc513283148c8589dca5318f4e9d41fd2bb4d4a7431b6f9502724b3360600fe55c4eb2c8b2315f9c63202f2a7f1af732d5247166715186f7312e10285732ac9b80230fc8c7b7f88aaa0ec70a814a17cb9519dc3bd58b996de3ca3248cedc021b0178fc3a7eb50c92c8f8f324894e0ed046091e99ff003d6beb3093d51f0798534ef62ebd8dfebfa4cfe1f8cdbf9713c9750824ef77298c0edd5475f5e2b2fe0378eefbe1ff008fac75cb60aff677d934523955789fe575247d411d7902b5342b958b5685e7030cdb182f276e0ee2323ae0f5f5fa573ff157c2777e0bf11c3653c8b750496eb2dadc22ecf3233c0cf3d41afa18fbd1e7f933e36bc7967cafa9faa765736f796915d5a4f1cf04c81e392360caea46410470454d5f3e7ec43e3e9bc4ff000ee4f0dde4445ce8211124540a8d0be760e31f302ac3a73c7bd7d075c938f2cac649dc28a28a918514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400138af84ff0069af14bebfaeeab7e0aa45e7fd9e1467dceb1c40ae001d3249639f6afb2fe24df4fa6f80f5abdb494c5731d9c9e4385dc44846178efc915f9e9f185a0e1619beccd1451ab452ca6492498615d43741b4ab1e3e5c000751571ee6b496a79dda4d234779140d1b2dda88e4620e5543a9daa7dc819fcabdb7e13f84d6f6c5cc8f24104a499a68e2044718396c337dd3c7519239e2bc4b4396e27bab59a4993cbb46508aec3e62cc4f03bfa9cd7d6ff0517c387457d375095127ba80ef52c77b4793b9971c03990f3db22882b9d13972c6e8ee34fd4f49d434bba82deda58cc6c62992787cb21805c313ce0e3a679c8ed8af2df15ea3a5e97a345608ac563ddb0ccc0bb16ce4b050074ed8fcabb4f136a5e1fd12d5f42d11a42e419a77924df23f60cc7be7038e31e82bc17c5b7bf69bb933208f1bb976c05f7faf6a26cac353529596c61f892ea1b825dde2da002c33c92738201ebebf8d6669f2c43508c4327ee8b15432ed3d7819ec3a939cf155673e74c810ccd23bec58c00cc49e00c753d3d38e3d6a0b79eebcd8e095d89815846bb3a7cc73cfe673cd79988d4fa7c2fba91d369d3c6ad1f9824233c9ff0064376fc335b56f79e5aa0898ef663f26dcb228e849e86b9bd33cb5991e54709fc47a64e3a64f4ad7d3a49de02148f2a11e795da3a838c938ce39fa735e1d68a6f63e930f5e504acceaedb53440103970a1497d84638e57a75c9c679a967d433e582c55c92c029191803f11d7f4ac6b68e496369a67e1d8b6400a189e4e3d3af6156da1b85844be5b88d86199b9c923b7e15e44e9c14f447b70c5b705ccca9753a138561c377cf1fad615f112ca634704af3c9c2e4903fa8ad59e09c8000621d73903fc7e958376b2e40f2c4815be6191dbd6bd1c2c353cac7e26f131af9e5333c447dc6c707ee9e98cd448c0a33aa16451960781d3f3ab376938767119285b9639e9e98c7b55169a62ec11d61500ee6fba580e98cf7af6a95d6c7cb57945eecd0d32457994bc6a0a7cc9c723b1adff008bdbb5df879a46a86f2dccba51364f6e49f379395603a6ddb81db903ad719a434cb3be59db1c021f8e6b4b5fd464ff00841aead6568e4f32e55d0e79039fe9815f43869de9b4faa3e571d4fdf4fb1de7ec41e3793c35f15adb489987d8b591f649013f719b9423fe0581f46afd0eafc8bf0b5c5c69dacc12dbce6291a32f1b0f94ab1071f8e4707e8457eaff0083efa4d53c27a46a52c724725d594333a48a5594b20241079079a8aaaf152387ad8d5a28a2b118514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401c67c70822b8f84de2459a69e058ec5e512c270e8c9f32b03db040e6bf3f7e2bd9e92ba95acf07dbd6c1d4e7cdc19d9b92d93d092fdf0072715fa4be250ade1dd495d7729b4941071c8d87d78afce5fda13538af3c451e96b6b0430d85b436d1f951ed2db50659b9fbc78af470180ad8ce654fa0d5554f73cbedede58ef9606956dca4a01dc7250f43c77e95f44fc21f0b5e6b5616f72750922d9f23110e5c2f071f438fd7dabc3f44b2b34bbb63770f98b36d73893732aee20e0762707aff5afa57e064732e9f13946531a952c3a0ddd071c67039af5e9f0bd7549d494d597a933c7c57ba9167c51e149b4d77115e28942c7e74b2c7fc24b701bf88e40e0f1cd78a78834c5fb5b8964691f764b16c6e39f6e95edff0018e7d50449f6737a1b29e4b46098998312e8f8ef80b8cf182c7b71e55af23191e4c0081f6e4b73c8cf03af6ff39af4b01c172c6479bdb25f2bfea44738547ecdcf3db9b65b6bd12a4c51a01bd1a2930ea41e307d73cd3ac4c1b248e6490b31c267f80e4f5cf5ce7d4574ee98f30b90acbc90d905b27fc9aab75118f724adb5d47439c9f6e3f3a55bc3e5d6bffe4bff0004efa7c4ea3b53fc7fe01584f25d5cbb48e815cf98635e157d801d31cf4abf0c90189f33281b026ddf82dc8ebdb03038ac4f153d9cfae5f4ba7031da8902244e36950a02f4f5e0e7eb5cfce8be611e62e3190707049edfe7d2bc9abe1fc5abbaed7fdbbff04ee8715b5a7b2fc7fe01ea314de55a24b1731bc9b11491b07019b273d7a7ad48dacc91a1292a92ab95024c02c73f871fe4d791c980876cd93f782f38cf7e318fff0055466326455d801c063b79e38f5af2a5c069356adf87fc13a57163ff009f5f8ffc03d79f5bb8686412ba1902f055473d0f4cfd6b22fb50632ab3b4654ae5be52307d3835e79e433cb27d955e58e3192d8f7c67f3c52aa9590e1f7a8eac9c815a53e0969ff1bf0ff82673e298cd5bd97e3ff00eca6d4dd66c176116e2b947604718ce33e86b2af2fa5693cc24c8a31b49c91edcd416f13465048d19de8186d70c39f71dfdab623b6d90c4b35b85dc370dc3865278238ae95c23523b55fc3fe09c52cfa9c9df93f132ecdda62e57e52a70db9781e80f7acaf11afd9ad07952aba190a95cf423a8c7e35e8fe1dd36cfce024b388330c93b30706b33c5da7e9779a66a861d32283ec373e5a152c1a438009c6707907f315b4b20af4a2d73267154c7c2aea91e7be1804eaaaceab26ce5964e430f4e6bf563e17aea4bf0e7c3abac24b1ea2ba65b8b95908dc24f2d77038e339afcd6f855a469d77ab8fb4dd0814700b80549ea010457ea3da1536d19420a951b48e98c57998ba13a318c64629a6ee8968a28ae12828a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00c0f88b7096be03d766790a016132821771dc508000ee492063debf363e2349713ea6527b0892481029789b797ee5b23ae58939ed903a62bf4a3e2158da6a5e07d6acaf98a5bc96529775382985243023a10403f857e6efc52b38ed75a921b35996d2d9238d59b83f74633efdebecf85795d2aabae87357dd1cff87f79995522ce32db80fe11d4fd38afa53e154ed691e9f3a584b3d9cd3f92db5b94e0924fb71f857ceda3da8b56b666bf19b8dcac91b72b19254e7ebcf15f487c21b458e19aeed6f8130a84113b6d56c124f18fbc0f1cfe95f61557261277f2feb43cda93f7d1b1e38ba4f3af6078e780c6aaf19604a364f4e78ce0fe86bc6b5e07fb42ee577b7bb795d5de689b0172323681c1ce7071d302bdcfe25caf359dcbccd6337991248cc48ca8047ddff6abc17c4325bc6ef22a430a101879726e5552338072739c8ef5db90b4e9f33d2dff0000e6a9794bfaf228dcbfef6525da40cff7651f3e07a9edc76cd64df5d467529b4fb37378a5d7c9485373b9c0c8c0e7a93f5af59f85ff0006f5af19da8d7bc4174fe1ef0d91bfce7c09ee53fbca1b845ff68fe00d7a547af7c3ff0087e8d67e02f0e5a4b72235492f597e690818cb487e77e9db02be6b3ce32c361a4e1435b75e9ff04fa0ca387f19984b96841bfc97abd91f3dd87c23f89baec714d63e12b9b6472416d4196d828e3070c771cf3d076add87f664f888f6e259b52f0f41296c797e6caf81c739098f518aeb3c5df133c677e5c2eaf259467a25a01163f11f37eb5e69e23f10eb17662f3752d41a4180cef79236fe4e49c9ebc8e9e95f078ae32c4d4d537f823eee8f875898c6f56a457a5dff0091a9a97ecc9f112dd9fecda87872f081fc13ca99e39fbc98cd71fe27f847f123c371bdd5cf846ea6b5438335b3c7758f7210923f102ae5c6b5af6917cd0dbf886f95909db25b5e3ed6c1232083d3bd749a07c5ff001ee92ea5f561a843c9d97c824dc3fdee1bf5ae7a5c5356fef37f8339711c118882fddd48cbef5fe678bee4f35639242254054a3a95319c74c7d6ac6577b8595a4ca003cb1853823191e981d7d6be8e7f167c31f89f10d3fc79e1f8b49d4cfcaba943c61bb7ef40dcbf46cad79afc55f841ad780e06d62ca46d77c3ceb98efa1fbf002460c8a320af6dc3839edd2bea72dcf69577ef3f9ff99f238ecb2be0e5cb5a2d3feb667296de6446e0a7916e0c68ad106ddb81c7ddce7d3279addb7fb1c73becf36f6dd62c06394d8e47f206b9ad3dd0c6fb122dae140666e57dc7f9ef5d75a5cce20bc45b9b28a29e448a544030474dcbedeb5f5316a5aa3c4a978ff5e9f3363c35653422386f23713c88a617047e7f5aa5e3e8edce957376963f66b9b91b9c1c8ced214f19c6ee9d3af5ed5b5a05bc11de5c4726aa247b745f22453904f5c0fe58155be25dba2f8755e3b85591c34aeb9e55bebeb5cb8a8eb634a3539bfa660fc0c311d764dd0b32bab29006703d4fb0ea7dabf4b200042806000a3a7d2bf363e07c8f1f888cad13cb2081cc610039223240cf41e993eb5fa4964ed2da4323a84664525739c123a67bd7c4e70ad389e9d27a13514515e31a851451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140195e3096383c29ab4d2c8b122594c59d982851b0f249e95f9bbf1a248a7f185dccf8c1217ef6e230a07d7afad7df3fb4045ab4bf0b7546d22ddee65876cd2c2bd648d0ee618ee38048ee0115f067c40891bc6518beb7765596113cce4f7e707b02554e2bedb85292f675277d5e9639312f54731e1d57175188ad4972be5107190dd6be97f85908974bb43269f6f1c0a4c4ed21c067e724fe7dfb135f38c172d73adcb74f707cd9a569b620fe32c78e2bdffe1d424e9f1dcdb0914aa9789647fbe40c30233df040cf7c57d95757c334ff00afb8f326af346f78d2546d296395a3622264625763100e0b638c7b11ed543e0cfc3bd2f5285fe20f8ce258fc35627fe25d692af174ca71e630eeb91855fe23ec399b4cf0beade35f1bd9e9b35db416d7d1f99a8c28dfea23523781c601fe00c393bb9e95d07c5ef10c37fa845e1ed242c1a2e940430c51f0acca319fa0c607e3eb5f0dc499e4b0787faa527beffe47d5f0ce412cdb16a1b456adf65fe6fa195f107c6daa78aef258406b5d2632160b5ce030e32cf8ea7d3b0ae22f55a58a3937b0f28970bd892319f5e957ceece31c1cf39e955a6ddb1b381e82bf2ca952551f348fe83c0e0a860e92a346368afebef39ad67a1ae4f55562e32c38e073c5761a8085a61f68320887df31ae5bf0fa9c0fc6b91be576b76958a08d18065dd82c7079c67f0cfd2a25ac4aaf2b19d7f6d35a012ca8d1ee5528770270cb9038f506a0592154903ab33be0a946da17af04639e71f97bd58ba6b66b7540b334eb21ce4e536fcb80075c8c1faf15494ed2c54f43c1e8688ab23c4aaef32478e778d5cc4a8a88092b81918e09f7e2bd13e147c4bbef0c3c7a55fc46ff0041932b3dbbfcc554f52a0f18eb95e8726bcd4804f5e339c9ab566738196e3900f4ae8c3d6953a8a517a9c18bc1d2c4d274eb46e99db7c63f87763e1eb9b5f17f84e4493c29aa3062064a59c8d9c7fdb363c60fdd3c1ed5c9e94e4794425a36c76948917838fe127d38e07bd7ad7c16d6ad2e60b8f0378836dce8dac46d1a23bee11c8dc607f777607d0ed35e5daf68577e14f156a3e19bd70cf692ec8e561feb223831bfb65719fc457e9fc3d99fb78fb36cfc6f3dcaa580aee93dba3ee8ea3c3e2e96d238e0d1e29ae1c9ba84ab0cb28c90bec323bd33e26f9c742b89af2d88fb5ca2784aa8ca4581f2ff005fc6a0f0e48015912d65469a4088d03f08807ce48ea7b7eb577e23b3ff00c23d2182f16e023f93121007c840f7afa1adacac7ced35cb2bff0099ccfc192c9a9cdf60224778e45653d31b7238ea3804647b57e92694231a65a8850a47e4a6c5208c0da3039afcdff83d677335e5cdc6977315addc29b312b103206e3c8ec4061d3f9d7e90e9c653a7db99b6f9be52efda7237606707d2be2b3c569c4f5e8ec58a28a2bc3370a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a28031bc70243e0cd6fca7647fb04fb5946483e5b74cd7e777c5b592e3c5f7c968ea2046f3412e064edc6402793d6bf443c7723c5e0bd6e48da2575b09c8329c2e761ebed5f9cbf1523822f175d4535baa96c796901015491c63d32704fe35f6bc20afed4e3c53d8e73456097c1a255850c9b9588c9dea3a0c7bd7d07f0e0ff00c49c8589995f83b8073e8723238e73f415f3d68d93a8061f7f7e2438388db77047e55ee5e01bcf264b588bb8f30cb14b1b720b052c777fdf27f1c7ad7dbd5b7b099c297be8fa23e15e8b7f278735ed62c5a3fb7de96b5b4964e02c6a319c8ff689ff00be4579a6bbe02f1769f2b19b45b89941fbf6f8941ffbe727f315ec76be20d2be1e7c32f0fdc6ab0dc149618d0adb2038765321e091c75ae62fbf684f03419f32d75ae3ae2dd3ff008bafc531f058bab29cdf53edf22e20af9326a94534f7bff99e4371a76a303324da7ddc6cadb486818739c7a5576d27559d48834cbd909fee5bb1fe95f45780fe24784bc6fe72e857e5ee205df2dacc8639557d71dc7b827ad79a5d7ed35e028a4689acb5e6233cadbc473cf4ff0059fceb83fb322f791f54bc46ac969415ff00c5ff0000f359be1ff8cf506c5bf872fb693d645110fcdf1427c06f1b5ea096ee6d2b4f4040225b8dcfcf1d101cfe75dddc7ed43f0fd0ff00c83bc4048ffa778bff008e56d7c40f8d7e17f0ae8ba26b7a9d96ab2c5e21b4fb55a08624cc6b843f382c0670e3a66b7865987b7bcdb3cbc571ee6357484231f937f9b38bb6fd9e07d8218f56f1606899b212d6d1772938cf2c73fc23b7f3ad9d3be027822052f3c9aadd3282cde6dd2a03ebc228fe758c3f6a9f00467e6d175f62c3f8ede2fcff00d65761f0cbe2df837c7534b61a35ec8ba82a163697917972ed1d597921b1ec4fbd7652c1e1568a28f9fafc4199d5779556bd34fc8645f073e1d46aa17400e00eaf75293f5fbd48ff0007fe1e32b7fc48da36c614c77528fe6d585f10be3df847c237f369d0db5eeb573012b39b5da228c83b482e4f241e0e0119e2b1bc31fb4ef82752bf4b6d534cd4749493e513c9b658d09eedb4ee03f035b7b2c3276e55f71c7fda78fdfdacbef674d71f05fc3cade7695a8ea36132e1a2cb095430e9d403fad721fb52e8b3c767e19d7e410b4d186b0bc9634c6f2ca1d0fd32afc76dd5e9de39f893e10f0658db5c6b5aa0dd751f9b6b15ba19649d3b32e38dbee481ef5cf7c55bbb5f1afecf97baed9c12c51bdbc7a85ba4a06f409203ce38ced0dd3d6baf07ecf0f594a1a196271d89c5c52af2e6b6d73c1bc33746cee44e564890a10d2c4df700e092bd4e466b47e253c2de1e37221842b4216d66878de158e588ea33fd0d667851d32c4ca628dd183cb8ca84c10723b8ed5abe3d7f33c3dbede38e2966425601c2471940415f4cf5fc6beea7acd1e24a3695cc5f825e6c7af3c4f2e600b26e751932650fca7d3ef76afd1ad21123d2ad238d0c68b020543d54051815f9c1f044a0d62e0c018db2db3b4c8464e76f381df18afd1cd0248a6d0ec6680b185eda368cb673b4a8c673ce715f21c42bf7b167a187d8bb451457cf1d21451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145006478d63497c1facc722aba3584e0865dc0feedbb77afce3f8acb2278b6e616b859d3cc4df2e36f3f4ce01fc6bf47fc5e71e13d5cffd38cdff00a2dabf39fe2735a2f89e74b985edee434456389942638c9038c9eb8fa8f4afb7e0e7fc5f91c58be8733a404593779a5a407f76bc1f306492cc73c600fcf15ed9e081145e1cb990b8ff0056ff00348bc12c39dc7938c9e7e95e1da7bc6d7adb11913204aa58121b27a7e3cd7b7f8366f2f4895a6962f25a3c28dc01690e3681d073e9dc915f65885fecb53d0e487c68f75fda8e66b2f865a108ada4b8d97318658b190a216e793cf4af2ef0bdbfc2e9be10ea1abf8a9a17d5267996c4473b89d8796a536a038c6e279231eb5e9dfb4e037ff0c340649e589279d0b18c80594c2c719ea3af51cd79dfc19f843a578df499755d52fee6decadae4db0b4b755567daaa73bce703e6c6319e2bf18b6a7ae711fb32596a577f186d24b1127936f6b70f78ea3e558cc4cbcfd58ae3dfe95e4ba05ed8d9f89eda7f10e9a2f2ca2904b3daf9a63f3e3e7e5dc39527a66bf447c35e13f0ff00843469b4ff000ee99158c5221f30ae59e4383cb31e58fd4d7e77e95a81d1fc4d6fabcf696baab5bca1dadef13747205e8ac076a1ab02773d53c25e21f82fe26f15e97e1f8fe12cb6efa8ddc76c267d5e560858edce01e473577f6ddd3ad74f87c0fa469d1082d60b79edede20c48550615519279c003a9ed5cf27c77b7d3ef22b8b0f863e0c8a788874992cb63c6e0f0411d0fb8ab9fb5c6b33788bc25f0e35fb9863866d434e9ae1e38f3b559c42c40cf38e6b46d72b275b991f0c2c3e0e5b7c1ebfbff008811d9c9ad7dae78e058ee1fed4ea11366c456e9927048c7a9ae27f675b1d4ef7e3268034a5943c371e74f220fb9081f3927d0a923dc902bbafd9f7e05e95e3cd0dfc43af6af776f6c974f6ff63b640aedb429c990e78f9ba01d8f35f4ce81e0bd0bc09e15bd8bc0da3585bde98d822ccedbae2403e4f324396233f80f6ab85372b36272b5d1f0f789741d77e1d78fb6f89b43fb6c505d1904774ac6daf937673b87de53d7ebd47515de69de31f821e24d7ac6ebc4be01b8d03cb5dae34e9435ac878c191502b0c60fdd19e79cd5dd5fe3a7c45d1bc597b65e36f0ee9d3da6d28da55dda7948b83f7918e4b67d49606bcf3c73af58fc43d7ecd7c29e01b7d16f18046b7d38990dc313d4a850076e8077cd436a3f08f7dcf4cfdadd34b5bef06b6882dce9834b6169e41fddf95b86ddb8ed835ec3e115fb5fecba0498fde787ae73ff007c495e0ff1d3c31ab7873c2df0fb47bd86496e2d74b9566280b04769776cc8f4ce3f0af73f0acc6cff0065312caa51a3f0f5c0c30c104ab81fa9ae8a57f6ac97b23c0bc16970f2c49108f968caa38cac838ca9addf1d2463c30ab1c9b6d415065236b236cc151ed585e1888b2989a61146d1a2b329f9d48eebf87b8e95bdf107cd5d18105259c2a858c1182a14f248ef5fa0457bd1bf91e754dcc7f817f2eb7e74f1ed55b3944381c4a769e0fa751d7d6bf46b4c6dfa7dbb950bba253b41071c0e38e2bf387e09ca8baaed89a37636af9f3892a8d83dbb76c7d2bf46b44599347b24b8647996dd048c830a5b68c903d335f27c45fc58bf23b70db32e514515f3a7485145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514018fe3762be0dd6d94648d3e720671ff002cdabf3b3e24dcbdb789350b8bab05bb325b886090ae443950371c6416033823b8afd01f8b5ab45a2fc3ad6af245dc5ad5e145ce32ee362f3f535f9e5f145ccbe2cbb960db999b6ec192aa080786afb8e108370aaeda338f15d0c4d387973c652569155fe491782afd4e7b9c0ef5ec9e03d2edee5269ee16330cb1c51a451315f35e225b71c9ea723f01f97933c36969af7d9ad4981544716fea8c7680eff9e6bda7c0d6ad3e8ceb11920328212580e76aa8e481d73ef5f6adaf6327fd7f5fa1e7a95a68fab3e136a11ea9f0e749918891e087eccf9c1f9a3250fe3f2feb5d048aaa085503bf02bc53e11ea9a93daf88fc216d79f61bf9a16bdd2e618c07030c30463190848f76f4af3993f68af1ee8534b65abe95a5df4b6eed1ca258da290329c10769c751e95f9ce1386b178ead569e1acdc1ecdd9d9ecf5d0f4a7898412e6ea7d4f2824b6d5fe0c0e7bd67cb6f6ec01304473fec0af99c7ed65780113781edd9bfd9d4481f918cd51d47f6b0d4980fb1f826d223b7fe5adfb3827d7010576be0acea0ed2a3ff009347fcc9589a6f667d373db5b92498222d803ee0e9504f146cb831a10a3e50541c57c7facfed45e3fba5616561a25803dd60791bff001e6c7e95c2ebdf1bbe28eabb84de2dbcb753fc368ab07ea801fd6b4ff5471d4d5ea597ceff00907b68b7a1f77dc08ada013b84862ce0b9c2a83f5ae6752f1f782f4a94fdb3c57a2427a6d7bc8c91c7a6735f016adaeea7aa46e754d4f51bf95d810f7174cf8e0e46189ee47e559b246c8a8cea42b8cafbf38fe944787d2f8e7f720e73ee4d57e2d7c25915e0bff13697788a7eeb5b3ccbf86108a8f46f8a1f089098f4af1068f645f83b6d9adc1fa928057c38c3d29cbd6baa9e41424ece4ff013933f48f4cf1268fae586348d4ac6f94b2b16b5b85900c023f84f15c07ed27aa0b0f84d7f6e1b12ea33456718f5dce19bff001d56af8d3c2767ac5f788b4fb1d11ae22bfba9d62b76899918313d723918eb9af76fda275666d6740f04457b35f7f625a2bddcd231779ae1d42a963d4b6d05bfe075c78bc96385af4e119df9ba79029dd36723e1270970bb9d61608ceacfdc0e08fc7fc9abfe3df2dbc372bc1318ed3749e4bb91e66f4f9594fe22ab7842156902b79314728c892439c151c818f53ea297c6d7d0dee912c515ace04d64afe64a98db7264c32fb60024fe15ed493e75638a52bc8caf83af6f06aed737103a5bac5e54881727730c647b73c9f4afd23d2628a0d2ed618576c51c28a83d14280057e707c1a024f1033dc14999e396368f240521700fb7247e55fa3da4aaae976aab9da21403273fc23bd7c8710bbd58ff005ff0c7a3875a16a8a28af9e3a428a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00e63e2be9f65a9fc37f105a5fc0b3c274f99b6b123e6542ca723918201e2bf3b7e27cb6971aedd5cfd96658c1548e68c6d456c0c03f9313debf45be284822f873e2273b3034d9f3bce07fab35f9d1f12a5dde276f30cc1060cb195c94ce3a0cf38cf7c1eb5f6fc26ff7554e4c4ad5195a4a4d36a8c96f22f96d27d9d048727079ce7fad7bf7802d256d25a58ace28da4716b1346d905c0e7e5ead9e7d2be7bd1620af24f2d95c6c860df2305239c800fe6715f427c36fb0cba4a4f1585eb471403ed041e37f66f604ff009e2bed2acbf70dafebf23c8aadc669ff005f997356d4af7c3faada6bfa41637ba64fe6c719ca891324321f50c320fe14cfda1fc3163e2af0ddbfc5af07279f617d183a9c283e78241c17603a608dade8403dc9a6f8921be934e596eac6ea078e27695038c282d8493a74236f1ea6b9af863f10efbe1cf88aea2bcb637de1cd438d4ac3018a92399501e376d2015e8c07af23ce54f1184a91ccf06b9a50d251fe68ff005fa1d50a90ab1f6727e8788cc0839391556639072178c57d13f143e0a596af62be3af85122eb1a15cfef65d3eddff7917f78479e4e3fb87e65f43d07ced7914b04af0cd1bc7223157475daca475047635fa0e073bc266d4954c3cbd5754fb35fd231f632a4ecca726718c6053b58b34b3ba9218ee23b858d54b3a7dd2480481f4271f85014cafb140dc727a802a199235751e6175da19b8239ee3f0f5af1f3376bdce9815980073c7b520e4f4cfa54b6f1c4ecc2593cb0a858646771ec2a2270720f20f0457cbbeecd87a79a8eca1486ee0ad228248cf5a9acadef6fef63b5b4867b9ba9982c71c40b3b93d801c935f40fc3ef84ba3f80f498fc77f16ae2dede088092db4c2c1cb37550e07de6e38419f7e845635f1b4b091e69bf4409362fc1bd02d3e19f822ebe2a78b61db76f118f46b27e1d8b8c0201e8cffa2e4f7af35fb4ea1ab6a579aa6a0d24da85f3bdccae17ab1393f801c71d3157fe2578fb53f88de255d46ea27b5d2ad0edb0b207fd5a9fe36f576c7e1c0155f4cb6dacad3d95d3ac72949543633d3e41e8dc9ae1c2c2ad7aaf135b77b2ec8ceb4d41591d6783eda57be16f159409e7225cc3248e198282723f3f6a97e267db5f469daeefe0f26ec7da15634c79640e99fcbf2aa9e1a8ed90b5b4fa6dcfda219f74a4e788873b4fe639c7ad1f111ad13c3f71fb994832ab2123385ea547b0271f4c574d7b295d9c74ef295ffafcfd0e7fe0da1b8d4a682dc488f240ca1f38f9f693d7b6718fcebf4a7467326936723020b4084839e0951eb5f9d3f05a07b1f1f4d66ee0c3b5dd40185652995207d08afd1bb20059c20000045c7e55f199e4af38a3d9a2b426a28a2bc2360a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a28039ef894377c3cf110c649d32e30300f3e5b7ad7e71fc577371e279b7ce5406da8ac71b14e4f7e83273f89afd1df89471f0f3c4676eeff895dcf1ebfba6afcdef8b0c1fc5532108515b024dbb49181d4d7d9f0aff000aafc8e6afba286937b752c93450cab04575cb2b1dd8db8c0cfe55efbf0e1ef1bc35248b72a96f2edb79a246c3b28017807d057cf3e1efecf1a9c2278ee8c3c9604e091db18e71f4af6bf8526f96deda69e28da08dbf791b3e0b8cfcbd39e80e7dc8f7afb78b7530d2bf9799e5d6a49cb4474de349747b34d4c5a4b777fbc2f94d9c6e2bb43e77632395000ef9ebcd793ea8e6496793ec7f630640a6295be788e08c63393cf700e38af52f18a9bad299bcd1040662e238641b87704123a63f502bcaf514b785e548119d04842c9213b9476efc93ce7e9ef5e8e53171a6f5feb4399c5c5dbfae9f22c7837c59e26f026a4fa8785b516b70cdfbfb7954b5bdce3fbc9c73cf51822bd2ef3e21fc1ff8931ac5f133c36de1fd5d86d3a95b82518faf9883763d9d481eb5e4570d992498133157126e0b84e739c8edce2b2efd1172a5c4b2348c5c20caa83839e063a9c63dabc8c7e494a557dbd06e9cfbc4eea58876b4b547acde7ece3a26be86ebc01f1174dd4a061958e62b2103d0bc64ff00e822b98bff00d993e25404ac2746b8033f3a5e15e3e8ca2bccf51b358a4fb64111b619da92c2e5771500311df93cfe35359f8afc63a74a82dfc55e228d23218c435298211d704061c1af32b4f398c6cea466bcd6a7445d37b1e8363fb337c4799c09e4d16d573cb3dd3363fef9535ba9f003c2de1b8d6e7e217c45b2b489393040c91123d033e49fc16bc6aebc45e35d46de7fb47897c477702286943ea1332a824004e5bd71587e40694bcb867dbbb73b162d9e9f8d7972fed2a9a3928fa177823e829be2b7c31f87b69259fc2cf0caea57e54a1d46e55950fb966f9dc7b0da2bc77c57e2af1078bb58fed6f13df9bd9429f263752b1420ff000c68381f5f6e4d63ac63955187036957f9483d3815348a6de49a372c8e15136b8dc7b1fa0e79fa56b86cba3097b4aaf9a5e64ba9d11a56f6af142d23c0ac36a9df1c9b963e71ce33c9c56fd9b582c572ff006dbab5659636b689cf56e859be9d7e9eb585611da7da996f2736d1496fba3587e7fde6dca86c9ef8cfe35ae6f18dd0babc58af9a58554e0f318380381fc4076af5afcaf538e7194bfaf4f91d8e88d7f0dccd6d7179139d4e21e6c81b90082bd7b706a9f8f2f3ed7e1c125bdc4724280c29329c0700e33fa75aa1a5c4d269f7766862df3c7b56624fcbc74e3a0ea0d47e2983ecde1416db635d9f2222367b9e09ee726b97152b26ee69468a8f4fc04f81170f378dd669db7b947079e000a401f41c57e9459ffc7a447fd85fe55f98ff0004e716de2759414550183166c0008c63ebfcebf4cf479566d26d26560caf023020e410541af8ace57bf167a548b54514578c6a145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500737f1466107c38f11ca5257034c9c623196e63233fad7e79fc67d324b1d552e77473bdcc114fba21cc68f1eed98efc30249f418e2befbf8e932dbfc27f1048d218d7ece14b0cf42ca08c0ebd718efd2be19f8d5144fac410d8d94f240d0af928f2b3ba8c67764771c9c741d39c57a182c7d7c2465ec9dafb951a51a8f53cd2c2f93ed8824dec532a5cb8e8a000073d057bcfc3e7826d251ddc84539ea47b7635f3b58a5b9bd8d50e0ee2a371e411ebf8e3a8afa9fe0be9ba15c69245f5f5bdb49d8bcb927e51cedc71823a7b57ad4789f1d0838ab6be44cf094ad77721d6d2231b0460d2942e14484820f39c1af2fd5d1a19dda5c0049c57b9789b43d1209925b7d6a036e91b24914736ecb13b8b7ddfd38e475e6bc8bc5d0e9fe7116f7a5d5467e68fb75aeaa1c6f9861938a8c5fc9ff99a53ca685677bb3969a64c8477db95dc4371c6320fe5cd526b98999d55d88da5980ebd38cfb671f8543a832f252e99cae38ce38e83f2a5b5825ba6fb2a3177ce4316c291863ce467a679ae5c471e63d3d611fc7fccf5a8f0d6166be27f87f915aeacee9d3cdfb392a4e01c8193edebf8551fecad4dcfcb6ce4b7070c071e95d5da4eca4c0c7ce49a2589b31e4a0520f1dc1c8ce4633ce7a9ad3d361dfb90dab6d505864f5c7a1af1f13e206362bf871fc7fccf52870861a7f6a5f87f91c55b786b5f9df647657386f95b120e9f4cf38a97fe10dd684c04b6735bdb03b9a5655f957d48ce7a62bd52c01865678b4d9559b0a0ab9c03ea3f0ad19cbf94243a7ca4afca10b6778e98e9dbdf15f3f57c43c7f3d9538fe3fe677c782f06e377397f5f23c5ee3c29ad0b68a7f21a46932cc3cc5ca8c0209e7be6ab2681ab2924da10075cba8faf7af5bd5216112c5f6368e46c28c1039c76c0ae7ae11949558c0007058fdefc2bb2871e636aabf247f1ff00330a9c2184a6edcd2fc3fc8e3edf45be522436a323be54fd2aef96f6e3320518eb8606b69d642cc7cb29df0011c567df4332a30d8194aaee19e993c7d6bba1c618d93b72c7ee7fe6613e16c24637bcbef5fe44fa35eda4772e666678d90c6ca13208ff0039a87c5daee9434a36f68b2c6cce4863d03139cf5c8e6b2e06647da0164c7cc08e39aa5e213a60d1650f0c82e84aad0e0e10af70dfa74af4a19d626bc2f2b2f91f3b8ccbe961e568dc93c05ac0d2f5f7f3ec1ee705849083f7baf03f1c57ea8e91b7fb2ad3cb88c2be4a6d8cae0a0da38c76c57e4c783ee645f11c134d9025386e3b63dfd8d7ea6fc2c7793e1af86a4937ee6d2ad89df26f63fba5eaddcfbd71e2eb4ab423293ee79e959d8e928a28ae12c28a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a00a9ace9f6dab69377a65e4624b7ba85a1914f7561835f9eff11f48b9b6b3bfd327e6e346ba92c9d9bb056619f539c679f5afd13af90ff69fd05f45f8a53ea105a25c5b6b56a2e560276a34a9b524ce463b29e7bb9ab87635a52e591f1f5c330ba1b708e1ce31c1d833c923bd767e06f166a16aa2059958018c950315cceb76778f2bcdf67d8049b195028c1392075f63f954d6973136af6e96f6ab6ec218e1f2c2fde70a1493ea49e7f1a85a3b1d705ad99ea173e2eba31b6161c498ce5335ca5c6b8e6f6613c48cb342d12b119280919603d400df9d4b1bfee81f503b81fad646a11235d1dea81cf001c11d79efec7f956757667ab864ae8a22e99a499604dc83e6ddb32428eb9f4152c57f2176936c7f36391fcbdbff00ad4db3b89f4c9aea0386175088260bc663deadf9e50534c012ed47dcce1d48e4104023f4fcab827667a54e535d4e8b4ebb9d6d23789712866f30e01182381eb9e0fe75d6689a95ecd2798f0c6770e38c735c569e4798308814671d7f0aef7c396ad3de42ebb02aaed60bc6ee7209f7ebcd7cfe63caa2db47d4e57ceda499d7d849746d86ef25439db9284f51f5ebcd6ec2db6d51dd37ed500829c8ef9fe5c532c2d13ca5c1000e471903d0d5db91b201b02316c796adc927ebed5f2329733d8fa1a8d276392f11dd4f6f7015530accc07c81b3c7ff00af8ae0b56d5751b6bc66431a285dab888607bf4aeeb5fb536d6eaac15da570f8e061b1cfa03c9c579beb01c4b2348f8ee1718ed5f49965b94f9ccd1c94b72bbf8a75801d0dd32e480bb635c63b9e9fe735877baadfcc19a4ba2029c0c63927d00fe7525cc2f2be2242c4fcdf2f40319eb546f616cb48ee88491803af3cd7d15268f0ea5ec44d753ec666776ee3be6b23579da7db080142f4cb7f3fd6a7b9320ca2b1dbcf24e39ac6bdf95f19c9f5c75af6e8b7c87ca66124a563abf85ba10d7fc79a5688b3053797515b872c1400ec01e4fd6bf55743d32cf46d1ecf48d3a11059d9c090411824ec450028e7d857c1dfb06f83adb5ef89a75dbc942ff62406e6388360bc8df229c7a0f98fd715f7ed6d55e8a278fd6e1451456230a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800af14fdb03425bef8796baec716fb8d22ed5feb1c9f2107db7796dcff0076bdaeb8ff008cde1cb8f157c36d6345b38965bb962df6ea5b6e6452180cf62718e78e79a7176635b9f9c5f1174f86d75469e5f3144885d0a30c16238ebd8673fe15c558238d4625551e6161b472724f4e95ea1e3fb3b9fec643770f97796aef6d3c64804329c119f63c1af3499a38ec2da48462e96690c9267e6fe1da3f99fc689dd48ee56b291dc690fe65a2318a42839f95c7ca3bd55d596345dc312a2b67e6f9413cf4fce9fe14b9926d0eff004e864f2a4be10c625db9daa8fbcafb6484ff00be6aec9673346c56332151c12704fe1d39acaa6c7a9867aa672f79b5d43a386901cb601fe7565613f658a75752ccc40456cb2003afb039e3e8692f2d9d576496ce198020e096e063f0e878ff000ae87c1fe0dd4b59d2b55d452582d61d3153cddec773991b6a8007e2735e7d46926cf5e17724bb943498de5b8b5b74c192560980fd4eec0cfa76aeefc33766dd8ed0c319dabce58e718cfebe95c7d8e9a5e47134c919c6de39cfe5d6bb3f0bdb26f5558fe41825867775fe75e1e61c9286a7d16571a919f63d43489830523715c738e79ff1ad0bdb70235e17ae50b82704f6e3b77acdf0fb84b5562bb49c920f51c9a8fc47ad186d89560c4305f93af240e9f8f5af988e19b7647bd8895a57660f89e7b60b245ba26cf511fca5493939efe95c1ea51dbb48ec14364f5241ff003d2b73597f3df7aa94dc77918c93fe7a5614f033a9675e475553818c0c67f5af670d4bd9ab5cf1abcb9ddda30eec485764409639caaf6c565eaf8458936825131b548c64f526b53539a44cc4b844ce085e33f5f5ac6b93fba3b4fcdd89e99afa2c2c56e7cfe36a3774b439dbcdcd21693e51fc5ec3dab25d5e4bb1b3be36d6eeaee042ec540207e63bff009f7aafe12d22f756f1559695671acf75733c7142b9c2bb3b00bcfa735f434fde491f118b5cb367d8ff00b0a7c2ebcd2e1ff859179308a3beb47b5b5b747c975f339761d0636600ebd4f15f58d60fc3ff000be9be0df07e9be1cd2a010db5942130093b98f2ec49ee5893f8d6f54ce5cd2b9c890514515030a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a0f4a283d0d007c23fb4669cb1f8e7c65f6580bc4d7ebb999c128c630c40ee4124f1dbbd7cd4f1b021496009e07ae7ff00d55f447c71d5650bab5f5bdfa793aa6a9793c03790cea24c070d9e576803d8f15e096111bbbc2a9b00126eca6769f5e0d54d6c8eea4fdd3d5be1c786e0934833381e76ccfce30323d71fe7eb5e9a969a7d9e99b5ec2db76d5058a83bb8f988ac7f00c0b069b0fc843151db26a7f15df9b5b6994020b7403ab7033cf6ff00f5d454d15d1d145a94f959caea7a58d4b4cd43528de1805bccb1888f59490cc71e98dbff008f0ae5f4dbcb9864fb3c6a56da47469ed839db214ce377d327f5a2f2f65835159ed5d90e0b05c8604f43c74eb9f7a6d8ee91de460abbb2c18800fe15e162a6eefb1f5d83846314badffe18d6813cf95ae544600c93b580e148e83d7f5aebb4253146b22b01cf5ea4d73d62b0c8205b7825475c89017dc18f623d38e31ed5d9e97a46a37532c3e4fd9d1c1db2b8c0fc07073f957cde371118e927647d360e5c89cba9716f58af940e1c9218e36e4f4cd52bb82eee832468fc82bbcf1cf6ebd6bb0b0f0bd8c107992ee9265c72c3a11ed50eb96425544485711fcde606da54f6e3d2bc759c5372e5a4be6cde1fbe97bece19b48106c69cb919e47fc081c8f6aa1abc16f1c2536eedbf773dbd6babd4e66899f7731e79caf4c77ae47c4174d287fbea00e33c7f5e6bbf095275649c99b57a70a74dd91c1ea8d999813c66b1eeb6852338cf6ad6bd19762e063af7ac6ba19f9b00fa73d7dabedf090d11f9ee3ea6ad983adcc7688491f31cb62bd73f635f0edbebbf1a34637722ac76acd76aac397312ee503f1c1fa0af17d558cb76c4838e8302bd7bf655d4a4b3f895e1c7fb4797b7568631952461c3230e0e070c473eb5ee5057bfa1f238995e5767e938a281457398051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400567f896e96cbc3ba95db32a886d2593730c81842791deb42b8cf8dd7a6c7e15ebf2aeddf25a9817271cc8420ffd0a9adc0f82fe2cea37f65a558694b15a1b5458eee22583cbb9901dae48f9940c9c741bdb239ae13c2d6e65d6d23563b891e60e07e0303d73fa5769f1416de4f884fa53ea5145009d6de49e32a8122180ca06793c76ea7af7ac4f8756f14fadc92c10f931172c8bbb3b47240c9f41deae5f11db4b489edda44420b040846428007a572bf106f374a2dfef2281df1f9feb5d8ee1059027e5014939e3f3ae4355d16f2fae6492e1b62b0cb2e7e6033ffebae7af2e58dcedc052752a9c38b7b993f78237c64282bce3be3d8f15d5693a1c738596e0b08a341f2aa8240e0718a78b4b7b1236a06653b7240e95a36bb5c28da1b9cedc57c9e3ea4deda1fa2e5d85a76d753adf0fdad8d9a66d60456ce0c84658f1eb5d55aecc162abbc8e1b1cfe75c56933c6318ce558861e841e6ba9d366924906cc84dbd5c00723ae3d457c0e3a9cdc9c99edd6a692d0de0ea1029eb81d6b3b508b862763718cfa9a95275e51c927db8aa97d3129cbf41f7bdbd6bcca516a471d38352393d5525f36662f2f96c0ecdea030ebf2f1c74ae23c471aa90b8c8fd40aedbc43728622c4839276f3deb85d4a0bdb8bc78045b0ab619c9f954f3d4d7dae53194da66d98558d3a3a9c7df6e0c180279e3359ed64b2af9921c05f9b00e3247ad74faa582da21dcc1db1c9c715812c87cb658f893076fa1fad7e81858dac7e6b8c9f35d9ce78a231e5ab46aa1148cf4041ff3fcea4f02ccde75e40a583b40ec0a8cb02172369ec738e69fac5b81632b1604c8fbf04e369e2b3bc2122c7ae5b872f1ab36d7656c1da783fa1af628fbb55799f3589d533f56be1ec3a85bf81342875699a6bf4d3e0173231259a4d837673ce73eb5bb5cff00c36bff00ed4f87fe1fd40b6e33e9b03b1ce724c633fae6ba0ae496ecc905145148028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a0028a28a002bc7bf6a1b6ba9746f0ecb0dc48628f555f32d0121672119c138f4d87820f5f502bd86bc7ff006ab8dd7c19a45fac9244b6baaaf98ea384478a446627b001bad5477435b9f03f8e5a0d5fc4f7b7524f1c1e465e5f3a5ded23960382064e492d8ec01aea7e1743109d8c44101cecc46791ea4763fe35c3f8aed0daeb37a1c6e61391b1befe47623a8e49c8e2ba6f87576193600e825631e7393c8273ebd01e7e94efef33b60b4d0f73b4b45bab32b701954ae650a9927190412473918eddbde99ad22855c46588505988db919e33fad49a6dc6fb48a640432ed4dbf52060e3a76e9e959faf894de4a259648a2202a2ae7e6248f98f18e3000e7fa573d682946c76e06ab85447377d1a099d94b16603033c0fc296d51f7a856c1f6a8eed3c9966757dc59ba60e14630300d411cec8a70d818e9d6be671d49f2bb1fa165988574759a5c96d6f0b4ac4c8d82c7b9381cfb9ad7b1bd0702363b58e720faf35c0c77a4a84e403db1900f1ff00ebad6d3ef5d1db0372b6dda4e739c723dfa75af93c5609c9393dcf7fdb4676491dd1b83e482870f9f4c81eb9e7f9555d46e55b3e5286240cee0704551d3c5c4f1617083dea3b9914cad6cac5255c9ce32707d3b7e1ef5e651c2394bd089f2d3d5985a8b42a443332361b98d41efdbaf1cd44ecab642085028243300c5b91c7527b74a875202298991dd76860003927ebc5496f20601d811bb1cedc631c7f3afb4cbe1185ac7cee6739548d9b39ed6ede49556251991b8519c64f619ae367492295a395424cac43aa9c85e4e3a5777ac9dc5d6350c98c12477ff38ae22fe071ba6453e5e4066030013d3f515f4f424d493be87c9558a71696e63ea03e47598ab48c095c7523fc9ae52cdfc8d411c31cab8c7b735d84ea3e720104820f3c7e15c75c295bd90a8e77e3e84d7b2eeb959f3b5ed767e9dfecbba85bea1f04f421049bfeca8f6ccb820c655db0a727a852bfa57a75794fec9d64d69f0334292589239aebcd9e4da854b65ca827d4ed5519f402bd5ab0ab6e77639a3b0514515030a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800af38fda4eda79fe0eeb52dac51cb3d9f9576ab20f94f972ab367db6839f6cd7a3d617c41d3c6abe06d774e2a5bed1a7cf1800649250e29adc68fcc8f88315ce8fe239241292d329795629b7305627ef3763838e47439ee299e059d96e93ca3f2ee18dc7a73d338e78addf894904d36977f7304463961591e388956299e4163d7b8cf518e6b8ef0fdc347ac067568b2d9da1b247b0fa0f5a726f9ae77538e87d1fa0043044b24e58b38c038c39238078f5e7eb5a3ab5bbac2ed26d1b6301589dc012791cf3e9df9ae6bc3129bbb58e59644c05cfcc48191c826badbb781ec439ba84c2e159189400861f7c7d58d6753446d875ef6879bea4fb667e36c8ac73d48f6aceb8bc58c0ddc0ea48f5ad2f1638b6ba659776ddc4160a303d09f4cf4ae4a69d279b76f202f61debc9c6461cb767d5e5d5669d91b16b2b4c498f7e3001c1e339ce7a71d71f85755e1eb62fb1e5f9bb8c0e95c6585f292b1b00a4f603815d57872ec6c0c2419c0c93fddcf1fe7debe631b4e528ed63eb303521cdbdcec6eb505d3ee2d2d5e26db3a06570df74162bd3f0350dd48214b96999770c0790b00000320fb7a7e55992ded92912dc5d4a2232802366caefea00ef8ef8ce2a2d6af81b376ba6054f270480b920ae40e49edf9d71d2c236d591bd5ab14b577650d6d9268768602461bb7a1edcf191ed54b4c936178dd0873c124f39c5477ae4152bfea766d299e983d46466aaadc7fa4614313d171d6be870949c743e731f5149136ab3011152cdbc72b86e3dc7bd719af43b2473bd4367396fe7eb5d1ea57d6d15b34b2dc460212a42f2e1b83c7e75c1eb1a9c97d724ee658c9e9dcfd6bdda51d4f98ab2d082f2ecedf901da17afb7e15cc591dfa82173c17c9c9ad7d41f65ac8492481c64527c3dd366d63c5da769b6d1a3cd75731429bf3b72ce076e7bf6af596f147ced7776cfd4ef857a77f647c35f0de9b98c9b7d2edd18c7f74911ae48fa9c9ae969b1aaa46a8a005500003a014eae76eecc028a28a401451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001583f112ff0051d2fc0dad6a1a4da9babeb7b392486209bf7305feeff163ae3be315bd41e9401f9a7e37586f3c21677b1b0102b32233afcc07de00800723774c0e47a5799c7244925a2f96cb30662e77e41f9b80147dde87eb9afa23f68bb13178b7c4f67656b25c449ad497325c6ccc4bbe1188db18c10c65fae2be6e7291ea28b32b88f700ed1e338cf3b474ce2aa7dcee8c95933ddfc057714b02a3299640004182bcb1395fae013f4c74aecfc472d9d9f86c5bddc64c2aea225518efc0e33c0f5ae13e13593b59095d0fcca554601233dfeb8fa704d749f10ef23874d102ed8d73f2edede951515ce9a0fdfd19e6fe36d55ceae63b81b6578965518c7eedb907f1183f9560497486d63682764983fef108c87438c638eb9ce79f4aadaeea0d348165daefc29973972aa30aa4e7a00001ec0566413013600639c85c739af3ea534dec7b30acd24ae7556771bf956c9ed8ee6ba5d1eef7c7960b91dd8f4ff38ae16dee76c619b3827e418e0e067f4adcd3aed8025c0040e46e008c715c13c3739ec51c5fb357b9dddadc89404bb31b14fba9cff9e94c96e0470e0c62463c6e2a4823a8ea7d40e6b06def02bc8cce880ae4b1c9233fceb3754f10dbc16e22840970c49024ca8c9e38f6f4ed44708913533094b6372fee8244cc0003716ea39c9ac09f5b30a3c96c893153825d801dfeeaf56c573baa6a72de302d316cff0000e02ff8d46ccab0a93bc5c4636ae3eee3924fae7935d50846279f56acea750bebb7bb93cd95dddce4b135401dce36f6cf029f237cbc6011c7bfbd3631ce7a003807f9d775086a8f33112d0a9abc805bf5c86607ae722bd07f64dd2e4d5fe3a786a0895488ef5676c8ce1630643ffa0d79b6b0d8644c8e724d7bc7ec156104df1b6de6b80736f637324243606fc05e7d46d66af4766fc91e054776cfd0a1d28a0515cc6614514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500159be26d5e3d134896fde279d832c71429f7a591885441f52473dbad69579e7c7cbd92dbc1b1476b70b6f78f771c904ac48f2cc677678f52157fe054d2bb03e44f8fbaa243717ecd73149717b7b3cd33c594df872a09e4f2769c13d88af08b3d3e59b5a86d9eda4899995955b20e18020e0fa8e7f1aea3e2b6b4351d65a1b80c0c402fcb20c8c718ce3e63f974ab9f0e6d2db50bfd15922965bc492517f24849057a201dba01f99ab7abb1d71565a9eb1e1db68b4ed192dd8121d022a94c9562086391d383dffad705f12756637ae8b931a70573c57a0ea5722295d961548614237051bcbf2a7241e9f2e3f015e29e2eb9926ba6990ab0de723b2e3a67ebfe3436ada9a514dcae8c6bdd40cd6ad6ce8b24692bcb130c0f9dc00771ea40dbc73c73eb5422925deac13951d941e31ffd6356af6c8432c42d9c5c1783ce6f9082a4a6e61ea76fafb1a8619505adc23db12ec01470c405e9c91df233f9d70b4e5b1ea29f2e8f4268cbcb22cae4844da0316c81e809e993fd2aedb6a1b63330706551c296c16fa71db8ff0026b21e79995d84ff00ba6c0603819e7191edcfd334c80852fb663819dbc03ce3f4ef428584f1093b17a4d42f2e8ecddb831daaa0f423da98d204895ca9de4f0470011fe41fc693cc3023452431979402adb06477041f5350afef2239dcafc6dcf423a7352d2348ca4cb2f2a392233b11792adf78f3dcf7c531d8eedd202acc320e7fa55611b21cb9046dc821b8356e0b4925049523b0e7f9511895cedeac1e46313809f348701c8e5877c7e9f9d22a048f043671838f5a490ac4cca159dc70401d315a3e1fb65bbb9845f4cb0db31c305520f718c9fa1fcabb28a57d0e2c4ceeb539bd611fed21821da1719ed9af7bfd8eae6cf49f108d6dae01b8b5b88c30ec91b7caff00f8eb1e7b54f3787f4cb8f861ade9f6b68aad004ba1b47cee17a827a9fa570ff052f56dfc4d0dabc212deeb7a32a8c0192060b67dc0c57b187a0a355736aa4bfe01f395eab9464e3d0fd3a078a2b88f825ac9d63c036b1c8f7725c69cc6c2792e7ef48f181f3e7b820a9cfbd76f5e55483849c5ee8da325249a0a28a2a0a0a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800af9abf6a6f15dac5abcb626fa58ce9d6e142c670048f827dfee9527a74039cf1f46ea7790e9fa75c5f5c3aa436f1348ecc700003279afcf9fda37c5cfa9ea37625431b5f49f68757e5e3247dcddd957246319e073daae0ba974d5e4791eb376b2dd5edbabdace269f0d384e4e338da48e073f53815ebbf0874a920b28ee6475c6e05b7ae4bf1dbdfbe7ea2bc6f4695e5be49276fdd2ab13b9b3c0192064fb7d6bdafc35e32d2e3b036763a6dcdeb229da18900b81c7caa371c9c0e08e0d3474bbb35fc7725d4b66969671c923b31212304b7e95c2e87f0af5ef145dc6649edeca2963332f98f9664076960a3d0f1cd7d07e0bb1d404315f5fc76c6dcc5b4da242a1bcc76e4973ce006da393f2e4727af337135c6996eac25b4d3668cc9f6881c85945b13f247fc580486279ce4e4e7355caada931aad6913c9b5cf04693e1fb719b97b9930caccc0a3118c74eb8cd79feb921242c2a102120a8231d78c7ad761f1075eb696f905b6a0248604652a1b83f5038c01c0fa579edfcf1b48b207f30b0cb065c6d393d3f0c56536a2b43b29ddeb2645b4049cc88ce4fdd39c6d6cfa77e334e7897ce6f211976e015639e71cf3c75e4d2daba8ba8a69e36785719556da587d4e7f3a7a288e40e59be4190579193eddab95b763a2314ddec3e28435b97dd1704f04fce0e339c669919f302aca19e35c81c919c0e9e83d6a49e216f2c89710cab3a0f986ec15618eb9f6fe755a394c5bc15565618507b739c8f7a46a9ab58b50ef9e448238cbc9b49e473b40c93f8007f2a3732ac2ee72b221284938c6483fd6a152eb2b488db0853f3212382391ebeb9a7b18e524b6e5c01b406e0703a7eb4fa0d4b51d2aa25b06cab1c329403907d7dc7a7d2ae684eff270b8c94c1e491df8f4acfb831f9636c6ca78c8e4823eb52d8ee575f90aaf5ce3fad6d49da4635b589ef9f0f6f60d42e67d30dc4452e6036ee157ee865e320e41af19f26eb42f1ccd000a1ad2e5896fbbb002703f957a3781aebc88adaebe543163b7be4015ccfc77b616de379f54b667586fe08e54503ef9206410467a57b6a5fba52eccf9c9c6d55aee7d79fb32eb3e76b77d1bead2b5bdfda472c36b2e02b4cbf7dd3df695040ecb9ed5eff5f097ecd5ad417375a16a37716574dbe85d4898ab2e498cfd400e4fb8183c57ddb5cf98c57b45516d257230da45c3b0514515e79d0145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500739f139913e1f6b9239c04b3770776df980caf3c7702be11f8dde113a46a51c925d8d41e78a39598a98e4cb139db80576eec2f6eb5f74fc598bcef875ad2e7005b1761b436e0a412307d40c57c85fb475c5bda5ae8f79265a036b0bb43bcaabed65273eb95c8c67ad6b0f859506d491e156de1dbdb8bd5c2aa0f33aef5650d8e84a8c03d3df915ef7f0bbe0978b358782ed8d869d22dcb4d2c7757321324649030501c1272704827a8e840f1fd235a4b5d552fa12210d2b4b2e3901c827cc00654004f1b71d0702bebef869e33d22c2d965fec9863c5b0883a64c87612c231939391d3683d3e94d2d3436a93696843e27f86bab4c5ac9bc4f696b0c491c92416f6e16525482026f63b87de209fe25ed8e3c2fc67e0cb0d3e14b9d775cbdbabeb9527cb9e62a1a3538000c03f747d4719f4af72f1df8cb475f1869f1c5a8eb462b081ae5b4f8dc470b6e6382ccaff3942b8da7231dfa8af15f889a8787b58d685da5a25b31565ca8f940624e4a8e9d39f6cd3b69a914a52bab1e65acd868b1c28f67630232ab33091d8f987e6c7de3e98c7f339c0e327915549f2dd37f4da836b723231d3b678fa5745e29d7e4171369e92cbb4607ef3e5c1cfcc33d70727d3803d2b8f033712bf2912b1f941ddb7d3f0f7ae7aa91df1a9ca89a225641b53631c8fbb91b0e413efd6a59916048fcb904c5930ea14a98db2460fbf4e7dea9a38598ee6cc678c91d3b62ad08ae1ac8dc1ded02384675c1c3104aae7df693f81ac5a37a73d342577deb86c264700f739f5ff1a82e14188b893386fba7939f5f6a94c3318bed255c46ce4248c38623048dddc8c8fcea0014c65a41b58631db3f51fe150d58df9f996a4eb2868238bcc2c14602e3a03c9fd735080c5c94623fbdedc52411c8f70a88ab24a7e51195fc2a582ce5ddb0b63046e2b93c1efc75abd5a324fde09252093092a807ddce7f3c524132e54b1ddb78c6ef5eb8f7ad34f0e6ad7a07d8b4cbe998a8660223927d07ad48be0ed7a19375c69d3431ff00b6369c7e35508b4f609cafa36757e0790fd988966011595f6900e307b77e7fcf5adcf8c96d697fe0bd2f502cd1c96fb9328305c93df8ec39f5e2b95d0a0d4ac0092078e49948023cf5e704fa74ad0f1b4925c68a5c31f29b21222762a16ea4fe5fad7af465ee38b3c5c4d3f7d486fc0ad55aca4bcb69216f2a5478fe51ed9c03edd6bf473c0ba89d5fc17a2ea8c5775dd84331dae1c659013c8e0f5afcc4f87e4c5f6b68a574621b943c6e507907bf5fcabf42ff00667f134fe2af837a2dfdcc1e4cd6e86cdb08155fca3b43281c60803f1cd4e25b7421e5739e314aa37dcf4aa28a2bcf350a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a28030be20dadd5f782359b4b270b3c967205c8c86f94e57f11919ed9af89be38dd2ea9e09d1cda491ee68cc2a1946e65c8f9771e011c9c938e3ad7de92287428c010460835f047c56f0ecdfd89ae69914e8afa15ecc0a9e3f76242a5bf54381d89ad69f5438ee78cf87eeee5eee0b68985cdac2a30704ed1d4039ee3a6071c57ace93e2ad3f4495b519994ee09b72df7986e5c28fa1c7a735e2abf65b5bd778819430062936e0018e78207ff5b1d4f5a5b9d4ee65b9f31264548785040249208c807a0e3f0e29dec8df7d0f5ed67e2958eafa9dcd8df6fb69d64f2d5b72b265491c30ea339ef839ae3bc457cd36e76b958c4498c15e707392bc8cf5031ee78ae0982bdca3941d7047552b8e3f4addb8d4f3a20d327b149c46e1edef1b76f09ce53838c65bdfa0a519df7294790c5d62cf51b311cd78922f9f12ca8c5f2769276e71d33b4e01c1aa722931abb095e46c05073d3b1e9dfb7d2b4353d6efef34efecc9da364f315da5232edb14aa8c9fe1038005416fa8cd1e88fa6b2c4f6ff68f38e07cc1b6e01cf718ce3ea6b196e36d396fa093db4b6eb199d9d63772d1c9ced75c952ca08f552292daee6f2ded9267587787dab9c330e0363d704f3ee6a163b8c30998ccb9c003240c93c7ebd3de8da2291658c6e8c632541e33db9ef50d1709d9e869c1303e5a3b79906d6658fccc056dbcf5f7c67d715b9a646b3ac6b3a2911e576151f2f39e98f5ac3d32d5a56fdec60b632b8e091d3f1e7fad76da169836fddc9c671d6b4a71ea7639d96a5db3b5b5640258234525573b01ce7803deba1d0cc363a8b0482de08c42482e01fa60566c9a7858a3dc81ca7cc1997a11fcab97d7b5796d6668964dbc1e028c907d33cf4ad1d9231d64cf43d7fc6f67691848fe69e104ab46390720f03d2bcffc51f12f56d7ae374fc45bb1b57ae3fc6b9c4866bf4cc9bd487c92e38207bd623810cf22a90e55c818e87af358b9be85ca2a07636dac42d2b1824dc8cd81bd30dc746ea477ab3e2fbff3f448e1461be460a0c87031ebefc57102e18329c642638181c7e5cd5fd42f924b08d24dce18800673b40c127ffd58aeda535c8ce0afabb9d27c3583cdb936c8c8aec7cb258ee5dc780700f726bf50740d36cb47d1ed74cd3ed61b5b5b78c247142bb5140f415f9bbfb386876fe22f1ee93a55d42f35bdddfc693a44092635396c770300927d326bf4bd46d5007414621fbb1472adc5a28a2b90a0a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800af8c3f6bed15749f1c6a372a408b548a3ba58fb16da11ff54cff00c0abecfaf02fdb4fc309a8f812d3c491c3ba5d2e531cc4704452719cfb384fccd5d37690d6e7c1da9a5bea57b6ff0067babbb9b9f25125471d1b9ce18f01578cf1ebf5aca9a161398e4223390a72b8c9f5fa56cbea77967a995b3945b88cb46cccaad180d8043285c1c95ef9cf19e9592ba84aaabe6c48703cb67272d8f4fe5f95292364d2644efc9848e037193d2b534e912f34d6b3ba995655c2db87036a2f258ff87d4d63c6cc673182bb9cf048c714bff2d0e08257b8f6acd3e566e9a9a2c4d65190cc92b3610e3e5ce081dfd3ff00ae2abdad9dcdd65a28449847639f970146e272782703a56da6f984573a7c0cf332ee988e7690a492723a7ca58fb62b9e984916d21c95238edf5e2a9f9184d72bd4d1d26dee7554974cb6b2b792e006b869db08d1a4684b649206d0013ea481d6aa8530cbe5ba167c74278fad431cad6f219ade668dc0c30e84e7a8fa5395da67f31c33c8dce6a5a2e9c969dce83468dda43b941766e770e735e9be1d84240ac4738c62bce7406093aa8e42b6306bd234f9fc98959c80a062ba22b4369cfa0df165f8b0b6fde332c7824a86c64e38af37b457d4ef48ce1646e1b3d1719ebe98f5ad5f1aea2da85dcd6b04a5b8c9c7a67a63d2a99dfa6d86d95163ba9d46df9f2523ce318f7c7e43deb9ab4f5b236a2b4bb2bebf7210fd92dc948a318ebc9f5c9fc2b05706400a8e73800fe153dcc9924c8ebcf41daa95d4a32a0a32be3041e838a98dd9955ab660e46f5cf2075da3b55e7b9822ba8da3b8dd136402ebf36de832074359702c8ee554e71d7d2aee976d25e5dc76b0aee77ff673d7af6fd6ba29b6b439272e6d4fa7ff0060fd0e79fe21b6a86d6630d9d9c9234aa06c47701543679e417c63d3d2bee3af04fd8b3c296da3f802eb5d6b4bb86fb509fc9669815578621f2141dc659fe6eff415ef7575e579fa18851451588051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140056678af45b4f11786f50d0efd49b6beb77824c750186323dc75ad3a2803f28be23f8727f0d789af346d460786faca5759a19542f6ca9cf420f07fe0431d78e4ac2d5ef2e046b2a27ca482e4e38ec4f6afd09fdad7e0537c48d307887c371c69e25b48b618890ab7b18e4293d038e704fd0f623e08bdf0e6afa36ab369baada5c6997f0315782e6328df88355277d4d17bcca7e5491baa00b943d41c8eb4e8964804cc62591df80c7f879eb5afa6e957379711c11a26f6e090dc0faff009ef5ed5f0b7f66df1978ada2babf81b4bd3db04cd7085323fd907e66fc0007fbd512945e874a8492e6d9799e31e1b0d70e63b53325d3294d88a5b23ae78e9cd64eb363241a9c966edb5924c1f94e5b9c671fe35fa65f0b7e097823c050c72da5825f6a2b826eee50121bd557a2fd793ef5f397edebf0ae4b2d561f887a359b7d8aebf77a988d00114dc05727d1c71fef0f56a9845adc9af5a33492fbfb9f2348abe6108c48c775c5481d1590a83b40f5e7a7f8d31c060db78ee3279c7a7eb51f43c1cd51ce9b4ce9f459a38a58f63ef5c1383db93f957537facc76ba69e4938e0f7ae074997ca90b3024e3802b511a6bf9e28921694cafb22446f989e38c73eb44aada363ba9d3752d62ef872ca0d5a7babd9639a410299a62abf75473c73c93d318ef599ad6ab777d72cef1e198f403000afbb7f641f84f6fe17f0c7f6eead6b1bdfdd03e5ef4ce3230c467b7f083dc6e3d08ad8f8b7fb357817c69e6df69310f0deacf93e75a463c990ffb71703f15da7eb59463cfab26b55f66fd9c7e67e78a5bc73c28b2394959be624718e7f2ed51cf6aeb95dc0ed1c60e703af5e86bd97e22fecf9f123c19249249a2c9aad82e48bbd354cc98f565037afe231ef5e517b6d708ed04a8e8e3828576907dc1adec92d0e74d331e3d913fef149da795cfdefc7b57a6fc08f0addf8f3e2059d9431326e9577344bcc69c027e8a326aafc3ff0085bacf8b6f523b446b867236dbda46657fc71f2a0f762057de3fb3bfc22b1f869a199658a23abdca6d9990e444bd7603dce4024fb0c70399a73d6e8ba94a54a3ef6efa1ea1a6595ae9ba75b585942b0db5bc4b1451af45551803f2ab14514ce50a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800ac9d7fc33e1df10204d7343d375355e17ed56c92e3e9b81c56b5140181a1f82bc1fa1c9e6e8de17d1b4f93fbf6f651a37e6066b7f028a2800acef12e89a6788f41bdd0f58b55bab0bd88c33c4491b94fb8e47d4568d1401f9c3f1ff00f674f16f80f59bbbfd134ebbd63c37b8bc1736d119248938e2555e4119c6ec60e33c74af108e36491a364018f0438e473fa57ec6e0563ea5e15f0c6a5319b51f0e68f7b21eaf71631c8c7f165343d4b8cecf547e54681a64d772c56f0c70172fd643d73db8e4d7d55fb38fecf7235dc3aef882dae228461b74f11899c7f76356c3007bb9c71f74771f58e97e1bf0ee952799a5e83a558bff007adace38cfe6a056a62b1746eeed9d9f5e71872d38d9f7ff00223b7862b78238218d638e350888a3014018005494515b1c00466b3efb43d16fa4f32f748d3ee5ff00bd35b239fcc8ad0a28020b3b3b4b38845676b0dbc63a2451841f90a9e8a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2800a28a2803fffd9);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_ofertas`
--

CREATE TABLE `productos_ofertas` (
  `id_registro` int(11) NOT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `id_oferta` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Relación M:N productos ↔ ofertas';

--
-- Volcado de datos para la tabla `productos_ofertas`
--

INSERT INTO `productos_ofertas` (`id_registro`, `id_producto`, `id_oferta`) VALUES
(1, 1, 2),
(2, 2, 2),
(3, 3, 2),
(10, 6, 4),
(4, 9, 1),
(5, 10, 1),
(8, 13, 3),
(6, 17, 1),
(7, 18, 1),
(9, 20, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos_vendidos`
--

CREATE TABLE `productos_vendidos` (
  `id_registro` int(11) NOT NULL,
  `id_venta` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `cantidad` decimal(10,2) NOT NULL DEFAULT 1.00 COMMENT 'Unidades, kilos o litros reales vendidos',
  `precio_unitario_vendido` decimal(12,2) NOT NULL DEFAULT 0.00 COMMENT 'Precio histórico al que se vendió el producto'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Productos incluidos en cada venta';

--
-- Volcado de datos para la tabla `productos_vendidos`
--

INSERT INTO `productos_vendidos` (`id_registro`, `id_venta`, `id_producto`, `cantidad`, `precio_unitario_vendido`) VALUES
(3, 2, 1, 1.00, 0.00),
(4, 2, 2, 1.00, 0.00),
(6, 4, 10, 1.00, 0.00),
(7, 4, 20, 1.00, 0.00),
(8, 4, 18, 1.00, 0.00),
(9, 5, 1, 1.00, 0.00),
(10, 6, 35, 1.00, 0.00),
(11, 6, 56, 1.00, 0.00),
(12, 7, 6, 1.00, 0.00),
(13, 8, 20, 1.00, 0.00),
(14, 9, 56, 1.00, 0.00),
(15, 9, 55, 1.00, 0.00),
(16, 10, 61, 1.00, 0.00),
(17, 11, 68, 1.00, 0.00),
(18, 12, 68, 1.00, 0.00),
(19, 13, 28, 1.00, 0.00),
(20, 13, 14, 1.00, 0.00),
(21, 14, 28, 1.00, 0.00),
(22, 15, 1, 1.00, 0.00),
(23, 16, 2, 1.00, 0.00),
(24, 17, 28, 1.00, 0.00),
(25, 17, 18, 1.00, 0.00),
(26, 17, 61, 1.00, 0.00),
(27, 18, 56, 1.00, 0.00),
(28, 18, 55, 1.00, 0.00),
(30, 20, 18, 1.00, 0.00),
(31, 20, 15, 1.00, 0.00),
(32, 20, 72, 1.00, 0.00),
(33, 20, 79, 1.00, 0.00),
(34, 21, 73, 1.00, 0.00),
(35, 21, 18, 1.00, 0.00),
(36, 22, 79, 1.00, 0.00),
(37, 22, 81, 1.00, 0.00),
(38, 23, 73, 1.00, 0.00),
(39, 23, 18, 1.00, 0.00),
(40, 23, 20, 1.00, 0.00),
(41, 23, 28, 1.00, 0.00),
(42, 23, 79, 1.00, 0.00),
(43, 24, 73, 1.00, 0.00),
(44, 24, 20, 1.00, 0.00),
(45, 25, 10, 1.00, 0.00),
(46, 25, 73, 1.00, 0.00),
(47, 26, 81, 1.00, 0.00),
(48, 26, 8, 1.00, 0.00),
(49, 27, 61, 1.00, 0.00),
(50, 27, 8, 1.00, 0.00),
(51, 28, 56, 1.00, 0.00),
(52, 28, 79, 1.00, 0.00),
(53, 29, 67, 1.00, 0.00),
(54, 29, 1, 1.00, 0.00),
(55, 30, 71, 1.00, 0.00),
(56, 30, 5, 1.00, 0.00),
(57, 31, 73, 1.00, 0.00),
(58, 31, 18, 1.00, 0.00),
(59, 32, 73, 1.00, 0.00),
(60, 33, 18, 1.00, 0.00),
(61, 33, 73, 1.00, 0.00),
(62, 34, 73, 1.00, 0.00),
(63, 35, 73, 1.00, 0.00),
(64, 35, 32, 1.00, 0.00),
(65, 36, 32, 1.00, 0.00),
(66, 36, 28, 1.00, 0.00),
(67, 37, 14, 1.00, 0.00),
(68, 38, 14, 1.00, 0.00),
(69, 39, 14, 1.00, 0.00),
(70, 40, 10, 1.00, 0.00),
(71, 41, 13, 1.00, 65.00),
(72, 42, 60, 1.00, 378.00),
(73, 43, 60, 3.00, 378.00),
(74, 44, 12, 3.00, 28.00),
(75, 45, 11, 10.00, 38.00),
(76, 46, 81, 1.00, 22.27),
(77, 47, 11, 1.00, 38.00),
(78, 48, 67, 1.00, 82.03),
(79, 48, 55, 1.00, 84.24),
(80, 49, 56, 1.00, 11.00),
(81, 49, 76, 3.00, 34.32),
(82, 50, 5, 3.00, 42.00),
(83, 50, 69, 3.50, 0.04),
(84, 51, 18, 3.00, 22.00),
(85, 51, 83, 3.00, 48.72),
(86, 51, 14, 3.00, 48.00),
(87, 52, 68, 2.50, 41.76),
(88, 53, 84, 1.00, 44.00),
(89, 54, 32, 1.00, 14200.50),
(90, 55, 78, 1.00, 55.00),
(91, 56, 85, 1.00, 4466.00),
(92, 57, 32, 1.00, 14200.50),
(93, 57, 83, 1.00, 48.72),
(94, 58, 87, 0.50, 84.00),
(95, 59, 88, 1.00, 26.68),
(96, 60, 88, 1.00, 26.68),
(97, 61, 88, 1.00, 26.68),
(98, 62, 88, 7.00, 26.68),
(99, 63, 88, 5.00, 26.68),
(100, 64, 73, 1.00, 93.14),
(101, 64, 18, 1.00, 22.00),
(102, 64, 20, 1.00, 26.00),
(103, 64, 14, 1.00, 48.00),
(104, 65, 73, 1.00, 93.14),
(105, 65, 18, 1.00, 22.00),
(106, 66, 1, 1.00, 22.50),
(107, 67, 20, 1.00, 26.00),
(108, 68, 5, 1.00, 42.00),
(109, 69, 5, 19.00, 42.00),
(110, 70, 61, 1.00, 16.50),
(111, 71, 61, 4.00, 16.50),
(112, 72, 61, 5.00, 16.50),
(113, 73, 1, 2.00, 25.00),
(114, 73, 2, 1.00, 35.00),
(115, 73, 3, 3.00, 15.00),
(116, 74, 10, 1.00, 14.00),
(117, 75, 5, 2.00, 42.00),
(118, 75, 71, 1.00, 125.00),
(119, 76, 79, 1.00, 369.00),
(120, 76, 28, 1.00, 14200.50),
(121, 77, 73, 1.00, 93.14),
(122, 78, 5, 1.00, 42.00),
(123, 79, 49, 1.00, 260.00),
(124, 80, 18, 1.00, 22.00),
(125, 81, 61, 1.00, 16.50),
(126, 82, 5, 1.00, 42.00),
(127, 83, 55, 1.00, 84.24),
(128, 84, 74, 1.00, 42.60),
(129, 85, 78, 1.00, 55.00),
(130, 86, 13, 1.00, 65.00),
(131, 87, 90, 1.00, 113.56),
(132, 88, 90, 1.00, 113.56),
(133, 88, 68, 1.33, 41.76),
(134, 89, 18, 1.00, 22.00),
(135, 90, 91, 1.00, 44.00),
(136, 91, 73, 2.00, 93.14),
(137, 91, 4, 1.00, 85.00),
(138, 91, 68, 2.30, 41.76);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sistemas_pos`
--

CREATE TABLE `sistemas_pos` (
  `id_sistema_pos` int(11) NOT NULL,
  `nombre` varchar(150) NOT NULL COMMENT 'Nombre del comercio o sucursal',
  `correo` varchar(150) NOT NULL COMMENT 'Correo del administrador del sistema',
  `contrasena` varchar(255) NOT NULL COMMENT 'Hash de la contraseña de acceso',
  `id_licencia` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Entidades que utilizan el sistema POS';

--
-- Volcado de datos para la tabla `sistemas_pos`
--

INSERT INTO `sistemas_pos` (`id_sistema_pos`, `nombre`, `correo`, `contrasena`, `id_licencia`) VALUES
(1, 'Sistema Principal', 'admin@pos.com', 'hash_de_prueba_temporal', 1),
(2, 'prueba Dos', 'prueba.dos@gmail.com', '12345678He$', 1),
(3, 'Electronic ARTS', 'arts@gmail.com', '1234', 1),
(4, 'Muebles Roble', 'roble@rob.com', '12345678H$', 1),
(5, 'Arely', 'arelygonzalezgomez4@gmail.com', 'Holaquehace123#', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `stock_productos`
--

CREATE TABLE `stock_productos` (
  `id_stock` int(11) NOT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `stock_actual` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Cantidad actual en existencia',
  `ultima_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp() COMMENT 'Fecha y hora de última modificación'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Stock actual por producto';

--
-- Volcado de datos para la tabla `stock_productos`
--

INSERT INTO `stock_productos` (`id_stock`, `id_producto`, `stock_actual`, `ultima_actualizacion`) VALUES
(1, 20, 20.00, '2026-06-22 18:44:33'),
(2, 1, 136.50, '2026-06-22 18:19:43'),
(3, 10, 4.00, '2026-05-18 14:19:46'),
(4, 18, 17.00, '2026-06-15 20:28:53'),
(5, 14, 11.00, '2026-06-14 16:00:29'),
(6, 13, 19.00, '2026-05-18 14:59:04'),
(7, 12, 20.00, '2026-06-06 14:52:30'),
(8, 16, 45.00, '2026-03-09 21:01:11'),
(9, 8, 0.00, '2026-05-04 16:56:39'),
(10, 6, 103.00, '2026-06-06 14:51:10'),
(11, 11, 44.00, '2026-05-18 16:32:35'),
(12, 17, 99.00, '2026-03-09 21:01:52'),
(13, 4, 55.00, '2026-03-09 21:02:15'),
(14, 19, 77.00, '2026-03-09 21:02:15'),
(15, 7, 66.00, '2026-03-09 21:02:50'),
(16, 21, 86.00, '2026-03-09 21:02:50'),
(17, 23, 34.00, '2026-03-09 21:03:09'),
(18, 3, 23.00, '2026-03-09 21:03:09'),
(19, 9, 103.00, '2026-04-17 21:11:12'),
(20, 5, 174.00, '2026-06-22 18:48:05'),
(21, 15, 17.00, '2026-04-13 18:06:36'),
(22, 2, 38.00, '2026-04-11 10:51:03'),
(23, 24, 0.00, '2026-03-09 21:17:20'),
(24, 39, 60.00, '2026-03-16 10:58:30'),
(25, 41, 0.00, '2026-03-16 10:55:30'),
(26, 43, 100.00, '2026-03-16 11:06:45'),
(27, 44, 75.00, '2026-03-16 11:13:20'),
(28, 46, 10.00, '2026-03-16 12:05:59'),
(29, 49, 100.00, '2026-03-16 12:45:51'),
(30, 55, 2.00, '2026-05-18 19:33:37'),
(31, 56, 0.00, '2026-05-18 19:35:19'),
(32, 37, 15.00, '2026-03-16 15:25:20'),
(33, 38, 5.00, '2026-03-16 15:25:20'),
(34, 35, 17.00, '2026-03-17 22:58:10'),
(35, 57, 5.00, '2026-03-18 11:23:52'),
(36, 59, 50.00, '2026-03-18 14:51:45'),
(37, 28, 31.00, '2026-05-17 22:55:50'),
(38, 60, 51.00, '2026-05-18 15:06:00'),
(39, 32, 46.00, '2026-06-08 19:13:26'),
(40, 61, 20.00, '2026-06-22 19:24:08'),
(41, 62, 50.00, '2026-04-02 23:32:19'),
(42, 67, 3.00, '2026-05-18 19:33:37'),
(43, 68, 44.90, '2026-05-21 20:49:54'),
(44, 69, 2001.50, '2026-07-09 20:48:35'),
(45, 70, 10.00, '2026-04-13 09:28:31'),
(46, 71, 18.00, '2026-05-04 21:23:41'),
(47, 72, 4.00, '2026-04-13 18:06:36'),
(48, 73, 39.00, '2026-06-15 17:52:52'),
(49, 74, 5.00, '2026-04-13 10:26:54'),
(50, 75, 3.00, '2026-04-13 11:17:40'),
(51, 76, 2.00, '2026-05-18 19:35:19'),
(52, 78, 2.00, '2026-06-02 22:12:12'),
(53, 79, 37.00, '2026-06-22 19:54:10'),
(54, 80, 5.00, '2026-04-13 12:38:30'),
(55, 81, 100.00, '2026-05-18 15:18:49'),
(56, 82, 5.00, '2026-04-23 21:43:19'),
(57, 83, 21.00, '2026-06-08 19:13:26'),
(58, 84, 4.00, '2026-05-25 18:46:14'),
(59, 85, 10.00, '2026-06-08 17:24:06'),
(60, 86, 30.00, '2026-06-15 20:34:38'),
(61, 87, 35.20, '2026-06-10 21:50:54'),
(62, 88, 85.00, '2026-06-15 20:48:43'),
(63, 89, 100.00, '2026-06-22 20:08:09'),
(72, 90, 50.00, '2026-07-06 19:14:16'),
(75, 91, 30.00, '2026-07-09 21:21:22');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id_venta` int(11) NOT NULL,
  `id_sistema_pos` int(11) NOT NULL,
  `caja_asignada` int(11) DEFAULT NULL,
  `fecha` date NOT NULL COMMENT 'Fecha de la venta',
  `total` decimal(12,2) NOT NULL COMMENT 'Total de la venta',
  `efectivo_recibido` decimal(12,2) NOT NULL COMMENT 'Efectivo recibido del cliente',
  `efectivo_devuelto` decimal(12,2) NOT NULL COMMENT 'Cambio devuelto al cliente',
  `forma_pago` enum('EFECTIVO','TARJETA','TRANSFERENCIA') NOT NULL DEFAULT 'EFECTIVO',
  `hora` time NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Registro de ventas';

--
-- Volcado de datos para la tabla `ventas`
--

INSERT INTO `ventas` (`id_venta`, `id_sistema_pos`, `caja_asignada`, `fecha`, `total`, `efectivo_recibido`, `efectivo_devuelto`, `forma_pago`, `hora`) VALUES
(2, 1, NULL, '2026-03-17', 150.50, 200.00, 49.50, 'EFECTIVO', '21:48:35'),
(4, 1, NULL, '2026-03-18', 350.75, 500.00, 149.25, 'EFECTIVO', '21:48:35'),
(5, 1, NULL, '2026-03-18', 0.00, 0.00, 0.00, 'EFECTIVO', '21:48:35'),
(6, 1, NULL, '2026-03-18', 167.00, 167.00, 0.00, 'EFECTIVO', '21:48:35'),
(7, 1, NULL, '2026-03-18', 56.00, 100.00, 44.00, 'EFECTIVO', '21:48:35'),
(8, 1, NULL, '2026-03-18', 26.00, 500.00, 474.00, 'EFECTIVO', '21:48:35'),
(9, 1, NULL, '2026-03-18', 95.24, 500.00, 404.76, 'EFECTIVO', '21:48:35'),
(10, 1, NULL, '2026-04-03', 33.00, 50.00, 17.00, 'EFECTIVO', '21:48:35'),
(11, 1, NULL, '2026-04-10', 112.75, 112.75, 0.00, 'EFECTIVO', '21:48:35'),
(12, 1, NULL, '2026-04-10', 935.42, 935.42, 0.00, 'EFECTIVO', '21:48:35'),
(13, 1, NULL, '2026-04-11', 12296.50, 12296.50, 0.00, 'EFECTIVO', '21:48:35'),
(14, 1, NULL, '2026-04-11', 9940.35, 9940.35, 0.00, 'EFECTIVO', '21:48:35'),
(15, 1, NULL, '2026-04-11', 100.00, 150.00, 50.00, 'EFECTIVO', '21:48:35'),
(16, 1, NULL, '2026-04-11', 120.00, 150.00, 30.00, 'EFECTIVO', '21:48:35'),
(17, 1, NULL, '2026-04-11', 11539.00, 11539.00, 0.00, 'EFECTIVO', '21:48:35'),
(18, 1, NULL, '2026-04-11', 95.24, 100.00, 4.76, 'EFECTIVO', '21:48:35'),
(20, 1, NULL, '2026-04-14', 226.42, 226.42, 0.00, 'EFECTIVO', '21:48:35'),
(21, 1, NULL, '2026-04-14', 57.57, 100.00, 42.43, 'EFECTIVO', '21:48:35'),
(22, 1, NULL, '2026-04-18', 420.31, 450.00, 29.69, 'EFECTIVO', '21:48:35'),
(23, 1, NULL, '2026-04-26', 15197.72, 15197.72, 0.00, 'EFECTIVO', '21:48:35'),
(24, 1, NULL, '2026-05-04', 119.14, 119.14, 0.00, 'EFECTIVO', '21:48:35'),
(25, 1, NULL, '2026-05-04', 107.14, 107.14, 0.00, 'EFECTIVO', '21:48:35'),
(26, 1, NULL, '2026-05-04', 98.81, 120.00, 21.19, 'EFECTIVO', '21:48:35'),
(27, 1, 1, '2026-05-04', 109.00, 150.00, 41.00, 'EFECTIVO', '21:48:35'),
(28, 1, 1, '2026-05-04', 469.04, 500.00, 30.96, 'EFECTIVO', '21:48:35'),
(29, 1, NULL, '2026-05-05', 94.08, 100.00, 5.92, 'EFECTIVO', '21:48:35'),
(30, 1, NULL, '2026-05-05', 504.40, 550.00, 45.60, 'EFECTIVO', '21:48:35'),
(31, 1, NULL, '2026-05-05', 115.14, 115.14, 0.00, 'EFECTIVO', '21:48:35'),
(32, 1, NULL, '2026-05-09', 93.14, 93.14, 0.00, 'EFECTIVO', '21:48:35'),
(33, 1, NULL, '2026-05-09', 115.14, 150.00, 34.86, 'EFECTIVO', '21:48:35'),
(34, 1, NULL, '2026-05-09', 93.14, 100.00, 6.86, 'EFECTIVO', '21:48:35'),
(35, 1, NULL, '2026-05-10', 14293.64, 14293.64, 0.00, 'EFECTIVO', '21:48:35'),
(36, 1, NULL, '2026-05-18', 28401.00, 28401.00, 0.00, 'EFECTIVO', '21:48:35'),
(37, 1, NULL, '2026-05-18', 336.00, 336.00, 0.00, 'EFECTIVO', '21:48:35'),
(38, 1, NULL, '2026-05-18', 240.00, 240.00, 0.00, 'EFECTIVO', '21:48:35'),
(39, 1, NULL, '2026-05-18', 48.00, 48.00, 0.00, 'EFECTIVO', '21:48:35'),
(40, 1, NULL, '2026-05-18', 56.00, 56.00, 0.00, 'EFECTIVO', '21:48:35'),
(41, 1, NULL, '2026-05-18', 65.00, 65.00, 0.00, 'EFECTIVO', '21:48:35'),
(42, 1, NULL, '2026-05-18', 378.00, 378.00, 0.00, 'EFECTIVO', '21:48:35'),
(43, 1, NULL, '2026-05-18', 1134.00, 1134.00, 0.00, 'EFECTIVO', '21:48:35'),
(44, 1, NULL, '2026-05-18', 84.00, 100.00, 16.00, 'EFECTIVO', '21:48:35'),
(45, 1, NULL, '2026-05-18', 380.00, 380.00, 0.00, 'EFECTIVO', '21:48:35'),
(46, 1, NULL, '2026-05-18', 22.27, 22.27, 0.00, 'EFECTIVO', '21:48:35'),
(47, 1, NULL, '2026-05-18', 38.00, 38.00, 0.00, 'EFECTIVO', '21:48:35'),
(48, 1, NULL, '2026-05-19', 166.27, 166.27, 0.00, 'EFECTIVO', '21:48:35'),
(49, 1, NULL, '2026-05-19', 113.96, 150.00, 36.04, 'EFECTIVO', '21:48:35'),
(50, 1, NULL, '2026-05-19', 126.14, 126.14, 0.00, 'EFECTIVO', '21:48:35'),
(51, 1, NULL, '2026-05-22', 356.16, 356.16, 0.00, 'EFECTIVO', '21:48:35'),
(52, 1, NULL, '2026-05-22', 104.40, 104.40, 0.00, 'EFECTIVO', '21:48:35'),
(53, 2, NULL, '2026-05-26', 44.00, 44.00, 0.00, 'EFECTIVO', '21:48:35'),
(54, 1, NULL, '2026-06-02', 14200.50, 14200.50, 0.00, 'EFECTIVO', '21:48:35'),
(55, 1, NULL, '2026-06-03', 55.00, 55.00, 0.00, 'EFECTIVO', '21:48:35'),
(56, 4, NULL, '2026-06-08', 5166.00, 5500.00, 334.00, 'EFECTIVO', '21:48:35'),
(57, 1, NULL, '2026-06-09', 14249.22, 14249.22, 0.00, 'EFECTIVO', '21:48:35'),
(58, 1, NULL, '2026-06-11', 42.00, 42.00, 0.00, 'EFECTIVO', '21:48:35'),
(59, 5, NULL, '2026-06-14', 26.68, 26.68, 0.00, 'EFECTIVO', '21:48:35'),
(60, 5, NULL, '2026-06-14', 26.68, 100.00, 73.32, 'EFECTIVO', '21:48:35'),
(61, 5, NULL, '2026-06-14', 26.68, 26.68, 0.00, 'EFECTIVO', '21:48:35'),
(62, 5, NULL, '2026-06-14', 186.76, 186.76, 0.00, 'EFECTIVO', '21:48:35'),
(63, 5, NULL, '2026-06-14', 73.40, 200.00, 126.60, 'EFECTIVO', '21:48:35'),
(64, 1, NULL, '2026-06-14', 189.14, 189.14, 0.00, 'EFECTIVO', '21:48:35'),
(65, 1, NULL, '2026-06-15', 115.14, 200.00, 84.86, 'EFECTIVO', '21:48:35'),
(66, 1, NULL, '2026-06-23', 22.50, 22.50, 0.00, 'EFECTIVO', '21:48:35'),
(67, 1, NULL, '2026-06-23', 26.00, 26.00, 0.00, 'EFECTIVO', '21:48:35'),
(68, 1, NULL, '2026-06-23', 42.00, 50.00, 8.00, 'EFECTIVO', '21:48:35'),
(69, 1, NULL, '2026-06-23', 798.00, 798.00, 0.00, 'EFECTIVO', '21:48:35'),
(70, 1, NULL, '2026-06-23', 16.50, 16.50, 0.00, 'EFECTIVO', '21:48:35'),
(71, 1, NULL, '2026-06-23', 66.00, 66.00, 0.00, 'EFECTIVO', '21:48:35'),
(72, 1, NULL, '2026-06-23', 82.50, 100.00, 17.50, 'EFECTIVO', '21:48:35'),
(73, 1, 1, '2026-05-09', 150.00, 200.00, 50.00, 'EFECTIVO', '14:30:00'),
(74, 1, 8, '2026-07-04', 14.00, 20.00, 6.00, 'EFECTIVO', '21:27:16'),
(75, 1, 8, '2026-07-04', 209.00, 250.00, 41.00, 'EFECTIVO', '21:30:05'),
(76, 1, 7, '2026-07-05', 14569.50, 14569.50, 0.00, 'EFECTIVO', '12:40:56'),
(77, 1, 6, '2026-07-05', 93.14, 93.14, 0.00, 'EFECTIVO', '14:41:48'),
(78, 1, 6, '2026-07-05', 42.00, 42.00, 0.00, 'EFECTIVO', '14:42:04'),
(79, 1, 6, '2026-07-05', 260.00, 260.00, 0.00, 'EFECTIVO', '14:42:12'),
(80, 1, 6, '2026-07-07', 22.00, 300.00, 278.00, 'EFECTIVO', '18:57:11'),
(81, 1, 6, '2026-07-07', 16.50, 16.50, 0.00, 'EFECTIVO', '19:00:24'),
(82, 1, 6, '2026-07-07', 42.00, 42.00, 0.00, 'EFECTIVO', '19:00:50'),
(83, 1, 6, '2026-07-07', 84.24, 84.24, 0.00, 'EFECTIVO', '19:00:57'),
(84, 1, 6, '2026-07-07', 42.60, 42.60, 0.00, 'EFECTIVO', '19:01:02'),
(85, 1, 6, '2026-07-07', 55.00, 55.00, 0.00, 'EFECTIVO', '19:01:09'),
(86, 1, 6, '2026-07-07', 65.00, 65.00, 0.00, 'EFECTIVO', '19:01:15'),
(87, 1, 6, '2026-07-07', 113.56, 113.56, 0.00, 'EFECTIVO', '19:14:28'),
(88, 1, 6, '2026-07-07', 169.10, 200.00, 30.90, 'EFECTIVO', '19:52:34'),
(89, 1, 6, '2026-07-07', 22.00, 50.00, 28.00, 'EFECTIVO', '20:22:03'),
(90, 1, 6, '2026-07-13', 44.00, 44.00, 0.00, 'EFECTIVO', '21:03:04'),
(91, 1, 6, '2026-07-13', 404.06, 450.00, 45.94, 'EFECTIVO', '21:26:23');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas_descuentos_sobrecostes`
--

CREATE TABLE `ventas_descuentos_sobrecostes` (
  `id_ventas_descuentos_sobrecostes` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL COMMENT 'FK venta a la que pertenece el descuento o sobrecoste',
  `nombre` varchar(100) NOT NULL COMMENT 'Nombre del descuento o sobrecoste aplicado',
  `total` decimal(12,2) NOT NULL COMMENT 'Monto total del descuento (negativo) o sobrecoste (positivo)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Descuentos y sobrecostes aplicados a cada venta';

--
-- Volcado de datos para la tabla `ventas_descuentos_sobrecostes`
--

INSERT INTO `ventas_descuentos_sobrecostes` (`id_ventas_descuentos_sobrecostes`, `id_venta`, `nombre`, `total`) VALUES
(1, 12, 'Descuento Cliente Frecuente', -25.50),
(2, 11, 'Sobrecoste Flete', 15.00),
(3, 11, 'Nombre normal', 10.00),
(4, 16, 'Descuento Promoción', -10.00),
(5, 16, 'Sobrecoste Flete', 5.00),
(6, 17, 'daño en la camara', -3000.00),
(7, 17, 'envio', 300.00),
(8, 20, 'descuento por Ignauracion', -56.61),
(9, 20, 'oferta de mayo', -283.03),
(10, 21, 'lskcnlsd', -57.57),
(11, 22, 'chelas frias', -30.00),
(12, 26, 'año nuevo', -9.88),
(13, 27, 'stock insuficiente', -20.00),
(14, 28, 'lll', 30.00),
(15, 29, 'dia de Niño', -10.45),
(16, 30, 'caducado', -87.60),
(17, 30, 'envio', 300.00),
(18, 56, 'envio a mexico', 700.00),
(19, 63, 'daño de producto', -60.00),
(20, 73, 'Descuento empleado', -15.00),
(21, 91, 'frecura', 36.73);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `caja`
--
ALTER TABLE `caja`
  ADD PRIMARY KEY (`id_caja`),
  ADD KEY `fk_caja_sistema` (`id_sistema_pos`);

--
-- Indices de la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`id_categoria`),
  ADD KEY `idx_categorias_sistema` (`id_sistema_pos`);

--
-- Indices de la tabla `depositos_retiros_caja`
--
ALTER TABLE `depositos_retiros_caja`
  ADD PRIMARY KEY (`id_deposito_retiro`),
  ADD KEY `fk_depositos_caja` (`id_caja`);

--
-- Indices de la tabla `descuentos_sobrecostes`
--
ALTER TABLE `descuentos_sobrecostes`
  ADD PRIMARY KEY (`id_sobrecoste`),
  ADD KEY `idx_descuentos_sistema` (`id_sistema_pos`);

--
-- Indices de la tabla `descuentos_sobrecostes_manuales`
--
ALTER TABLE `descuentos_sobrecostes_manuales`
  ADD PRIMARY KEY (`id_descuento_manual`),
  ADD KEY `idx_desc_manuales_sistema` (`id_sistema_pos`);

--
-- Indices de la tabla `ingresos_productos_rapidos`
--
ALTER TABLE `ingresos_productos_rapidos`
  ADD PRIMARY KEY (`id_registro`),
  ADD KEY `fk_ipr_producto` (`id_producto`),
  ADD KEY `fk_ipr_sistema` (`id_sistema_pos`);

--
-- Indices de la tabla `licencias`
--
ALTER TABLE `licencias`
  ADD PRIMARY KEY (`id_licencia`);

--
-- Indices de la tabla `lotes`
--
ALTER TABLE `lotes`
  ADD PRIMARY KEY (`id_lote`),
  ADD KEY `idx_lotes_sistema` (`id_sistema_pos`);

--
-- Indices de la tabla `ofertas`
--
ALTER TABLE `ofertas`
  ADD PRIMARY KEY (`id_oferta`),
  ADD KEY `idx_ofertas_sistema` (`id_sistema_pos`);

--
-- Indices de la tabla `paquetes`
--
ALTER TABLE `paquetes`
  ADD PRIMARY KEY (`id_paquete`),
  ADD KEY `idx_paquetes_sistema` (`id_sistema_pos`);

--
-- Indices de la tabla `paquetes_productos`
--
ALTER TABLE `paquetes_productos`
  ADD PRIMARY KEY (`id_registro`),
  ADD KEY `fk_pp_paquete` (`id_paquete`),
  ADD KEY `fk_pp_producto` (`id_producto`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id_producto`),
  ADD UNIQUE KEY `uq_codigo_por_sistema` (`id_sistema_pos`,`codigo`),
  ADD KEY `fk_producto_descuento_manual` (`id_descuento_manual`),
  ADD KEY `idx_productos_sistema` (`id_sistema_pos`);

--
-- Indices de la tabla `productos_categorias`
--
ALTER TABLE `productos_categorias`
  ADD PRIMARY KEY (`id_registro`),
  ADD UNIQUE KEY `uq_producto_categoria` (`id_producto`,`id_categoria`),
  ADD KEY `fk_pc_categoria` (`id_categoria`);

--
-- Indices de la tabla `productos_descuentos_sobrecostes`
--
ALTER TABLE `productos_descuentos_sobrecostes`
  ADD PRIMARY KEY (`id_registro`),
  ADD UNIQUE KEY `uq_producto_sobrecoste` (`id_producto`,`id_sobrecoste`),
  ADD KEY `fk_pds_sobrecoste` (`id_sobrecoste`);

--
-- Indices de la tabla `productos_en_lote`
--
ALTER TABLE `productos_en_lote`
  ADD PRIMARY KEY (`id_registro`),
  ADD KEY `fk_pel_producto` (`id_producto`),
  ADD KEY `fk_pel_lote` (`id_lote`);

--
-- Indices de la tabla `productos_imagen`
--
ALTER TABLE `productos_imagen`
  ADD PRIMARY KEY (`id_producto`);

--
-- Indices de la tabla `productos_ofertas`
--
ALTER TABLE `productos_ofertas`
  ADD PRIMARY KEY (`id_registro`),
  ADD UNIQUE KEY `uq_producto_oferta` (`id_producto`,`id_oferta`),
  ADD KEY `fk_po_oferta` (`id_oferta`);

--
-- Indices de la tabla `productos_vendidos`
--
ALTER TABLE `productos_vendidos`
  ADD PRIMARY KEY (`id_registro`),
  ADD KEY `fk_pv_venta` (`id_venta`),
  ADD KEY `fk_pv_producto` (`id_producto`);

--
-- Indices de la tabla `sistemas_pos`
--
ALTER TABLE `sistemas_pos`
  ADD PRIMARY KEY (`id_sistema_pos`),
  ADD UNIQUE KEY `uq_sistema_correo` (`correo`),
  ADD KEY `fk_sistemas_licencia` (`id_licencia`);

--
-- Indices de la tabla `stock_productos`
--
ALTER TABLE `stock_productos`
  ADD PRIMARY KEY (`id_stock`),
  ADD UNIQUE KEY `uq_stock_producto` (`id_producto`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id_venta`),
  ADD KEY `idx_ventas_sistema` (`id_sistema_pos`),
  ADD KEY `fk_ventas_caja` (`caja_asignada`);

--
-- Indices de la tabla `ventas_descuentos_sobrecostes`
--
ALTER TABLE `ventas_descuentos_sobrecostes`
  ADD PRIMARY KEY (`id_ventas_descuentos_sobrecostes`),
  ADD KEY `fk_vds_venta` (`id_venta`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `caja`
--
ALTER TABLE `caja`
  MODIFY `id_caja` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `categorias`
--
ALTER TABLE `categorias`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT de la tabla `depositos_retiros_caja`
--
ALTER TABLE `depositos_retiros_caja`
  MODIFY `id_deposito_retiro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `descuentos_sobrecostes`
--
ALTER TABLE `descuentos_sobrecostes`
  MODIFY `id_sobrecoste` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT de la tabla `descuentos_sobrecostes_manuales`
--
ALTER TABLE `descuentos_sobrecostes_manuales`
  MODIFY `id_descuento_manual` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `ingresos_productos_rapidos`
--
ALTER TABLE `ingresos_productos_rapidos`
  MODIFY `id_registro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT de la tabla `licencias`
--
ALTER TABLE `licencias`
  MODIFY `id_licencia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `lotes`
--
ALTER TABLE `lotes`
  MODIFY `id_lote` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT de la tabla `ofertas`
--
ALTER TABLE `ofertas`
  MODIFY `id_oferta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `paquetes`
--
ALTER TABLE `paquetes`
  MODIFY `id_paquete` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `paquetes_productos`
--
ALTER TABLE `paquetes_productos`
  MODIFY `id_registro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id_producto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT de la tabla `productos_categorias`
--
ALTER TABLE `productos_categorias`
  MODIFY `id_registro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT de la tabla `productos_descuentos_sobrecostes`
--
ALTER TABLE `productos_descuentos_sobrecostes`
  MODIFY `id_registro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT de la tabla `productos_en_lote`
--
ALTER TABLE `productos_en_lote`
  MODIFY `id_registro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT de la tabla `productos_ofertas`
--
ALTER TABLE `productos_ofertas`
  MODIFY `id_registro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `productos_vendidos`
--
ALTER TABLE `productos_vendidos`
  MODIFY `id_registro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=139;

--
-- AUTO_INCREMENT de la tabla `sistemas_pos`
--
ALTER TABLE `sistemas_pos`
  MODIFY `id_sistema_pos` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `stock_productos`
--
ALTER TABLE `stock_productos`
  MODIFY `id_stock` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id_venta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=92;

--
-- AUTO_INCREMENT de la tabla `ventas_descuentos_sobrecostes`
--
ALTER TABLE `ventas_descuentos_sobrecostes`
  MODIFY `id_ventas_descuentos_sobrecostes` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `caja`
--
ALTER TABLE `caja`
  ADD CONSTRAINT `fk_caja_sistema` FOREIGN KEY (`id_sistema_pos`) REFERENCES `sistemas_pos` (`id_sistema_pos`) ON DELETE CASCADE;

--
-- Filtros para la tabla `categorias`
--
ALTER TABLE `categorias`
  ADD CONSTRAINT `fk_categorias_sistema` FOREIGN KEY (`id_sistema_pos`) REFERENCES `sistemas_pos` (`id_sistema_pos`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `depositos_retiros_caja`
--
ALTER TABLE `depositos_retiros_caja`
  ADD CONSTRAINT `fk_depositos_caja` FOREIGN KEY (`id_caja`) REFERENCES `caja` (`id_caja`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `descuentos_sobrecostes`
--
ALTER TABLE `descuentos_sobrecostes`
  ADD CONSTRAINT `fk_descuentos_sistema` FOREIGN KEY (`id_sistema_pos`) REFERENCES `sistemas_pos` (`id_sistema_pos`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `descuentos_sobrecostes_manuales`
--
ALTER TABLE `descuentos_sobrecostes_manuales`
  ADD CONSTRAINT `fk_desc_manuales_sistema` FOREIGN KEY (`id_sistema_pos`) REFERENCES `sistemas_pos` (`id_sistema_pos`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `ingresos_productos_rapidos`
--
ALTER TABLE `ingresos_productos_rapidos`
  ADD CONSTRAINT `fk_ipr_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ipr_sistema` FOREIGN KEY (`id_sistema_pos`) REFERENCES `sistemas_pos` (`id_sistema_pos`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `lotes`
--
ALTER TABLE `lotes`
  ADD CONSTRAINT `fk_lotes_sistema` FOREIGN KEY (`id_sistema_pos`) REFERENCES `sistemas_pos` (`id_sistema_pos`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `ofertas`
--
ALTER TABLE `ofertas`
  ADD CONSTRAINT `fk_ofertas_sistema` FOREIGN KEY (`id_sistema_pos`) REFERENCES `sistemas_pos` (`id_sistema_pos`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `paquetes`
--
ALTER TABLE `paquetes`
  ADD CONSTRAINT `fk_paquetes_sistema` FOREIGN KEY (`id_sistema_pos`) REFERENCES `sistemas_pos` (`id_sistema_pos`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `paquetes_productos`
--
ALTER TABLE `paquetes_productos`
  ADD CONSTRAINT `fk_pp_paquete` FOREIGN KEY (`id_paquete`) REFERENCES `paquetes` (`id_paquete`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pp_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_producto_descuento_manual` FOREIGN KEY (`id_descuento_manual`) REFERENCES `descuentos_sobrecostes_manuales` (`id_descuento_manual`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_productos_sistema` FOREIGN KEY (`id_sistema_pos`) REFERENCES `sistemas_pos` (`id_sistema_pos`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `productos_categorias`
--
ALTER TABLE `productos_categorias`
  ADD CONSTRAINT `fk_pc_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pc_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `productos_descuentos_sobrecostes`
--
ALTER TABLE `productos_descuentos_sobrecostes`
  ADD CONSTRAINT `fk_pds_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pds_sobrecoste` FOREIGN KEY (`id_sobrecoste`) REFERENCES `descuentos_sobrecostes` (`id_sobrecoste`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `productos_en_lote`
--
ALTER TABLE `productos_en_lote`
  ADD CONSTRAINT `fk_pel_lote` FOREIGN KEY (`id_lote`) REFERENCES `lotes` (`id_lote`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pel_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `productos_imagen`
--
ALTER TABLE `productos_imagen`
  ADD CONSTRAINT `fk_pi_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`);

--
-- Filtros para la tabla `productos_ofertas`
--
ALTER TABLE `productos_ofertas`
  ADD CONSTRAINT `fk_po_oferta` FOREIGN KEY (`id_oferta`) REFERENCES `ofertas` (`id_oferta`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_po_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `productos_vendidos`
--
ALTER TABLE `productos_vendidos`
  ADD CONSTRAINT `fk_pv_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pv_venta` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `sistemas_pos`
--
ALTER TABLE `sistemas_pos`
  ADD CONSTRAINT `fk_sistemas_licencia` FOREIGN KEY (`id_licencia`) REFERENCES `licencias` (`id_licencia`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `stock_productos`
--
ALTER TABLE `stock_productos`
  ADD CONSTRAINT `fk_stock_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD CONSTRAINT `fk_ventas_caja` FOREIGN KEY (`caja_asignada`) REFERENCES `caja` (`id_caja`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ventas_sistema` FOREIGN KEY (`id_sistema_pos`) REFERENCES `sistemas_pos` (`id_sistema_pos`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `ventas_descuentos_sobrecostes`
--
ALTER TABLE `ventas_descuentos_sobrecostes`
  ADD CONSTRAINT `fk_vds_venta` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
