# Automotora 2.0 — Consultas SQL

Ejecutar sobre la base `automotora` previamente instalada. Las consignas sobre ventas o gastos se adaptan a simulaciones de compra, ya que el sistema no registra ventas efectivas.

```sql
USE automotora;
```

## Consultas propias

### 1. Compradores con más de tres simulaciones

```sql
SELECT u.id,u.nombre,u.apellido,COUNT(*) AS cantidad_simulaciones FROM usuarios u INNER JOIN simulaciones s ON u.id=s.comprador_id WHERE u.tipo_usuario='comprador' GROUP BY u.id,u.nombre,u.apellido HAVING COUNT(*)>3 ORDER BY cantidad_simulaciones DESC;
```

**Resultado:** 20 compradores, 6 simulaciones cada uno.

### 2. Interés comercial por marca

```sql
SELECT a.marca,COUNT(*) AS cantidad_simulaciones,AVG(s.precio_auto) AS precio_promedio,SUM(s.precio_auto) AS importe_total FROM autos a INNER JOIN simulaciones s ON a.id=s.auto_id GROUP BY a.marca HAVING COUNT(*)>5 ORDER BY cantidad_simulaciones DESC;
```

**Resultado:** 15 marcas; Chevrolet 12 simulaciones; Toyota 359489 de importe simulado.

### 3. Configuraciones con más de diez simulaciones

```sql
SELECT c.id,c.tasa_interes_mensual,COUNT(*) AS cantidad_simulaciones,SUM(s.precio_auto-s.entrega_inicial) AS capital_total FROM configuracion_financiacion c INNER JOIN simulaciones s ON c.id=s.configuracion_id WHERE s.metodo_pago='automotora' GROUP BY c.id,c.tasa_interes_mensual HAVING COUNT(*)>10 ORDER BY capital_total DESC;
```

**Resultado:** 5 configuraciones, 18 simulaciones cada una. Tasa 1,75%: capital 474081,20.

## Equipo 1

### 1. Autos desde 2020 con menos de 50000 km

```sql
SELECT marca,modelo,anio,precio FROM autos WHERE anio>=2020 AND kilometros<50000 ORDER BY precio ASC;
```

**Resultado:** 89 filas.

### 2. Marcas con más de un auto

```sql
SELECT marca,COUNT(*) AS cantidad_autos,AVG(precio) AS precio_promedio,MAX(precio) AS precio_maximo FROM autos GROUP BY marca HAVING COUNT(*)>1 ORDER BY precio_promedio DESC;
```

**Resultado:** 15 marcas; Ford mayor promedio.

### 3. Autos por encima del promedio

```sql
SELECT marca,modelo,precio,precio-(SELECT AVG(precio) FROM autos) AS diferencia FROM autos WHERE precio>(SELECT AVG(precio) FROM autos) ORDER BY diferencia DESC;
```

**Resultado:** 67 filas.

## Equipo 2 — RSGL

### 1. Simulaciones de un cliente y vista

```sql
SELECT u.usuario,u.nombre,u.apellido,a.marca,a.modelo,s.metodo_pago,s.precio_auto,s.entrega_inicial,s.cantidad_cuotas,s.fecha_simulacion FROM usuarios u INNER JOIN simulaciones s ON u.id=s.comprador_id INNER JOIN autos a ON s.auto_id=a.id WHERE u.usuario='comprador01';
SELECT * FROM vista_simulaciones_compradores WHERE usuario='comprador01';
```

**Resultado:** 6 filas en ambas consultas. La definición CREATE VIEW está en el SQL de instalación.

### 2. Cantidad de modelos por marca

```sql
SELECT marca,COUNT(DISTINCT modelo) AS cantidad_modelos FROM autos GROUP BY marca ORDER BY cantidad_modelos DESC;
```

**Resultado:** 15 marcas; Chevrolet y Toyota con 5 modelos.

### 3. Autos entre 15000 y 20000

```sql
SELECT marca,modelo,precio FROM autos WHERE precio BETWEEN 15000 AND 20000 ORDER BY precio ASC;
```

**Resultado:** 33 filas.

## Equipo 3

### 1. Cantidad de autos vendidos por marca (autos con simulaciones)

```sql
SELECT a.marca,COUNT(DISTINCT a.id) AS cantidad_autos FROM autos a INNER JOIN simulaciones s ON a.id=s.auto_id GROUP BY a.marca ORDER BY cantidad_autos DESC;
```

**Resultado:** 15 marcas; 50 autos distintos.

### 2. Tres colores más frecuentes

```sql
SELECT color,COUNT(*) AS cantidad_autos FROM autos GROUP BY color ORDER BY cantidad_autos DESC,color ASC LIMIT 3;
```

**Resultado:** Blanco 24; Negro 23; Gris 22.

### 3. Compradores que nunca compraron (sin simulaciones)

```sql
SELECT u.id,u.usuario,u.nombre,u.apellido FROM usuarios u WHERE u.tipo_usuario='comprador' AND NOT EXISTS (SELECT 1 FROM simulaciones s WHERE s.comprador_id=u.id);
```

**Resultado:** 100 compradores.

## Equipo 4

### 1. Cantidad de autos en venta

```sql
SELECT COUNT(*) AS autos_en_venta FROM autos;
```

**Resultado:** 150.

### 2. Precio promedio

```sql
SELECT ROUND(AVG(precio),2) AS precio_promedio FROM autos;
```

**Resultado:** 22736,39.

### 3. Cantidad total de autos

```sql
SELECT COUNT(*) AS cantidad_total_autos FROM autos;
```

**Resultado:** 150.

## Equipo 5 — Gaga-group

### 1. Vista de cinco autos más cotizados

```sql
SELECT * FROM vista_top5_autos ORDER BY cantidad_simulaciones DESC,id ASC;
```

**Resultado:** 5 autos: IDs 3, 5, 7, 9, 11; 3 simulaciones cada uno. Verificada también como administrador. CREATE VIEW y GRANT incluidos en el SQL de instalación.

### 2. Tres compradores que menos gastaron (menor importe simulado)

```sql
SELECT u.id,u.nombre,u.apellido,COUNT(*) AS cantidad_simulaciones,SUM(s.precio_auto) AS total_simulado FROM usuarios u INNER JOIN simulaciones s ON u.id=s.comprador_id WHERE u.tipo_usuario='comprador' GROUP BY u.id,u.nombre,u.apellido ORDER BY total_simulado ASC,u.id ASC LIMIT 3;
```

**Resultado:** Nereo Luna 141650; Pablo Farias 153670; Florencia Martinez 157005.

### 3. Permiso UPDATE para admin05 desde IP específica

```sql
-- Cuenta creada en el script de instalación.
GRANT UPDATE ON automotora.usuarios TO 'admin05'@'192.168.50.35';
SHOW GRANTS FOR 'admin05'@'192.168.50.35';
```

**Resultado:** GRANT UPDATE ON automotora.usuarios confirmado. Conexión remota no probada.

### 4. Autos azules mediante FULLTEXT

```sql
SELECT id,marca,modelo,color,precio FROM autos WHERE MATCH(color) AGAINST('azul' IN NATURAL LANGUAGE MODE);
SHOW INDEX FROM autos;
```

**Resultado:** 23 autos; ft_autos_color confirmado. Índice creado en el DDL de instalación.
