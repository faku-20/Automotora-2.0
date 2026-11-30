# Automotora 2.0 — Pasaje a tablas

## Esquema relacional

USUARIOS (<u>id</u>, usuario, password, nombre, apellido, tipo_usuario)

AUTOS (<u>id</u>, administrador_id, marca, modelo, anio, color, kilometros, precio)

CONFIGURACION_FINANCIACION (<u>id</u>, administrador_id, tasa_interes_mensual, fecha_actualizacion)

SIMULACIONES (<u>auto_id</u>, <u>numero_simulacion</u>, comprador_id, configuracion_id, metodo_pago, precio_auto, entrega_inicial, cantidad_cuotas, fecha_simulacion)

Los atributos subrayados forman la clave primaria. En SIMULACIONES la clave es compuesta.

## Restricciones de integridad referencial (RIR)

- AUTOS(administrador_id) → USUARIOS(id)
- CONFIGURACION_FINANCIACION(administrador_id) → USUARIOS(id)
- SIMULACIONES(auto_id) → AUTOS(id) — ON DELETE CASCADE
- SIMULACIONES(comprador_id) → USUARIOS(id)
- SIMULACIONES(configuracion_id) → CONFIGURACION_FINANCIACION(id)

Las demás referencias utilizan RESTRICT. Solo configuracion_id admite NULL.

## Restricciones no estructurales (RNE)

- El usuario es único y sus datos obligatorios no pueden estar vacíos.
- Los precios son positivos, el kilometraje no es negativo y el año está entre 1886 y 2026.
- La tasa mensual está entre 0 y 100 %.
- La entrega inicial está entre cero y el precio histórico del auto.
- Tarjeta: 1 a 12 cuotas, sin configuración financiera. Automotora: 1 a 100 cuotas, con configuración financiera.
- Los administradores gestionan autos y tasas; los compradores realizan simulaciones. La aplicación debe controlar los roles y preservar los valores históricos.

## Normalización

**1FN:** todos los atributos son atómicos y no existen grupos repetitivos.

**2FN:** los atributos no clave dependen de la clave completa. El precio histórico pertenece a cada simulación, no únicamente al auto.

**3FN:** USUARIOS, AUTOS y CONFIGURACION_FINANCIACION no presentan dependencias transitivas bajo las reglas identificadas. SIMULACIONES conserva una redundancia controlada: la presencia o ausencia de configuracion_id determina metodo_pago, mediante CHECK. Por ello no se afirma 3FN estricta para esta última relación sin salvedad.
