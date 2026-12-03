--
-- Base de datos: `piso de estudiantes`
--
--
-- Estructura de tabla para la tabla `reparto`
--

CREATE TABLE `reparto` (
  `Fecha` date NOT NULL,
  `IdUsuario` tinyint(2) UNSIGNED NOT NULL,
  `IdTarea` tinyint(2) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Estructura de tabla para la tabla `tareas`
--

CREATE TABLE `tareas` (
  `IdTarea` tinyint(2) UNSIGNED NOT NULL,
  `Tarea` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tareas`
--

INSERT INTO `tareas` (`IdTarea`, `Tarea`) VALUES
(4, 'Aspirar el salón'),
(5, 'Barrer y fregar el suelo'),
(2, 'Limpiar el baño'),
(3, 'Limpiar la nevera'),
(1, 'Sacar la basura');

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `IdUsuario` tinyint(2) UNSIGNED NOT NULL,
  `Nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`IdUsuario`, `Nombre`) VALUES
(1, 'Alberto'),
(3, 'Alex'),
(4, 'Iván'),
(5, 'Luis'),
(2, 'Vicente');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `reparto`
--
ALTER TABLE `reparto`
  ADD PRIMARY KEY (`Fecha`,`IdUsuario`),
  ADD UNIQUE KEY `uk_Reparto` (`Fecha`,`IdTarea`),
  ADD KEY `fk_IdUsuario` (`IdUsuario`),
  ADD KEY `fk_IdTarea` (`IdTarea`);

--
-- Indices de la tabla `tareas`
--
ALTER TABLE `tareas`
  ADD PRIMARY KEY (`IdTarea`),
  ADD UNIQUE KEY `uk_Tarea` (`Tarea`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`IdUsuario`),
  ADD UNIQUE KEY `uk_Nombre` (`Nombre`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `reparto`
--
ALTER TABLE `reparto`
  ADD CONSTRAINT `fk_IdTarea` FOREIGN KEY (`IdTarea`) REFERENCES `tareas` (`IdTarea`),
  ADD CONSTRAINT `fk_IdUsuario` FOREIGN KEY (`IdUsuario`) REFERENCES `usuarios` (`IdUsuario`);
COMMIT;