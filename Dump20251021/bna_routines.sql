-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: bna
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Temporary view structure for view `v_clientes_antiguedad`
--

DROP TABLE IF EXISTS `v_clientes_antiguedad`;
/*!50001 DROP VIEW IF EXISTS `v_clientes_antiguedad`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_clientes_antiguedad` AS SELECT 
 1 AS `id_cliente`,
 1 AS `cliente`,
 1 AS `producto`,
 1 AS `fecha_alta`,
 1 AS `dias_antiguedad`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_datos_del_cliente`
--

DROP TABLE IF EXISTS `v_datos_del_cliente`;
/*!50001 DROP VIEW IF EXISTS `v_datos_del_cliente`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_datos_del_cliente` AS SELECT 
 1 AS `id_cliente`,
 1 AS `dni`,
 1 AS `cliente`,
 1 AS `email`,
 1 AS `celular`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_cliente_actividad_bcra`
--

DROP TABLE IF EXISTS `v_cliente_actividad_bcra`;
/*!50001 DROP VIEW IF EXISTS `v_cliente_actividad_bcra`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_cliente_actividad_bcra` AS SELECT 
 1 AS `IDcliente`,
 1 AS `Nombre`,
 1 AS `Apellido`,
 1 AS `ActividadCliente`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_productos_del_cliente`
--

DROP TABLE IF EXISTS `v_productos_del_cliente`;
/*!50001 DROP VIEW IF EXISTS `v_productos_del_cliente`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_productos_del_cliente` AS SELECT 
 1 AS `id_cliente`,
 1 AS `cliente`,
 1 AS `producto`,
 1 AS `fecha_alta`,
 1 AS `ubicacion`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_clientes_varios_productos`
--

DROP TABLE IF EXISTS `v_clientes_varios_productos`;
/*!50001 DROP VIEW IF EXISTS `v_clientes_varios_productos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_clientes_varios_productos` AS SELECT 
 1 AS `id_cliente`,
 1 AS `cliente`,
 1 AS `cantidad_productos`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_clientes_antiguedad`
--

/*!50001 DROP VIEW IF EXISTS `v_clientes_antiguedad`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_clientes_antiguedad` AS select `c`.`id_cliente` AS `id_cliente`,concat(`c`.`nombre`,' ',`c`.`apellido`) AS `cliente`,`p`.`nombre` AS `producto`,`cp`.`fecha_alta` AS `fecha_alta`,(to_days(curdate()) - to_days(`cp`.`fecha_alta`)) AS `dias_antiguedad` from ((`clientes_productos` `cp` join `clientes` `c` on((`c`.`id_cliente` = `cp`.`id_cliente`))) join `productos` `p` on((`p`.`id_producto` = `cp`.`id_producto`))) where ((to_days(curdate()) - to_days(`cp`.`fecha_alta`)) > 30) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_datos_del_cliente`
--

/*!50001 DROP VIEW IF EXISTS `v_datos_del_cliente`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_datos_del_cliente` AS select `c`.`id_cliente` AS `id_cliente`,`c`.`dni` AS `dni`,concat(`c`.`nombre`,' ',`c`.`apellido`) AS `cliente`,`c`.`email` AS `email`,`c`.`celular` AS `celular` from `clientes` `c` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_cliente_actividad_bcra`
--

/*!50001 DROP VIEW IF EXISTS `v_cliente_actividad_bcra`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_cliente_actividad_bcra` AS select `c`.`id_cliente` AS `IDcliente`,`c`.`nombre` AS `Nombre`,`c`.`apellido` AS `Apellido`,`a`.`descripcion` AS `ActividadCliente` from ((`clientes` `c` join `actividad` `a` on((`a`.`id_actividad` = `c`.`id_actividad`))) join `bcra` `b` on((`b`.`id_bcra` = `c`.`id_bcra`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_productos_del_cliente`
--

/*!50001 DROP VIEW IF EXISTS `v_productos_del_cliente`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_productos_del_cliente` AS select `c`.`id_cliente` AS `id_cliente`,concat(`c`.`nombre`,' ',`c`.`apellido`) AS `cliente`,`p`.`nombre` AS `producto`,`cp`.`fecha_alta` AS `fecha_alta`,`cp`.`ubicacion` AS `ubicacion` from ((`clientes_productos` `cp` join `clientes` `c` on((`cp`.`id_cliente` = `c`.`id_cliente`))) join `productos` `p` on((`cp`.`id_producto` = `p`.`id_producto`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_clientes_varios_productos`
--

/*!50001 DROP VIEW IF EXISTS `v_clientes_varios_productos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_clientes_varios_productos` AS select `c`.`id_cliente` AS `id_cliente`,concat(`c`.`nombre`,' ',`c`.`apellido`) AS `cliente`,count(`cp`.`id_producto`) AS `cantidad_productos` from (`clientes` `c` join `clientes_productos` `cp` on((`c`.`id_cliente` = `cp`.`id_cliente`))) group by `c`.`id_cliente` having (count(`cp`.`id_producto`) > 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Dumping routines for database 'bna'
--
/*!50003 DROP FUNCTION IF EXISTS `antiguedad_producto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `antiguedad_producto`(p_id_cliente INT, p_id_producto INT) RETURNS int
    DETERMINISTIC
BEGIN
DECLARE dias INT;
SELECT DATEDIFF(curdate(), fecha_alta) INTO dias
FROM clientes_productos
WHERE id_cliente = p_id_cliente AND id_producto = p_id_producto;

RETURN dias;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `cliente_riesgoso` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `cliente_riesgoso`(p_id_cliente INT) RETURNS varchar(100) CHARSET utf8mb4
    DETERMINISTIC
BEGIN
	DECLARE situacion INT;
    
    SELECT id_bcra 
    INTO situacion 
    FROM clientes 
	WHERE id_cliente = p_id_cliente;
    
    IF situacion >= 3 THEN
		RETURN 'Cliente no apto para oferta de productos, situación 3 en adelante.';
    ELSEIF situacion = 2 THEN
		RETURN 'Cliente con situación 2, debera presentar libre deuda.';
	ELSE
		RETURN 'Cliente apto para oferta.';
	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_asignar_producto_cliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_asignar_producto_cliente`(
	IN p_id_cliente INT,
    IN p_id_producto INT
)
BEGIN
	INSERT INTO clientes_productos (id_cliente, id_producto)
    VALUES (p_id_cliente, p_id_producto);
    
    INSERT INTO auditoria (tabla_afectada, accion, id_registro, descripcion)
	VALUES ('clientes_productos', 'ASIGNAR', p_id_cliente,
			CONCAT('Se asignó el producto', p_id_producto, ' al cliente ', p_id_cliente));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_baja_cliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_baja_cliente`(
	IN p_id_cliente INT
)
BEGIN
	DELETE FROM clientes_productos WHERE id_cliente = p_id_cliente;
    
	DELETE FROM clientes WHERE id_cliente = p_id_cliente;
    
    INSERT INTO auditoria (tabla_afectada, accion, id_registro, descripcion)
    VALUES ('clientes', 'DELETE', p_id_cliente, CONCAT('Cliente dado de baja: p_id_cliente'));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-21 21:29:30
