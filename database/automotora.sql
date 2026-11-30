-- AUTOMOTORA 2.0 | Entrega académica | 24/11/2026
-- Ejecutar UNA VEZ en una instancia de laboratorio con base automotora vacía.
-- No ejecutar sobre la base existente: los INSERT repetirían claves.
-- Requiere cuenta administrativa para DCL. Cambiar contraseñas de ejemplo antes de ejecutar.
-- Se preservan datos y definiciones exportados. Orden de creación por dependencia.
CREATE DATABASE IF NOT EXISTS automotora CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE automotora;
SET NAMES utf8mb4;
SET @old_tz = @@session.time_zone;
SET time_zone = '+00:00';
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `tipo_usuario` enum('administrador','comprador') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_usuarios_usuario` (`usuario`),
  CONSTRAINT `chk_usuarios_usuario` CHECK (trim(`usuario`) <> ''),
  CONSTRAINT `chk_usuarios_nombre` CHECK (trim(`nombre`) <> ''),
  CONSTRAINT `chk_usuarios_apellido` CHECK (trim(`apellido`) <> ''),
  CONSTRAINT `chk_usuarios_password` CHECK (trim(`password`) <> '')
) ENGINE=InnoDB AUTO_INCREMENT=131 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla automotora.usuarios: ~130 rows (aproximadamente)
INSERT INTO `usuarios` (`id`, `usuario`, `password`, `nombre`, `apellido`, `tipo_usuario`) VALUES
	(1, 'admin01', '$2y$12$uOM6vnN9Xrcpt8JIO95sqOAk7Pm4dTJgqfCGlR6jXeqD7fnye5BNa', 'Alma', 'Rivas', 'administrador'),
	(2, 'admin02', '$2y$12$xv0ttuCwt.qiBQqG1Ud6ieWF6QQ3xCwiWnb69AlqByCf7YFBInxIm', 'Bruno', 'Lagos', 'administrador'),
	(3, 'admin03', '$2y$12$v7B1mdX1fjTgHnYfx32eneFN2ly.hG.6GITn6Fmtw7HDzJdeTAPYy', 'Clara', 'Nadal', 'administrador'),
	(4, 'admin04', '$2y$12$.TGjt9FeQm72UNi34oJIOejFYHPftbsL0F2SwxZxT3jx8hesLfJrG', 'Dario', 'Mora', 'administrador'),
	(5, 'admin05', '$2y$12$l7sd2lg7JMlBJiNR2hSKHe1rPlksPfpoO8vMcq8H4Hu4K8z.SktGy', 'Elena', 'Vidal', 'administrador'),
	(6, 'admin06', '$2y$12$QnLLCjDabiTB3Zra4wWyTOJ.T22BnkVa/pd.BamY83iHZxrahdbLm', 'Fabian', 'Soler', 'administrador'),
	(7, 'admin07', '$2y$12$IDR5ltIAhvFexFJtfEWyaO8WomW.fBRqx0Asu0GCkvlm6Utx02FRC', 'Greta', 'Acosta', 'administrador'),
	(8, 'admin08', '$2y$12$6V35QzKQNQjVeUHszR3KR.LkGs53yrjOOabFSxZdno0tr1kED43DS', 'Hugo', 'Paz', 'administrador'),
	(9, 'admin09', '$2y$12$un/MAtzBHuyWZh3appVVCupEh95v10Yn5tPSISS1vPFdxYOzPPN6K', 'Ines', 'Costa', 'administrador'),
	(10, 'admin10', '$2y$12$o6RgA0F/WOkSVMVlQAGDHOzz2.ZvA8.BhKW0MEo.8tAu821H.0CD.', 'Joaquin', 'Rey', 'administrador'),
	(11, 'comprador01', '$2y$12$TdidcCnffgh5p.tNxvEvnOScrzYkAKEkMqPMITdGRkjVoqQB2x4DC', 'Kiara', 'Vega', 'comprador'),
	(12, 'comprador02', '$2y$12$NYVhQIP6QvFTYTWYIO2Ro.tPm/pMHsKYyTTz5hbm9plBJXEZuWzEK', 'Lautaro', 'Gil', 'comprador'),
	(13, 'comprador03', '$2y$12$y6T9EW0Ap9dX8clSgg3sGeMYM/CDKeo5GHopgPIyM7vg9uRhmZGsO', 'Mara', 'Cano', 'comprador'),
	(14, 'comprador04', '$2y$12$MJdnUNfYn4UQ.lOUIw6eDOb6FE84I/5ktfGakIsH0Ztecn97pItVC', 'Nereo', 'Luna', 'comprador'),
	(15, 'comprador05', '$2y$12$Sz8zfZ.zag/pXlvHtqlSRu1X5Bn2mkB65tRPnVBXEXNI/AfMSGYaG', 'Olivia', 'Rios', 'comprador'),
	(16, 'comprador06', '$2y$12$B7Awo.Uvtcyol4xxBPyhGu3lTJN6.g3ZM9zzGa5ucB2u7iTN88ClK', 'Pablo', 'Farias', 'comprador'),
	(17, 'comprador07', '$2y$12$8otVW/9vhVn/KdVRMmf92eaNPdBNuW7qjeSR20IUhbVL1QduMiIjC', 'Rocio', 'Pardo', 'comprador'),
	(18, 'comprador08', '$2y$12$Y8Stdk1CplwU3KXu79DYiOuos26.8ifIzyuAiVP2q5cMXwR45kuk.', 'Simon', 'Vera', 'comprador'),
	(19, 'comprador09', '$2y$12$QdpW7e29Heo23Jy97y84N.0ZshSF/kdvAu1aCEG5f1qke8yOiBiF2', 'Tania', 'Sosa', 'comprador'),
	(20, 'comprador10', '$2y$12$Kji1OMcydNK4IGKdpb14vOC5N1EJXSobQryNvGI1rI54tZgnZFL/O', 'Ulises', 'Neri', 'comprador'),
	(21, 'comprador11', '$2y$12$KIbxpklpMUi9k.TfrBtOVODsysVkMrLpohXCuy6U/33X/XE7/FZdq', 'Valentina', 'Pereira', 'comprador'),
	(22, 'comprador12', '$2y$12$nl3zu7FlpJqb.ojuTC7dYO1zdPcqSfPucG21BbtKK2/szdAcsND4C', 'Mateo', 'Fernandez', 'comprador'),
	(23, 'comprador13', '$2y$12$lhXIScAyhvOrDTlWhOiLYO6s8vNdV0htfBAxffjlcOcCqQYznENDC', 'Camila', 'Rodriguez', 'comprador'),
	(24, 'comprador14', '$2y$12$8xg4kQ/LuKTmrg7UoATf7.G8Pfj4mVJhs01vv7eGtBfpsI6Mpbj4y', 'Thiago', 'Silva', 'comprador'),
	(25, 'comprador15', '$2y$12$QeP6F192Lurz44WYoUbOMuu.2MPDf/Ov2EZBNSvl8uY76GqndAljK', 'Florencia', 'Martinez', 'comprador'),
	(26, 'comprador16', '$2y$12$UuDy5kk1ivyJoo/sF8b/sOfK0lgYptxWGFpcAPLkPk9SGQ9VmeglG', 'Agustin', 'Suarez', 'comprador'),
	(27, 'comprador17', '$2y$12$fpiDvKPSN/z.cJPpJ/Yzeed4D955aw5WAsRtvZhyQL9m4mQlBU7/W', 'Julieta', 'Gonzalez', 'comprador'),
	(28, 'comprador18', '$2y$12$MYI6LxZtSAz3ZuD6s0SMFOp2yDNPQBST4c7B3FuEVOGCh74OYsmc6', 'Santiago', 'Torres', 'comprador'),
	(29, 'comprador19', '$2y$12$OErWmsA6ahq6Kni3X7VnDO51RipsBdg6rSjyFYgnY.M8YX2QrabAe', 'Emilia', 'Castro', 'comprador'),
	(30, 'comprador20', '$2y$12$2.qf21h6Si6SYvAAO3Q/ouasnJRtcJjaU2r4NPqAvtuHJQj74zjh2', 'Benjamin', 'Lopez', 'comprador'),
	(31, 'comprador_demo_001', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Martín', 'Pereira', 'comprador'),
	(32, 'comprador_demo_002', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Lucía', 'Pereira', 'comprador'),
	(33, 'comprador_demo_003', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Bruno', 'Pereira', 'comprador'),
	(34, 'comprador_demo_004', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Sofía', 'Pereira', 'comprador'),
	(35, 'comprador_demo_005', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Mateo', 'Pereira', 'comprador'),
	(36, 'comprador_demo_006', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Valentina', 'Pereira', 'comprador'),
	(37, 'comprador_demo_007', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Joaquín', 'Pereira', 'comprador'),
	(38, 'comprador_demo_008', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Camila', 'Pereira', 'comprador'),
	(39, 'comprador_demo_009', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Diego', 'Pereira', 'comprador'),
	(40, 'comprador_demo_010', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Agustina', 'Pereira', 'comprador'),
	(41, 'comprador_demo_011', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Martín', 'Rodríguez', 'comprador'),
	(42, 'comprador_demo_012', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Lucía', 'Rodríguez', 'comprador'),
	(43, 'comprador_demo_013', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Bruno', 'Rodríguez', 'comprador'),
	(44, 'comprador_demo_014', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Sofía', 'Rodríguez', 'comprador'),
	(45, 'comprador_demo_015', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Mateo', 'Rodríguez', 'comprador'),
	(46, 'comprador_demo_016', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Valentina', 'Rodríguez', 'comprador'),
	(47, 'comprador_demo_017', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Joaquín', 'Rodríguez', 'comprador'),
	(48, 'comprador_demo_018', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Camila', 'Rodríguez', 'comprador'),
	(49, 'comprador_demo_019', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Diego', 'Rodríguez', 'comprador'),
	(50, 'comprador_demo_020', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Agustina', 'Rodríguez', 'comprador'),
	(51, 'comprador_demo_021', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Martín', 'Silva', 'comprador'),
	(52, 'comprador_demo_022', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Lucía', 'Silva', 'comprador'),
	(53, 'comprador_demo_023', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Bruno', 'Silva', 'comprador'),
	(54, 'comprador_demo_024', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Sofía', 'Silva', 'comprador'),
	(55, 'comprador_demo_025', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Mateo', 'Silva', 'comprador'),
	(56, 'comprador_demo_026', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Valentina', 'Silva', 'comprador'),
	(57, 'comprador_demo_027', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Joaquín', 'Silva', 'comprador'),
	(58, 'comprador_demo_028', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Camila', 'Silva', 'comprador'),
	(59, 'comprador_demo_029', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Diego', 'Silva', 'comprador'),
	(60, 'comprador_demo_030', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Agustina', 'Silva', 'comprador'),
	(61, 'comprador_demo_031', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Martín', 'Fernández', 'comprador'),
	(62, 'comprador_demo_032', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Lucía', 'Fernández', 'comprador'),
	(63, 'comprador_demo_033', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Bruno', 'Fernández', 'comprador'),
	(64, 'comprador_demo_034', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Sofía', 'Fernández', 'comprador'),
	(65, 'comprador_demo_035', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Mateo', 'Fernández', 'comprador'),
	(66, 'comprador_demo_036', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Valentina', 'Fernández', 'comprador'),
	(67, 'comprador_demo_037', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Joaquín', 'Fernández', 'comprador'),
	(68, 'comprador_demo_038', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Camila', 'Fernández', 'comprador'),
	(69, 'comprador_demo_039', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Diego', 'Fernández', 'comprador'),
	(70, 'comprador_demo_040', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Agustina', 'Fernández', 'comprador'),
	(71, 'comprador_demo_041', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Martín', 'González', 'comprador'),
	(72, 'comprador_demo_042', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Lucía', 'González', 'comprador'),
	(73, 'comprador_demo_043', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Bruno', 'González', 'comprador'),
	(74, 'comprador_demo_044', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Sofía', 'González', 'comprador'),
	(75, 'comprador_demo_045', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Mateo', 'González', 'comprador'),
	(76, 'comprador_demo_046', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Valentina', 'González', 'comprador'),
	(77, 'comprador_demo_047', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Joaquín', 'González', 'comprador'),
	(78, 'comprador_demo_048', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Camila', 'González', 'comprador'),
	(79, 'comprador_demo_049', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Diego', 'González', 'comprador'),
	(80, 'comprador_demo_050', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Agustina', 'González', 'comprador'),
	(81, 'comprador_demo_051', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Martín', 'Martínez', 'comprador'),
	(82, 'comprador_demo_052', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Lucía', 'Martínez', 'comprador'),
	(83, 'comprador_demo_053', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Bruno', 'Martínez', 'comprador'),
	(84, 'comprador_demo_054', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Sofía', 'Martínez', 'comprador'),
	(85, 'comprador_demo_055', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Mateo', 'Martínez', 'comprador'),
	(86, 'comprador_demo_056', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Valentina', 'Martínez', 'comprador'),
	(87, 'comprador_demo_057', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Joaquín', 'Martínez', 'comprador'),
	(88, 'comprador_demo_058', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Camila', 'Martínez', 'comprador'),
	(89, 'comprador_demo_059', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Diego', 'Martínez', 'comprador'),
	(90, 'comprador_demo_060', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Agustina', 'Martínez', 'comprador'),
	(91, 'comprador_demo_061', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Martín', 'Sosa', 'comprador'),
	(92, 'comprador_demo_062', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Lucía', 'Sosa', 'comprador'),
	(93, 'comprador_demo_063', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Bruno', 'Sosa', 'comprador'),
	(94, 'comprador_demo_064', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Sofía', 'Sosa', 'comprador'),
	(95, 'comprador_demo_065', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Mateo', 'Sosa', 'comprador'),
	(96, 'comprador_demo_066', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Valentina', 'Sosa', 'comprador'),
	(97, 'comprador_demo_067', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Joaquín', 'Sosa', 'comprador'),
	(98, 'comprador_demo_068', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Camila', 'Sosa', 'comprador'),
	(99, 'comprador_demo_069', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Diego', 'Sosa', 'comprador'),
	(100, 'comprador_demo_070', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Agustina', 'Sosa', 'comprador'),
	(101, 'comprador_demo_071', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Martín', 'Acosta', 'comprador'),
	(102, 'comprador_demo_072', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Lucía', 'Acosta', 'comprador'),
	(103, 'comprador_demo_073', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Bruno', 'Acosta', 'comprador'),
	(104, 'comprador_demo_074', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Sofía', 'Acosta', 'comprador'),
	(105, 'comprador_demo_075', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Mateo', 'Acosta', 'comprador'),
	(106, 'comprador_demo_076', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Valentina', 'Acosta', 'comprador'),
	(107, 'comprador_demo_077', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Joaquín', 'Acosta', 'comprador'),
	(108, 'comprador_demo_078', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Camila', 'Acosta', 'comprador'),
	(109, 'comprador_demo_079', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Diego', 'Acosta', 'comprador'),
	(110, 'comprador_demo_080', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Agustina', 'Acosta', 'comprador'),
	(111, 'comprador_demo_081', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Martín', 'Ramos', 'comprador'),
	(112, 'comprador_demo_082', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Lucía', 'Ramos', 'comprador'),
	(113, 'comprador_demo_083', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Bruno', 'Ramos', 'comprador'),
	(114, 'comprador_demo_084', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Sofía', 'Ramos', 'comprador'),
	(115, 'comprador_demo_085', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Mateo', 'Ramos', 'comprador'),
	(116, 'comprador_demo_086', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Valentina', 'Ramos', 'comprador'),
	(117, 'comprador_demo_087', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Joaquín', 'Ramos', 'comprador'),
	(118, 'comprador_demo_088', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Camila', 'Ramos', 'comprador'),
	(119, 'comprador_demo_089', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Diego', 'Ramos', 'comprador'),
	(120, 'comprador_demo_090', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Agustina', 'Ramos', 'comprador'),
	(121, 'comprador_demo_091', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Martín', 'Ferreira', 'comprador'),
	(122, 'comprador_demo_092', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Lucía', 'Ferreira', 'comprador'),
	(123, 'comprador_demo_093', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Bruno', 'Ferreira', 'comprador'),
	(124, 'comprador_demo_094', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Sofía', 'Ferreira', 'comprador'),
	(125, 'comprador_demo_095', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Mateo', 'Ferreira', 'comprador'),
	(126, 'comprador_demo_096', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Valentina', 'Ferreira', 'comprador'),
	(127, 'comprador_demo_097', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Joaquín', 'Ferreira', 'comprador'),
	(128, 'comprador_demo_098', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Camila', 'Ferreira', 'comprador'),
	(129, 'comprador_demo_099', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Diego', 'Ferreira', 'comprador'),
	(130, 'comprador_demo_100', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', 'Agustina', 'Ferreira', 'comprador');

CREATE TABLE IF NOT EXISTS `autos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `administrador_id` int(11) NOT NULL,
  `marca` varchar(80) NOT NULL,
  `modelo` varchar(80) NOT NULL,
  `anio` smallint(6) NOT NULL,
  `color` varchar(50) NOT NULL,
  `kilometros` int(11) NOT NULL,
  `precio` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_autos_admin` (`administrador_id`),
  KEY `idx_autos_marca_modelo` (`marca`,`modelo`),
  FULLTEXT KEY `ft_autos_marca_modelo` (`marca`,`modelo`),
  FULLTEXT KEY `ft_autos_color` (`color`),
  CONSTRAINT `fk_autos_admin` FOREIGN KEY (`administrador_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `chk_autos_precio` CHECK (`precio` > 0),
  CONSTRAINT `chk_autos_kilometros` CHECK (`kilometros` >= 0),
  CONSTRAINT `chk_autos_anio` CHECK (`anio` between 1886 and 2026)
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla automotora.autos: ~150 rows (aproximadamente)
INSERT INTO `autos` (`id`, `administrador_id`, `marca`, `modelo`, `anio`, `color`, `kilometros`, `precio`) VALUES
	(1, 1, 'Toyota', 'Corolla XEI', 2022, 'Blanco perlado', 32000, 28900.00),
	(2, 2, 'Volkswagen', 'T-Cross', 2023, 'Gris plata', 21000, 31500.00),
	(3, 3, 'Chevrolet', 'Onix Premier', 2022, 'Azul oscuro', 28500, 22400.00),
	(4, 4, 'Hyundai', 'Creta', 2024, 'Negro', 9800, 36400.00),
	(5, 5, 'Nissan', 'Kicks', 2021, 'Rojo', 41700, 24800.00),
	(6, 6, 'Peugeot', '208 Allure', 2023, 'Gris grafito', 15600, 26700.00),
	(7, 7, 'Renault', 'Duster', 2020, 'Blanco', 58700, 21900.00),
	(8, 8, 'Fiat', 'Cronos Precision', 2024, 'Plateado', 7400, 25500.00),
	(9, 9, 'Honda', 'HR-V', 2022, 'Bordó', 26300, 34200.00),
	(10, 10, 'Ford', 'Territory', 2023, 'Azul marino', 19400, 41200.00),
	(11, 1, 'Suzuki', 'Vitara', 2021, 'Verde oliva', 38800, 27600.00),
	(12, 2, 'Jeep', 'Renegade Sport', 2022, 'Negro', 30100, 33700.00),
	(13, 3, 'Kia', 'Seltos', 2024, 'Blanco', 6200, 38900.00),
	(14, 4, 'Mazda', 'CX-30', 2023, 'Rojo intenso', 12700, 40500.00),
	(15, 5, 'Subaru', 'Crosstrek', 2024, 'Gris oscuro', 4900, 43800.00),
	(16, 6, 'Toyota', 'Yaris', 2021, 'Blanco', 39512, 41656.00),
	(17, 7, 'Volkswagen', 'Polo', 2022, 'Gris', 33219, 45447.00),
	(18, 8, 'Chevrolet', 'Tracker', 2023, 'Azul', 26926, 16738.00),
	(19, 9, 'Hyundai', 'HB20', 2024, 'Negro', 20633, 20529.00),
	(20, 10, 'Nissan', 'Versa', 2022, 'Rojo', 35940, 24320.00),
	(21, 1, 'Peugeot', '2008', 2021, 'Plata', 44047, 28111.00),
	(22, 2, 'Renault', 'Kwid', 2023, 'Verde', 30554, 31902.00),
	(23, 3, 'Fiat', 'Argo', 2022, 'Bordó', 38661, 35693.00),
	(24, 4, 'Honda', 'Civic', 2020, 'Blanco', 53968, 39484.00),
	(25, 5, 'Ford', 'Ranger', 2021, 'Gris', 36675, 43275.00),
	(26, 6, 'Suzuki', 'Swift', 2024, 'Azul', 15982, 14566.00),
	(27, 7, 'Jeep', 'Compass', 2022, 'Negro', 31289, 18357.00),
	(28, 8, 'Kia', 'Sportage', 2023, 'Rojo', 24996, 22148.00),
	(29, 9, 'Mazda', 'Mazda3', 2021, 'Plata', 40303, 25939.00),
	(30, 10, 'Subaru', 'Forester', 2022, 'Verde', 34010, 29730.00),
	(31, 1, 'Toyota', 'Hilux', 2020, 'Bordó', 49317, 33521.00),
	(32, 2, 'Volkswagen', 'Nivus', 2024, 'Blanco', 21424, 37312.00),
	(33, 3, 'Chevrolet', 'Spin', 2021, 'Gris', 43931, 41103.00),
	(34, 4, 'Hyundai', 'Tucson', 2022, 'Azul', 37638, 44894.00),
	(35, 5, 'Nissan', 'Sentra', 2023, 'Negro', 31345, 16185.00),
	(36, 6, 'Peugeot', '3008', 2020, 'Rojo', 53852, 19976.00),
	(37, 7, 'Renault', 'Sandero', 2021, 'Plata', 36559, 23767.00),
	(38, 8, 'Fiat', 'Pulse', 2024, 'Verde', 15866, 27558.00),
	(39, 9, 'Honda', 'Fit', 2019, 'Bordó', 52773, 31349.00),
	(40, 10, 'Ford', 'EcoSport', 2020, 'Blanco', 46480, 35140.00),
	(41, 1, 'Suzuki', 'S-Cross', 2023, 'Gris', 25787, 38931.00),
	(42, 2, 'Jeep', 'Wrangler', 2018, 'Azul', 62694, 42722.00),
	(43, 3, 'Kia', 'Rio', 2021, 'Negro', 42001, 14013.00),
	(44, 4, 'Mazda', 'CX-5', 2022, 'Rojo', 35708, 17804.00),
	(45, 5, 'Subaru', 'Impreza', 2020, 'Plata', 51015, 21595.00),
	(46, 6, 'Toyota', 'RAV4', 2023, 'Verde', 30322, 25386.00),
	(47, 7, 'Volkswagen', 'Virtus', 2024, 'Bordó', 24029, 29177.00),
	(48, 8, 'Chevrolet', 'Montana', 2023, 'Blanco', 32136, 32968.00),
	(49, 9, 'Renault', 'Oroch', 2022, 'Gris', 29243, 36759.00),
	(50, 10, 'Fiat', 'Strada', 2024, 'Azul', 15750, 40550.00),
	(51, 1, 'Toyota', 'Corolla', 2015, 'Blanco', 93137, 10773.00),
	(52, 1, 'Volkswagen', 'Polo', 2016, 'Gris', 84774, 12046.00),
	(53, 1, 'Chevrolet', 'Onix', 2017, 'Negro', 76411, 13319.00),
	(54, 1, 'Hyundai', 'HB20', 2018, 'Rojo', 68048, 14592.00),
	(55, 1, 'Renault', 'Sandero', 2019, 'Azul', 59685, 15865.00),
	(56, 1, 'Suzuki', 'Swift', 2020, 'Plata', 51322, 17138.00),
	(57, 1, 'Fiat', 'Argo', 2021, 'Blanco', 42959, 18411.00),
	(58, 1, 'Nissan', 'Versa', 2022, 'Gris', 34596, 19684.00),
	(59, 1, 'Kia', 'Rio', 2023, 'Negro', 26233, 20957.00),
	(60, 1, 'Peugeot', '208', 2024, 'Rojo', 17870, 22230.00),
	(61, 1, 'Toyota', 'Corolla', 2025, 'Azul', 9507, 23503.00),
	(62, 1, 'Volkswagen', 'Polo', 2015, 'Plata', 94644, 24776.00),
	(63, 1, 'Chevrolet', 'Onix', 2016, 'Blanco', 86281, 26049.00),
	(64, 1, 'Hyundai', 'HB20', 2017, 'Gris', 77918, 27322.00),
	(65, 1, 'Renault', 'Sandero', 2018, 'Negro', 69555, 10094.00),
	(66, 1, 'Suzuki', 'Swift', 2019, 'Rojo', 61192, 11367.00),
	(67, 1, 'Fiat', 'Argo', 2020, 'Azul', 52829, 12640.00),
	(68, 1, 'Nissan', 'Versa', 2021, 'Plata', 44466, 13913.00),
	(69, 1, 'Kia', 'Rio', 2022, 'Blanco', 36103, 15186.00),
	(70, 1, 'Peugeot', '208', 2023, 'Gris', 27740, 16459.00),
	(71, 1, 'Toyota', 'Corolla', 2024, 'Negro', 19377, 17732.00),
	(72, 1, 'Volkswagen', 'Polo', 2025, 'Rojo', 11014, 19005.00),
	(73, 1, 'Chevrolet', 'Onix', 2015, 'Azul', 96151, 20278.00),
	(74, 1, 'Hyundai', 'HB20', 2016, 'Plata', 87788, 21551.00),
	(75, 1, 'Renault', 'Sandero', 2017, 'Blanco', 79425, 22824.00),
	(76, 1, 'Suzuki', 'Swift', 2018, 'Gris', 71062, 24097.00),
	(77, 1, 'Fiat', 'Argo', 2019, 'Negro', 62699, 25370.00),
	(78, 1, 'Nissan', 'Versa', 2020, 'Rojo', 54336, 26643.00),
	(79, 1, 'Kia', 'Rio', 2021, 'Azul', 45973, 27916.00),
	(80, 1, 'Peugeot', '208', 2022, 'Plata', 37610, 10688.00),
	(81, 1, 'Toyota', 'Corolla', 2023, 'Blanco', 29247, 11961.00),
	(82, 1, 'Volkswagen', 'Polo', 2024, 'Gris', 20884, 13234.00),
	(83, 1, 'Chevrolet', 'Onix', 2025, 'Negro', 12521, 14507.00),
	(84, 1, 'Hyundai', 'HB20', 2015, 'Rojo', 97658, 15780.00),
	(85, 1, 'Renault', 'Sandero', 2016, 'Azul', 89295, 17053.00),
	(86, 1, 'Suzuki', 'Swift', 2017, 'Plata', 80932, 18326.00),
	(87, 1, 'Fiat', 'Argo', 2018, 'Blanco', 72569, 19599.00),
	(88, 1, 'Nissan', 'Versa', 2019, 'Gris', 64206, 20872.00),
	(89, 1, 'Kia', 'Rio', 2020, 'Negro', 55843, 22145.00),
	(90, 1, 'Peugeot', '208', 2021, 'Rojo', 47480, 23418.00),
	(91, 1, 'Toyota', 'Corolla', 2022, 'Azul', 39117, 24691.00),
	(92, 1, 'Volkswagen', 'Polo', 2023, 'Plata', 30754, 25964.00),
	(93, 1, 'Chevrolet', 'Onix', 2024, 'Blanco', 22391, 27237.00),
	(94, 1, 'Hyundai', 'HB20', 2025, 'Gris', 8028, 10009.00),
	(95, 1, 'Renault', 'Sandero', 2015, 'Negro', 93165, 11282.00),
	(96, 1, 'Suzuki', 'Swift', 2016, 'Rojo', 84802, 12555.00),
	(97, 1, 'Fiat', 'Argo', 2017, 'Azul', 76439, 13828.00),
	(98, 1, 'Nissan', 'Versa', 2018, 'Plata', 68076, 15101.00),
	(99, 1, 'Kia', 'Rio', 2019, 'Blanco', 59713, 16374.00),
	(100, 1, 'Peugeot', '208', 2020, 'Gris', 51350, 17647.00),
	(101, 1, 'Toyota', 'Corolla', 2021, 'Negro', 42987, 18920.00),
	(102, 1, 'Volkswagen', 'Polo', 2022, 'Rojo', 34624, 20193.00),
	(103, 1, 'Chevrolet', 'Onix', 2023, 'Azul', 26261, 21466.00),
	(104, 1, 'Hyundai', 'HB20', 2024, 'Plata', 17898, 22739.00),
	(105, 1, 'Renault', 'Sandero', 2025, 'Blanco', 9535, 24012.00),
	(106, 1, 'Suzuki', 'Swift', 2015, 'Gris', 94672, 25285.00),
	(107, 1, 'Fiat', 'Argo', 2016, 'Negro', 86309, 26558.00),
	(108, 1, 'Nissan', 'Versa', 2017, 'Rojo', 77946, 27831.00),
	(109, 1, 'Kia', 'Rio', 2018, 'Azul', 69583, 10603.00),
	(110, 1, 'Peugeot', '208', 2019, 'Plata', 61220, 11876.00),
	(111, 1, 'Toyota', 'Corolla', 2020, 'Blanco', 52857, 13149.00),
	(112, 1, 'Volkswagen', 'Polo', 2021, 'Gris', 44494, 14422.00),
	(113, 1, 'Chevrolet', 'Onix', 2022, 'Negro', 36131, 15695.00),
	(114, 1, 'Hyundai', 'HB20', 2023, 'Rojo', 27768, 16968.00),
	(115, 1, 'Renault', 'Sandero', 2024, 'Azul', 19405, 18241.00),
	(116, 1, 'Suzuki', 'Swift', 2025, 'Plata', 11042, 19514.00),
	(117, 1, 'Fiat', 'Argo', 2015, 'Blanco', 96179, 20787.00),
	(118, 1, 'Nissan', 'Versa', 2016, 'Gris', 87816, 22060.00),
	(119, 1, 'Kia', 'Rio', 2017, 'Negro', 79453, 23333.00),
	(120, 1, 'Peugeot', '208', 2018, 'Rojo', 71090, 24606.00),
	(121, 1, 'Toyota', 'Corolla', 2019, 'Azul', 62727, 25879.00),
	(122, 1, 'Volkswagen', 'Polo', 2020, 'Plata', 54364, 27152.00),
	(123, 1, 'Chevrolet', 'Onix', 2021, 'Blanco', 46001, 9924.00),
	(124, 1, 'Hyundai', 'HB20', 2022, 'Gris', 37638, 11197.00),
	(125, 1, 'Renault', 'Sandero', 2023, 'Negro', 29275, 12470.00),
	(126, 1, 'Suzuki', 'Swift', 2024, 'Rojo', 20912, 13743.00),
	(127, 1, 'Fiat', 'Argo', 2025, 'Azul', 12549, 15016.00),
	(128, 1, 'Nissan', 'Versa', 2015, 'Plata', 97686, 16289.00),
	(129, 1, 'Kia', 'Rio', 2016, 'Blanco', 89323, 17562.00),
	(130, 1, 'Peugeot', '208', 2017, 'Gris', 80960, 18835.00),
	(131, 1, 'Toyota', 'Corolla', 2018, 'Negro', 72597, 20108.00),
	(132, 1, 'Volkswagen', 'Polo', 2019, 'Rojo', 64234, 21381.00),
	(133, 1, 'Chevrolet', 'Onix', 2020, 'Azul', 55871, 22654.00),
	(134, 1, 'Hyundai', 'HB20', 2021, 'Plata', 47508, 23927.00),
	(135, 1, 'Renault', 'Sandero', 2022, 'Blanco', 39145, 25200.00),
	(136, 1, 'Suzuki', 'Swift', 2023, 'Gris', 30782, 26473.00),
	(137, 1, 'Fiat', 'Argo', 2024, 'Negro', 22419, 27746.00),
	(138, 1, 'Nissan', 'Versa', 2025, 'Rojo', 8056, 10518.00),
	(139, 1, 'Kia', 'Rio', 2015, 'Azul', 93193, 11791.00),
	(140, 1, 'Peugeot', '208', 2016, 'Plata', 84830, 13064.00),
	(141, 1, 'Toyota', 'Corolla', 2017, 'Blanco', 76467, 14337.00),
	(142, 1, 'Volkswagen', 'Polo', 2018, 'Gris', 68104, 15610.00),
	(143, 1, 'Chevrolet', 'Onix', 2019, 'Negro', 59741, 16883.00),
	(144, 1, 'Hyundai', 'HB20', 2020, 'Rojo', 51378, 18156.00),
	(145, 1, 'Renault', 'Sandero', 2021, 'Azul', 43015, 19429.00),
	(146, 1, 'Suzuki', 'Swift', 2022, 'Plata', 34652, 20702.00),
	(147, 1, 'Fiat', 'Argo', 2023, 'Blanco', 26289, 21975.00),
	(148, 1, 'Nissan', 'Versa', 2024, 'Gris', 17926, 23248.00),
	(149, 1, 'Kia', 'Rio', 2025, 'Negro', 9563, 24521.00),
	(150, 1, 'Peugeot', '208', 2015, 'Rojo', 94700, 25794.00);

CREATE TABLE IF NOT EXISTS `configuracion_financiacion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `administrador_id` int(11) NOT NULL,
  `tasa_interes_mensual` decimal(5,2) NOT NULL,
  `fecha_actualizacion` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_configuracion_admin_fecha` (`administrador_id`,`fecha_actualizacion`),
  CONSTRAINT `fk_configuracion_admin` FOREIGN KEY (`administrador_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `chk_financiacion_tasa` CHECK (`tasa_interes_mensual` between 0 and 100)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla automotora.configuracion_financiacion: ~5 rows (aproximadamente)
INSERT INTO `configuracion_financiacion` (`id`, `administrador_id`, `tasa_interes_mensual`, `fecha_actualizacion`) VALUES
	(1, 1, 2.00, '2026-11-17 04:15:21'),
	(2, 2, 1.75, '2026-11-18 13:00:00'),
	(3, 3, 2.25, '2026-11-19 13:00:00'),
	(4, 4, 1.90, '2026-11-20 13:00:00'),
	(5, 5, 2.50, '2026-11-21 13:00:00');

CREATE TABLE IF NOT EXISTS `simulaciones` (
  `auto_id` int(11) NOT NULL,
  `numero_simulacion` int(11) NOT NULL,
  `comprador_id` int(11) NOT NULL,
  `configuracion_id` int(11) DEFAULT NULL,
  `metodo_pago` enum('tarjeta','automotora') NOT NULL,
  `precio_auto` decimal(12,2) NOT NULL,
  `entrega_inicial` decimal(12,2) NOT NULL DEFAULT 0.00,
  `cantidad_cuotas` smallint(6) NOT NULL,
  `fecha_simulacion` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`auto_id`,`numero_simulacion`),
  KEY `idx_simulaciones_comprador_fecha` (`comprador_id`,`fecha_simulacion`),
  KEY `idx_simulaciones_configuracion` (`configuracion_id`),
  CONSTRAINT `fk_simulaciones_auto_cascade` FOREIGN KEY (`auto_id`) REFERENCES `autos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_simulaciones_comprador` FOREIGN KEY (`comprador_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_simulaciones_configuracion` FOREIGN KEY (`configuracion_id`) REFERENCES `configuracion_financiacion` (`id`),
  CONSTRAINT `chk_simulaciones_precio` CHECK (`precio_auto` > 0),
  CONSTRAINT `chk_simulaciones_entrega` CHECK (`entrega_inicial` >= 0 and `entrega_inicial` <= `precio_auto`),
  CONSTRAINT `chk_simulaciones_cuotas` CHECK (`metodo_pago` = 'tarjeta' and `cantidad_cuotas` between 1 and 12 or `metodo_pago` = 'automotora' and `cantidad_cuotas` between 1 and 100),
  CONSTRAINT `chk_simulaciones_configuracion` CHECK (`metodo_pago` = 'tarjeta' and `configuracion_id` is null or `metodo_pago` = 'automotora' and `configuracion_id` is not null)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Volcando datos para la tabla automotora.simulaciones: ~120 rows (aproximadamente)
INSERT INTO `simulaciones` (`auto_id`, `numero_simulacion`, `comprador_id`, `configuracion_id`, `metodo_pago`, `precio_auto`, `entrega_inicial`, `cantidad_cuotas`, `fecha_simulacion`) VALUES
	(1, 1, 21, 1, 'automotora', 28900.00, 5780.00, 36, '2026-11-17 13:50:00'),
	(1, 2, 11, NULL, 'tarjeta', 28900.00, 0.00, 1, '2026-11-17 15:40:00'),
	(2, 1, 20, 3, 'automotora', 31500.00, 7875.00, 48, '2026-11-19 14:09:00'),
	(2, 2, 30, 3, 'automotora', 31500.00, 4725.00, 72, '2026-11-19 16:59:00'),
	(3, 1, 19, NULL, 'tarjeta', 22400.00, 0.00, 12, '2026-11-21 15:28:00'),
	(3, 2, 29, 5, 'automotora', 22400.00, 4480.00, 84, '2026-11-21 17:18:00'),
	(3, 3, 19, NULL, 'tarjeta', 22400.00, 0.00, 12, '2026-11-21 19:08:00'),
	(4, 1, 28, 2, 'automotora', 36400.00, 9100.00, 100, '2026-11-18 18:37:00'),
	(4, 2, 18, 2, 'automotora', 36400.00, 5460.00, 24, '2026-11-18 20:27:00'),
	(5, 1, 27, NULL, 'tarjeta', 24800.00, 0.00, 9, '2026-11-20 19:56:00'),
	(5, 2, 17, 4, 'automotora', 24800.00, 4960.00, 36, '2026-11-20 21:46:00'),
	(5, 3, 27, NULL, 'tarjeta', 24800.00, 0.00, 9, '2026-11-20 11:36:00'),
	(6, 1, 16, 1, 'automotora', 26700.00, 6675.00, 48, '2026-11-17 22:05:00'),
	(6, 2, 26, 1, 'automotora', 26700.00, 4005.00, 72, '2026-11-17 12:55:00'),
	(7, 1, 15, NULL, 'tarjeta', 21900.00, 0.00, 6, '2026-11-19 11:24:00'),
	(7, 2, 25, 3, 'automotora', 21900.00, 4380.00, 84, '2026-11-19 13:14:00'),
	(7, 3, 15, NULL, 'tarjeta', 21900.00, 0.00, 6, '2026-11-19 15:04:00'),
	(8, 1, 24, 5, 'automotora', 25500.00, 6375.00, 100, '2026-11-21 14:33:00'),
	(8, 2, 14, 5, 'automotora', 25500.00, 3825.00, 24, '2026-11-21 16:23:00'),
	(9, 1, 23, NULL, 'tarjeta', 34200.00, 0.00, 3, '2026-11-18 15:52:00'),
	(9, 2, 13, 2, 'automotora', 34200.00, 6840.00, 36, '2026-11-18 17:42:00'),
	(9, 3, 23, NULL, 'tarjeta', 34200.00, 0.00, 3, '2026-11-18 19:32:00'),
	(10, 1, 12, 4, 'automotora', 41200.00, 10300.00, 48, '2026-11-20 18:01:00'),
	(10, 2, 22, 4, 'automotora', 41200.00, 6180.00, 72, '2026-11-20 20:51:00'),
	(11, 1, 11, NULL, 'tarjeta', 27600.00, 0.00, 1, '2026-11-17 19:20:00'),
	(11, 2, 21, 1, 'automotora', 27600.00, 5520.00, 84, '2026-11-17 21:10:00'),
	(11, 3, 11, NULL, 'tarjeta', 27600.00, 0.00, 1, '2026-11-17 11:00:00'),
	(12, 1, 20, 3, 'automotora', 33700.00, 8425.00, 100, '2026-11-19 22:29:00'),
	(12, 2, 30, 3, 'automotora', 33700.00, 5055.00, 24, '2026-11-21 14:19:00'),
	(13, 1, 19, NULL, 'tarjeta', 38900.00, 0.00, 12, '2026-11-21 11:48:00'),
	(13, 2, 29, 5, 'automotora', 38900.00, 7780.00, 36, '2026-11-21 13:38:00'),
	(14, 1, 18, 2, 'automotora', 40500.00, 6075.00, 24, '2026-11-21 14:07:00'),
	(14, 2, 28, 2, 'automotora', 40500.00, 10125.00, 48, '2026-11-18 14:57:00'),
	(14, 3, 18, 2, 'automotora', 40500.00, 6075.00, 72, '2026-11-18 16:47:00'),
	(15, 1, 27, NULL, 'tarjeta', 43800.00, 0.00, 9, '2026-11-20 15:16:00'),
	(15, 2, 17, 4, 'automotora', 43800.00, 8760.00, 84, '2026-11-20 17:06:00'),
	(16, 1, 26, 1, 'automotora', 41656.00, 6248.40, 72, '2026-11-17 16:35:00'),
	(16, 2, 16, 1, 'automotora', 41656.00, 10414.00, 100, '2026-11-17 18:25:00'),
	(16, 3, 26, 1, 'automotora', 41656.00, 6248.40, 24, '2026-11-17 20:15:00'),
	(17, 1, 15, NULL, 'tarjeta', 45447.00, 0.00, 6, '2026-11-19 19:44:00'),
	(17, 2, 25, 3, 'automotora', 45447.00, 9089.40, 36, '2026-11-19 21:34:00'),
	(18, 1, 14, 5, 'automotora', 16738.00, 2510.70, 24, '2026-11-21 20:03:00'),
	(18, 2, 24, 5, 'automotora', 16738.00, 4184.50, 48, '2026-11-21 22:53:00'),
	(18, 3, 14, 5, 'automotora', 16738.00, 2510.70, 72, '2026-11-21 14:43:00'),
	(19, 1, 23, NULL, 'tarjeta', 20529.00, 0.00, 3, '2026-11-18 11:12:00'),
	(19, 2, 13, 2, 'automotora', 20529.00, 4105.80, 84, '2026-11-18 13:02:00'),
	(20, 1, 22, 4, 'automotora', 24320.00, 3648.00, 72, '2026-11-21 14:31:00'),
	(20, 2, 12, 4, 'automotora', 24320.00, 6080.00, 100, '2026-11-20 14:21:00'),
	(20, 3, 22, 4, 'automotora', 24320.00, 3648.00, 24, '2026-11-20 16:11:00'),
	(21, 1, 11, NULL, 'tarjeta', 28111.00, 0.00, 1, '2026-11-17 15:40:00'),
	(21, 2, 21, 1, 'automotora', 28111.00, 5622.20, 36, '2026-11-17 17:30:00'),
	(22, 1, 30, 3, 'automotora', 31902.00, 4785.30, 24, '2026-11-19 16:59:00'),
	(22, 2, 20, 3, 'automotora', 31902.00, 7975.50, 48, '2026-11-19 18:49:00'),
	(22, 3, 30, 3, 'automotora', 31902.00, 4785.30, 72, '2026-11-19 20:39:00'),
	(23, 1, 19, NULL, 'tarjeta', 35693.00, 0.00, 12, '2026-11-21 19:08:00'),
	(23, 2, 29, 5, 'automotora', 35693.00, 7138.60, 84, '2026-11-21 21:58:00'),
	(24, 1, 18, 2, 'automotora', 39484.00, 5922.60, 72, '2026-11-18 20:27:00'),
	(24, 2, 28, 2, 'automotora', 39484.00, 9871.00, 100, '2026-11-18 22:17:00'),
	(25, 1, 27, NULL, 'tarjeta', 43275.00, 0.00, 9, '2026-11-20 11:36:00'),
	(25, 2, 17, 4, 'automotora', 43275.00, 8655.00, 36, '2026-11-20 13:26:00'),
	(26, 1, 26, 1, 'automotora', 14566.00, 2184.90, 24, '2026-11-17 12:55:00'),
	(26, 2, 16, 1, 'automotora', 14566.00, 3641.50, 48, '2026-11-17 14:45:00'),
	(27, 1, 25, 3, 'automotora', 18357.00, 3671.40, 36, '2026-11-19 13:14:00'),
	(27, 2, 15, NULL, 'tarjeta', 18357.00, 0.00, 6, '2026-11-19 15:04:00'),
	(27, 3, 25, 3, 'automotora', 18357.00, 3671.40, 84, '2026-11-19 17:54:00'),
	(28, 1, 14, 5, 'automotora', 22148.00, 3322.20, 72, '2026-11-21 16:23:00'),
	(28, 2, 24, 5, 'automotora', 22148.00, 5537.00, 100, '2026-11-21 18:13:00'),
	(29, 1, 13, 2, 'automotora', 25939.00, 5187.80, 84, '2026-11-18 17:42:00'),
	(29, 2, 23, NULL, 'tarjeta', 25939.00, 0.00, 3, '2026-11-18 19:32:00'),
	(29, 3, 13, 2, 'automotora', 25939.00, 5187.80, 36, '2026-11-18 21:22:00'),
	(30, 1, 22, 4, 'automotora', 29730.00, 4459.50, 24, '2026-11-20 20:51:00'),
	(30, 2, 12, 4, 'automotora', 29730.00, 7432.50, 48, '2026-11-20 22:41:00'),
	(31, 1, 21, 1, 'automotora', 33521.00, 6704.20, 36, '2026-11-17 21:10:00'),
	(31, 2, 11, NULL, 'tarjeta', 33521.00, 0.00, 1, '2026-11-17 11:00:00'),
	(31, 3, 21, 1, 'automotora', 33521.00, 6704.20, 84, '2026-11-17 13:50:00'),
	(32, 1, 30, 3, 'automotora', 37312.00, 5596.80, 72, '2026-11-21 14:19:00'),
	(32, 2, 20, 3, 'automotora', 37312.00, 9328.00, 100, '2026-11-19 14:09:00'),
	(33, 1, 29, 5, 'automotora', 41103.00, 8220.60, 84, '2026-11-21 13:38:00'),
	(33, 2, 19, NULL, 'tarjeta', 41103.00, 0.00, 12, '2026-11-21 15:28:00'),
	(33, 3, 29, 5, 'automotora', 41103.00, 8220.60, 36, '2026-11-21 17:18:00'),
	(34, 1, 18, 2, 'automotora', 44894.00, 6734.10, 24, '2026-11-18 16:47:00'),
	(34, 2, 28, 2, 'automotora', 44894.00, 11223.50, 48, '2026-11-18 18:37:00'),
	(35, 1, 17, 4, 'automotora', 16185.00, 3237.00, 36, '2026-11-20 17:06:00'),
	(35, 2, 27, NULL, 'tarjeta', 16185.00, 0.00, 9, '2026-11-20 19:56:00'),
	(35, 3, 17, 4, 'automotora', 16185.00, 3237.00, 84, '2026-11-20 21:46:00'),
	(36, 1, 26, 1, 'automotora', 19976.00, 2996.40, 72, '2026-11-17 20:15:00'),
	(36, 2, 16, 1, 'automotora', 19976.00, 4994.00, 100, '2026-11-17 22:05:00'),
	(37, 1, 25, 3, 'automotora', 23767.00, 4753.40, 84, '2026-11-19 21:34:00'),
	(37, 2, 15, NULL, 'tarjeta', 23767.00, 0.00, 6, '2026-11-19 11:24:00'),
	(38, 1, 14, 5, 'automotora', 27558.00, 4133.70, 24, '2026-11-21 14:43:00'),
	(38, 2, 24, 5, 'automotora', 27558.00, 6889.50, 48, '2026-11-21 14:33:00'),
	(39, 1, 13, 2, 'automotora', 31349.00, 6269.80, 36, '2026-11-18 13:02:00'),
	(39, 2, 23, NULL, 'tarjeta', 31349.00, 0.00, 3, '2026-11-18 15:52:00'),
	(40, 1, 12, 4, 'automotora', 35140.00, 8785.00, 48, '2026-11-20 14:21:00'),
	(40, 2, 22, 4, 'automotora', 35140.00, 5271.00, 72, '2026-11-20 16:11:00'),
	(40, 3, 12, 4, 'automotora', 35140.00, 8785.00, 100, '2026-11-20 18:01:00'),
	(41, 1, 21, 1, 'automotora', 38931.00, 7786.20, 84, '2026-11-17 17:30:00'),
	(41, 2, 11, NULL, 'tarjeta', 38931.00, 0.00, 1, '2026-11-17 19:20:00'),
	(42, 1, 20, 3, 'automotora', 42722.00, 10680.50, 100, '2026-11-19 18:49:00'),
	(42, 2, 30, 3, 'automotora', 42722.00, 6408.30, 24, '2026-11-19 20:39:00'),
	(42, 3, 20, 3, 'automotora', 42722.00, 10680.50, 48, '2026-11-19 22:29:00'),
	(43, 1, 29, 5, 'automotora', 14013.00, 2802.60, 36, '2026-11-21 21:58:00'),
	(43, 2, 19, NULL, 'tarjeta', 14013.00, 0.00, 12, '2026-11-21 11:48:00'),
	(44, 1, 28, 2, 'automotora', 17804.00, 4451.00, 48, '2026-11-18 22:17:00'),
	(44, 2, 18, 2, 'automotora', 17804.00, 2670.60, 72, '2026-11-21 14:07:00'),
	(44, 3, 28, 2, 'automotora', 17804.00, 4451.00, 100, '2026-11-18 14:57:00'),
	(45, 1, 17, 4, 'automotora', 21595.00, 4319.00, 84, '2026-11-20 13:26:00'),
	(45, 2, 27, NULL, 'tarjeta', 21595.00, 0.00, 9, '2026-11-20 15:16:00'),
	(46, 1, 16, 1, 'automotora', 25386.00, 6346.50, 100, '2026-11-17 14:45:00'),
	(46, 2, 26, 1, 'automotora', 25386.00, 3807.90, 24, '2026-11-17 16:35:00'),
	(46, 3, 16, 1, 'automotora', 25386.00, 6346.50, 48, '2026-11-17 18:25:00'),
	(47, 1, 25, 3, 'automotora', 29177.00, 5835.40, 36, '2026-11-19 17:54:00'),
	(47, 2, 15, NULL, 'tarjeta', 29177.00, 0.00, 6, '2026-11-19 19:44:00'),
	(48, 1, 24, 5, 'automotora', 32968.00, 8242.00, 48, '2026-11-21 18:13:00'),
	(48, 2, 14, 5, 'automotora', 32968.00, 4945.20, 72, '2026-11-21 20:03:00'),
	(48, 3, 24, 5, 'automotora', 32968.00, 8242.00, 100, '2026-11-21 22:53:00'),
	(49, 1, 13, 2, 'automotora', 36759.00, 7351.80, 84, '2026-11-18 21:22:00'),
	(49, 2, 23, NULL, 'tarjeta', 36759.00, 0.00, 3, '2026-11-18 11:12:00'),
	(50, 1, 12, 4, 'automotora', 40550.00, 10137.50, 100, '2026-11-20 22:41:00'),
	(50, 2, 22, 4, 'automotora', 40550.00, 6082.50, 24, '2026-11-21 14:31:00');

CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_autos_por_administrador` AS SELECT `u`.`id` AS `administrador_id`, `u`.`usuario` AS `administrador`, count(`a`.`id`) AS `autos_organizados` FROM (`usuarios` `u` left join `autos` `a` on(`a`.`administrador_id` = `u`.`id`)) WHERE `u`.`tipo_usuario` = 'administrador' GROUP BY `u`.`id`, `u`.`usuario` 
;

CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_catalogo_autos` AS SELECT `a`.`id` AS `auto_id`, `a`.`marca` AS `marca`, `a`.`modelo` AS `modelo`, `a`.`anio` AS `anio`, `a`.`color` AS `color`, `a`.`kilometros` AS `kilometros`, `a`.`precio` AS `precio` FROM `autos` AS `a` 
;

CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_historial_tasas` AS SELECT `c`.`id` AS `configuracion_id`, `c`.`tasa_interes_mensual` AS `tasa_interes_mensual`, `c`.`fecha_actualizacion` AS `fecha_actualizacion`, `u`.`usuario` AS `administrador` FROM (`configuracion_financiacion` `c` join `usuarios` `u` on(`u`.`id` = `c`.`administrador_id`)) 
;

CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_interes_por_marca` AS SELECT `a`.`marca` AS `marca`, count(distinct `a`.`id`) AS `autos_en_catalogo`, count(`s`.`numero_simulacion`) AS `cantidad_simulaciones`, coalesce(sum(`s`.`precio_auto`),0.00) AS `valor_total_simulado` FROM (`autos` `a` left join `simulaciones` `s` on(`s`.`auto_id` = `a`.`id`)) GROUP BY `a`.`marca` 
;

CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_resumen_financiacion` AS SELECT `c`.`id` AS `configuracion_id`, `c`.`tasa_interes_mensual` AS `tasa_interes_mensual`, `c`.`fecha_actualizacion` AS `fecha_actualizacion`, count(`s`.`numero_simulacion`) AS `cantidad_simulaciones`, coalesce(sum(`s`.`precio_auto` - `s`.`entrega_inicial`),0.00) AS `capital_total_simulado` FROM (`configuracion_financiacion` `c` left join `simulaciones` `s` on(`s`.`configuracion_id` = `c`.`id` and `s`.`metodo_pago` = 'automotora')) GROUP BY `c`.`id`, `c`.`tasa_interes_mensual`, `c`.`fecha_actualizacion` 
;

CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_simulaciones_compradores` AS SELECT
    u.usuario,
    u.nombre,
    u.apellido,
    a.marca,
    a.modelo,
    s.metodo_pago,
    s.precio_auto,
    s.entrega_inicial,
    s.cantidad_cuotas,
    s.fecha_simulacion
FROM usuarios u
INNER JOIN simulaciones s
    ON u.id = s.comprador_id
INNER JOIN autos a
    ON s.auto_id = a.id 
;

CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_tasa_vigente` AS SELECT `c`.`id` AS `configuracion_id`, `c`.`tasa_interes_mensual` AS `tasa_interes_mensual`, `c`.`fecha_actualizacion` AS `fecha_actualizacion` FROM `configuracion_financiacion` AS `c` WHERE `c`.`id` = (select max(`configuracion_financiacion`.`id`) from `configuracion_financiacion`) 
;

CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vista_top5_autos` AS SELECT
    a.id,
    a.marca,
    a.modelo,
    a.precio,
    COUNT(*) AS cantidad_simulaciones
FROM autos a
INNER JOIN simulaciones s
    ON a.id = s.auto_id
GROUP BY a.id, a.marca, a.modelo, a.precio
ORDER BY cantidad_simulaciones DESC, a.id ASC
LIMIT 5 
;
SET time_zone = @old_tz;

-- SEGURIDAD DCL (solo laboratorio; revisar cuentas preexistentes)
CREATE USER IF NOT EXISTS 'automotora_admin'@'localhost' IDENTIFIED BY 'CambiarDemo_1!2026';
CREATE USER IF NOT EXISTS 'automotora_comprador'@'localhost' IDENTIFIED BY 'CambiarDemo_2!2026';
CREATE USER IF NOT EXISTS 'admin05'@'192.168.50.35' IDENTIFIED BY 'CambiarDemo_3!2026';
GRANT SELECT, INSERT, UPDATE, DELETE ON automotora.autos TO 'automotora_admin'@'localhost';
GRANT SELECT, INSERT ON automotora.usuarios TO 'automotora_admin'@'localhost';
GRANT SELECT, INSERT ON automotora.configuracion_financiacion TO 'automotora_admin'@'localhost';
GRANT SELECT ON automotora.simulaciones TO 'automotora_admin'@'localhost';
GRANT SELECT ON automotora.vista_top5_autos TO 'automotora_admin'@'localhost';
GRANT SELECT ON automotora.vista_catalogo_autos TO 'automotora_comprador'@'localhost';
GRANT SELECT ON automotora.vista_tasa_vigente TO 'automotora_comprador'@'localhost';
GRANT INSERT ON automotora.simulaciones TO 'automotora_comprador'@'localhost';
GRANT UPDATE ON automotora.autos TO 'automotora_comprador'@'localhost';
REVOKE UPDATE ON automotora.autos FROM 'automotora_comprador'@'localhost';
GRANT UPDATE ON automotora.usuarios TO 'admin05'@'192.168.50.35';
FLUSH PRIVILEGES;
SHOW GRANTS FOR 'automotora_admin'@'localhost';
SHOW GRANTS FOR 'automotora_comprador'@'localhost';
SHOW GRANTS FOR 'admin05'@'192.168.50.35';

-- VERIFICACIONES
SELECT 'usuarios' AS tabla, COUNT(*) AS registros FROM usuarios
UNION ALL SELECT 'autos',COUNT(*) FROM autos
UNION ALL SELECT 'configuracion_financiacion',COUNT(*) FROM configuracion_financiacion
UNION ALL SELECT 'simulaciones',COUNT(*) FROM simulaciones;
SELECT TABLE_NAME, CONSTRAINT_NAME, CHECK_CLAUSE FROM information_schema.CHECK_CONSTRAINTS WHERE CONSTRAINT_SCHEMA='automotora';
SELECT CONSTRAINT_NAME,TABLE_NAME,REFERENCED_TABLE_NAME,DELETE_RULE,UPDATE_RULE FROM information_schema.REFERENTIAL_CONSTRAINTS WHERE CONSTRAINT_SCHEMA='automotora';
SHOW INDEX FROM autos;
SHOW INDEX FROM usuarios;
SELECT TABLE_NAME FROM information_schema.VIEWS WHERE TABLE_SCHEMA='automotora';

-- CONSULTAS
-- Propias: Compradores con más de tres simulaciones
SELECT u.id,u.nombre,u.apellido,COUNT(*) AS cantidad_simulaciones FROM usuarios u INNER JOIN simulaciones s ON u.id=s.comprador_id WHERE u.tipo_usuario='comprador' GROUP BY u.id,u.nombre,u.apellido HAVING COUNT(*)>3 ORDER BY cantidad_simulaciones DESC;

-- Propias: Interés comercial por marca
SELECT a.marca,COUNT(*) AS cantidad_simulaciones,AVG(s.precio_auto) AS precio_promedio,SUM(s.precio_auto) AS importe_total FROM autos a INNER JOIN simulaciones s ON a.id=s.auto_id GROUP BY a.marca HAVING COUNT(*)>5 ORDER BY cantidad_simulaciones DESC;

-- Propias: Configuraciones con más de diez simulaciones
SELECT c.id,c.tasa_interes_mensual,COUNT(*) AS cantidad_simulaciones,SUM(s.precio_auto-s.entrega_inicial) AS capital_total FROM configuracion_financiacion c INNER JOIN simulaciones s ON c.id=s.configuracion_id WHERE s.metodo_pago='automotora' GROUP BY c.id,c.tasa_interes_mensual HAVING COUNT(*)>10 ORDER BY capital_total DESC;

-- Equipo 1: Autos desde 2020 con menos de 50000 km
SELECT marca,modelo,anio,precio FROM autos WHERE anio>=2020 AND kilometros<50000 ORDER BY precio ASC;

-- Equipo 1: Marcas con más de un auto
SELECT marca,COUNT(*) AS cantidad_autos,AVG(precio) AS precio_promedio,MAX(precio) AS precio_maximo FROM autos GROUP BY marca HAVING COUNT(*)>1 ORDER BY precio_promedio DESC;

-- Equipo 1: Autos por encima del promedio
SELECT marca,modelo,precio,precio-(SELECT AVG(precio) FROM autos) AS diferencia FROM autos WHERE precio>(SELECT AVG(precio) FROM autos) ORDER BY diferencia DESC;

-- Equipo 2 — RSGL: Simulaciones de un cliente y vista
SELECT u.usuario,u.nombre,u.apellido,a.marca,a.modelo,s.metodo_pago,s.precio_auto,s.entrega_inicial,s.cantidad_cuotas,s.fecha_simulacion FROM usuarios u INNER JOIN simulaciones s ON u.id=s.comprador_id INNER JOIN autos a ON s.auto_id=a.id WHERE u.usuario='comprador01';
SELECT * FROM vista_simulaciones_compradores WHERE usuario='comprador01';

-- Equipo 2 — RSGL: Cantidad de modelos por marca
SELECT marca,COUNT(DISTINCT modelo) AS cantidad_modelos FROM autos GROUP BY marca ORDER BY cantidad_modelos DESC;

-- Equipo 2 — RSGL: Autos entre 15000 y 20000
SELECT marca,modelo,precio FROM autos WHERE precio BETWEEN 15000 AND 20000 ORDER BY precio ASC;

-- Equipo 3: Cantidad de autos vendidos por marca
SELECT a.marca,COUNT(DISTINCT a.id) AS cantidad_autos FROM autos a INNER JOIN simulaciones s ON a.id=s.auto_id GROUP BY a.marca ORDER BY cantidad_autos DESC;

-- Equipo 3: Tres colores más frecuentes
SELECT color,COUNT(*) AS cantidad_autos FROM autos GROUP BY color ORDER BY cantidad_autos DESC,color ASC LIMIT 3;

-- Equipo 3: Compradores que nunca compraron
SELECT u.id,u.usuario,u.nombre,u.apellido FROM usuarios u WHERE u.tipo_usuario='comprador' AND NOT EXISTS (SELECT 1 FROM simulaciones s WHERE s.comprador_id=u.id);

-- Equipo 4: Cantidad de autos en venta
SELECT COUNT(*) AS autos_en_venta FROM autos;

-- Equipo 4: Precio promedio
SELECT ROUND(AVG(precio),2) AS precio_promedio FROM autos;

-- Equipo 4: Cantidad total de autos
SELECT COUNT(*) AS cantidad_total_autos FROM autos;

-- Equipo 5 — Gaga-group: Vista de cinco autos más cotizados
SELECT * FROM vista_top5_autos ORDER BY cantidad_simulaciones DESC,id ASC;

-- Equipo 5 — Gaga-group: Tres compradores que menos gastaron
SELECT u.id,u.nombre,u.apellido,COUNT(*) AS cantidad_simulaciones,SUM(s.precio_auto) AS total_simulado FROM usuarios u INNER JOIN simulaciones s ON u.id=s.comprador_id WHERE u.tipo_usuario='comprador' GROUP BY u.id,u.nombre,u.apellido ORDER BY total_simulado ASC,u.id ASC LIMIT 3;

-- Equipo 5 — Gaga-group: Permiso UPDATE para admin05 desde IP específica
SHOW GRANTS FOR 'admin05'@'192.168.50.35';

-- Equipo 5 — Gaga-group: Autos azules mediante FULLTEXT
SELECT id,marca,modelo,color,precio FROM autos WHERE MATCH(color) AGAINST('azul' IN NATURAL LANGUAGE MODE);
SHOW INDEX FROM autos;

-- Verificación de vistas
SELECT * FROM vista_autos_por_administrador;
SELECT * FROM vista_catalogo_autos;
SELECT * FROM vista_historial_tasas;
SELECT * FROM vista_interes_por_marca;
SELECT * FROM vista_resumen_financiacion;
SELECT * FROM vista_simulaciones_compradores;
SELECT * FROM vista_tasa_vigente;
SELECT * FROM vista_top5_autos;
