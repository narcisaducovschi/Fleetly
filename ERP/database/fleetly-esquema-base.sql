-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost
-- Tiempo de generación: 03-12-2026 a las 23:10:13
-- Versión del servidor: 10.4.28-MariaDB
-- Versión de PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `tfg`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresas`
--

CREATE TABLE `empresas` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `identificador_fiscal` varchar(50) DEFAULT NULL,
  `email_facturacion` varchar(255) DEFAULT NULL,
  `direccion_facturacion` text DEFAULT NULL,
  `pais` char(2) DEFAULT NULL,
  `estado` enum('activa','suspendida','baja') NOT NULL DEFAULT 'activa',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `fichajes`
--

CREATE TABLE `fichajes` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `hora_entrada` datetime NOT NULL,
  `hora_salida` datetime DEFAULT NULL,
  `empresa_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `incidencia`
--

CREATE TABLE `incidencia` (
  `id` int(11) NOT NULL,
  `reporte_diario_id` int(11) NOT NULL,
  `tipo` varchar(255) NOT NULL,
  `descripcion` longtext NOT NULL,
  `foto_url` varchar(255) DEFAULT NULL,
  `estado` varchar(255) NOT NULL DEFAULT 'pendiente',
  `hora` datetime NOT NULL DEFAULT current_timestamp(),
  `empresa_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mantenimiento`
--

CREATE TABLE `mantenimiento` (
  `id` int(11) NOT NULL,
  `vehiculo_id` int(11) NOT NULL,
  `tipo` varchar(255) NOT NULL,
  `fecha_programada` date DEFAULT NULL,
  `estado` varchar(255) NOT NULL,
  `km` int(11) DEFAULT NULL,
  `coste` decimal(10,2) DEFAULT NULL,
  `empresa_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pagos`
--

CREATE TABLE `pagos` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `suscripcion_id` int(11) NOT NULL,
  `importe` decimal(10,2) NOT NULL,
  `moneda` char(3) NOT NULL DEFAULT 'EUR',
  `estado` enum('pendiente','pagado','fallido','reembolsado') NOT NULL DEFAULT 'pendiente',
  `periodo_inicio` datetime NOT NULL,
  `periodo_fin` datetime NOT NULL,
  `pagado_at` datetime DEFAULT NULL,
  `proveedor` varchar(50) DEFAULT NULL,
  `referencia_externa` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `planes`
--

CREATE TABLE `planes` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `precio_mensual` decimal(10,2) NOT NULL,
  `moneda` char(3) NOT NULL DEFAULT 'EUR',
  `max_usuarios` int(11) DEFAULT NULL,
  `max_vehiculos` int(11) DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reporte_diario`
--

CREATE TABLE `reporte_diario` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `vehiculo_id` int(11) NOT NULL,
  `fecha` date NOT NULL,
  `km_inicio` int(11) NOT NULL,
  `km_fin` int(11) DEFAULT NULL,
  `observaciones` longtext DEFAULT NULL,
  `empresa_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `repostaje`
--

CREATE TABLE `repostaje` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `vehiculo_id` int(11) NOT NULL,
  `litros` decimal(10,2) NOT NULL,
  `importe` decimal(10,2) NOT NULL,
  `km_actuales` int(11) NOT NULL,
  `fecha` datetime NOT NULL,
  `empresa_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rutas`
--

CREATE TABLE `rutas` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `fecha_planificada` date NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `estado` enum('planificada','en_curso','completada','cancelada') NOT NULL DEFAULT 'planificada',
  `geometria` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`geometria`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ruta_paradas`
--

CREATE TABLE `ruta_paradas` (
  `id` int(11) NOT NULL,
  `ruta_id` int(11) NOT NULL,
  `orden` int(10) UNSIGNED NOT NULL,
  `direccion` varchar(255) NOT NULL,
  `latitud` decimal(9,6) NOT NULL,
  `longitud` decimal(10,6) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `suscripciones`
--

CREATE TABLE `suscripciones` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `plan_id` int(11) NOT NULL,
  `estado` enum('pendiente','prueba','activa','impagada','cancelada','finalizada') NOT NULL DEFAULT 'pendiente',
  `precio_mensual` decimal(10,2) NOT NULL,
  `moneda` char(3) NOT NULL DEFAULT 'EUR',
  `periodo_inicio` datetime DEFAULT NULL,
  `periodo_fin` datetime DEFAULT NULL,
  `prueba_fin` datetime DEFAULT NULL,
  `cancelar_al_final` tinyint(1) NOT NULL DEFAULT 0,
  `cancelada_at` datetime DEFAULT NULL,
  `proveedor` varchar(50) DEFAULT NULL,
  `referencia_externa` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ubicaciones_repartidores`
--

CREATE TABLE `ubicaciones_repartidores` (
  `empresa_id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `latitud` decimal(9,6) NOT NULL,
  `longitud` decimal(10,6) NOT NULL,
  `registrada_en` datetime(3) NOT NULL COMMENT 'Fecha y hora GPS en UTC'
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` varchar(50) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `empresa_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculos`
--

CREATE TABLE `vehiculos` (
  `id` int(11) NOT NULL,
  `matricula` varchar(255) NOT NULL,
  `modelo` varchar(255) NOT NULL,
  `estado` varchar(255) NOT NULL,
  `km` int(11) NOT NULL,
  `plaza` varchar(3) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `ruta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`ruta`)),
  `empresa_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `empresas`
--
ALTER TABLE `empresas`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `fichajes`
--
ALTER TABLE `fichajes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_fichajes_empresa_id` (`empresa_id`,`id`),
  ADD KEY `idx_fichajes_usuario` (`usuario_id`),
  ADD KEY `fk_fichajes_usuario_empresa` (`empresa_id`,`usuario_id`);

--
-- Indices de la tabla `incidencia`
--
ALTER TABLE `incidencia`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_incidencia_empresa_id` (`empresa_id`,`id`),
  ADD KEY `idx_incidencia_reporte` (`reporte_diario_id`),
  ADD KEY `fk_incidencia_reporte_empresa` (`empresa_id`,`reporte_diario_id`);

--
-- Indices de la tabla `mantenimiento`
--
ALTER TABLE `mantenimiento`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_mantenimiento_empresa_id` (`empresa_id`,`id`),
  ADD KEY `idx_mantenimiento_vehiculo` (`vehiculo_id`),
  ADD KEY `fk_mantenimiento_vehiculo_empresa` (`empresa_id`,`vehiculo_id`);

--
-- Indices de la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_pago_externo` (`proveedor`,`referencia_externa`),
  ADD KEY `idx_pago_empresa_estado` (`empresa_id`,`estado`),
  ADD KEY `fk_pago_suscripcion` (`empresa_id`,`suscripcion_id`);

--
-- Indices de la tabla `planes`
--
ALTER TABLE `planes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `reporte_diario`
--
ALTER TABLE `reporte_diario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_reporte_usuario_fecha` (`usuario_id`,`fecha`),
  ADD UNIQUE KEY `uq_reporte_diario_empresa_id` (`empresa_id`,`id`),
  ADD KEY `idx_reporte_vehiculo` (`vehiculo_id`),
  ADD KEY `fk_reporte_diario_usuario_empresa` (`empresa_id`,`usuario_id`),
  ADD KEY `fk_reporte_diario_vehiculo_empresa` (`empresa_id`,`vehiculo_id`);

--
-- Indices de la tabla `repostaje`
--
ALTER TABLE `repostaje`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_repostaje_empresa_id` (`empresa_id`,`id`),
  ADD KEY `idx_repostaje_usuario` (`usuario_id`),
  ADD KEY `idx_repostaje_vehiculo` (`vehiculo_id`),
  ADD KEY `fk_repostaje_usuario_empresa` (`empresa_id`,`usuario_id`),
  ADD KEY `fk_repostaje_vehiculo_empresa` (`empresa_id`,`vehiculo_id`);

--
-- Indices de la tabla `rutas`
--
ALTER TABLE `rutas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_rutas_repartidor_fecha` (`empresa_id`,`usuario_id`,`fecha_planificada`);

--
-- Indices de la tabla `ruta_paradas`
--
ALTER TABLE `ruta_paradas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ruta_paradas_orden` (`ruta_id`,`orden`);

--
-- Indices de la tabla `suscripciones`
--
ALTER TABLE `suscripciones`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_suscripcion_empresa` (`empresa_id`),
  ADD UNIQUE KEY `uq_suscripcion_empresa_id` (`empresa_id`,`id`),
  ADD UNIQUE KEY `uq_suscripcion_externa` (`proveedor`,`referencia_externa`),
  ADD KEY `fk_suscripcion_plan` (`plan_id`);

--
-- Indices de la tabla `ubicaciones_repartidores`
--
ALTER TABLE `ubicaciones_repartidores`
  ADD PRIMARY KEY (`empresa_id`,`usuario_id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_usuarios_email` (`email`),
  ADD UNIQUE KEY `uq_usuarios_empresa_id` (`empresa_id`,`id`);

--
-- Indices de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_vehiculos_empresa_id` (`empresa_id`,`id`),
  ADD UNIQUE KEY `uq_vehiculos_empresa_matricula` (`empresa_id`,`matricula`),
  ADD UNIQUE KEY `uq_vehiculos_usuario` (`usuario_id`),
  ADD KEY `fk_vehiculos_usuario_empresa` (`empresa_id`,`usuario_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `empresas`
--
ALTER TABLE `empresas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `fichajes`
--
ALTER TABLE `fichajes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `incidencia`
--
ALTER TABLE `incidencia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `mantenimiento`
--
ALTER TABLE `mantenimiento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pagos`
--
ALTER TABLE `pagos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `planes`
--
ALTER TABLE `planes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reporte_diario`
--
ALTER TABLE `reporte_diario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `repostaje`
--
ALTER TABLE `repostaje`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `rutas`
--
ALTER TABLE `rutas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `ruta_paradas`
--
ALTER TABLE `ruta_paradas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `suscripciones`
--
ALTER TABLE `suscripciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `fichajes`
--
ALTER TABLE `fichajes`
  ADD CONSTRAINT `fk_fichajes_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`),
  ADD CONSTRAINT `fk_fichajes_usuario_empresa` FOREIGN KEY (`empresa_id`,`usuario_id`) REFERENCES `usuarios` (`empresa_id`, `id`);

--
-- Filtros para la tabla `incidencia`
--
ALTER TABLE `incidencia`
  ADD CONSTRAINT `fk_incidencia_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`),
  ADD CONSTRAINT `fk_incidencia_reporte_empresa` FOREIGN KEY (`empresa_id`,`reporte_diario_id`) REFERENCES `reporte_diario` (`empresa_id`, `id`);

--
-- Filtros para la tabla `mantenimiento`
--
ALTER TABLE `mantenimiento`
  ADD CONSTRAINT `fk_mantenimiento_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`),
  ADD CONSTRAINT `fk_mantenimiento_vehiculo_empresa` FOREIGN KEY (`empresa_id`,`vehiculo_id`) REFERENCES `vehiculos` (`empresa_id`, `id`);

--
-- Filtros para la tabla `pagos`
--
ALTER TABLE `pagos`
  ADD CONSTRAINT `fk_pago_suscripcion` FOREIGN KEY (`empresa_id`,`suscripcion_id`) REFERENCES `suscripciones` (`empresa_id`, `id`);

--
-- Filtros para la tabla `reporte_diario`
--
ALTER TABLE `reporte_diario`
  ADD CONSTRAINT `fk_reporte_diario_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`),
  ADD CONSTRAINT `fk_reporte_diario_usuario_empresa` FOREIGN KEY (`empresa_id`,`usuario_id`) REFERENCES `usuarios` (`empresa_id`, `id`),
  ADD CONSTRAINT `fk_reporte_diario_vehiculo_empresa` FOREIGN KEY (`empresa_id`,`vehiculo_id`) REFERENCES `vehiculos` (`empresa_id`, `id`);

--
-- Filtros para la tabla `repostaje`
--
ALTER TABLE `repostaje`
  ADD CONSTRAINT `fk_repostaje_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`),
  ADD CONSTRAINT `fk_repostaje_usuario_empresa` FOREIGN KEY (`empresa_id`,`usuario_id`) REFERENCES `usuarios` (`empresa_id`, `id`),
  ADD CONSTRAINT `fk_repostaje_vehiculo_empresa` FOREIGN KEY (`empresa_id`,`vehiculo_id`) REFERENCES `vehiculos` (`empresa_id`, `id`);

--
-- Filtros para la tabla `rutas`
--
ALTER TABLE `rutas`
  ADD CONSTRAINT `fk_rutas_usuario_empresa` FOREIGN KEY (`empresa_id`,`usuario_id`) REFERENCES `usuarios` (`empresa_id`, `id`);

--
-- Filtros para la tabla `ruta_paradas`
--
ALTER TABLE `ruta_paradas`
  ADD CONSTRAINT `fk_ruta_paradas_ruta` FOREIGN KEY (`ruta_id`) REFERENCES `rutas` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `suscripciones`
--
ALTER TABLE `suscripciones`
  ADD CONSTRAINT `fk_suscripcion_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`),
  ADD CONSTRAINT `fk_suscripcion_plan` FOREIGN KEY (`plan_id`) REFERENCES `planes` (`id`);

--
-- Filtros para la tabla `ubicaciones_repartidores`
--
ALTER TABLE `ubicaciones_repartidores`
  ADD CONSTRAINT `fk_ubicaciones_usuario_empresa` FOREIGN KEY (`empresa_id`,`usuario_id`) REFERENCES `usuarios` (`empresa_id`, `id`);

--
-- Filtros para la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD CONSTRAINT `fk_usuarios_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`);

--
-- Filtros para la tabla `vehiculos`
--
ALTER TABLE `vehiculos`
  ADD CONSTRAINT `fk_vehiculos_empresa` FOREIGN KEY (`empresa_id`) REFERENCES `empresas` (`id`),
  ADD CONSTRAINT `fk_vehiculos_usuario_empresa` FOREIGN KEY (`empresa_id`,`usuario_id`) REFERENCES `usuarios` (`empresa_id`, `id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
