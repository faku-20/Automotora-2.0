# Automotora-2.0

Aplicación de gestión de automotora desarrollada con PHP puro, MySQLi, HTML y JavaScript. Usa sesiones, roles, consultas preparadas, `password_hash()`, `password_verify()` y tokens CSRF.

## Ejecución

Mantener el archivo `.env` existente con la configuración local de MariaDB y ejecutar desde la raíz del proyecto:

​```bash
php -S localhost:3000 -t public
​```

Abrir <http://localhost:3000>. No se debe acceder directamente a archivos de `controllers`, `models` o `views`.

## Estructura

```
public/       Único directorio web: index.php, css/ y js/
controllers/  Router y casos de uso (usuarios, administrador, comprador y perfil)
models/       Acceso a MariaDB mediante MySQLi
views/        HTML de cada pantalla
database/     Script de estructura/datos de referencia
scripts/      Utilidades de desarrollo
app/          Estado compartido de la aplicación (sesión y sus claves)
```

`public/index.php` es el único punto de entrada HTTP. El parámetro `ruta` se valida contra una lista cerrada; las escrituras sólo aceptan POST.

## Rutas

| Ruta | Método | Uso |
| --- | --- | --- |
| `index.php` / `?ruta=inicio` | GET | Inicio de sesión |
| `?ruta=login` / `?ruta=logout` | POST | Autenticación y cierre de sesión |
| `?ruta=admin` / `?ruta=comprador` | GET | Panel según rol |
| `?ruta=autos` | GET | Listado de administración |
| `?ruta=auto-cargar` | GET, POST | Alta de automóviles |
| `?ruta=auto-modificar&id=N` | GET, POST | Edición de automóvil |
| `?ruta=auto-eliminar` | POST | Baja de automóvil |
| `?ruta=financiacion` | GET, POST | Configuración de tasa |
| `?ruta=catalogo` | GET | Catálogo del comprador |
| `?ruta=simular-compra&id=N` | GET, POST | Simulación de financiación |
| `?ruta=contacto` | GET | Formulario de contacto posterior a la simulación |
| `?ruta=contacto-enviar` | POST | Validación y envío de la solicitud a Mailtrap |
| `?ruta=perfil` | GET, POST | Perfil y cambio opcional de contraseña |

El listado de administración sincroniza `$_SESSION["autos"]` desde MariaDB y la vista lo recorre con `foreach`.

## Configuración de correo de prueba (Mailtrap)

La opción **Contactar al vendedor** aparece después de realizar una simulación de compra. El formulario se abre en una nueva pantalla del sistema y envía la solicitud a un inbox de Mailtrap Email Testing. Es una integración ficticia: no se envía correo a un vendedor real.

1. Las dependencias (PHPMailer) ya vienen incluidas en la carpeta `vendor/`.
   Si faltara, ejecutar `composer install` desde la raíz del proyecto.

2. Crear el archivo `.env` a partir de `.env.example` y completar los datos de la base de datos y las credenciales SMTP del inbox de Mailtrap:

   ```ini
   MAIL_HOST=sandbox.smtp.mailtrap.io
   MAIL_PORT=2525
   MAIL_USERNAME=usuario_smtp
   MAIL_PASSWORD=clave_smtp
   MAIL_FROM_ADDRESS=pruebas@automotora.local
   MAIL_FROM_NAME="Automotora 2.0"
   MAIL_TO_ADDRESS=automotora@prueba.local
   ```

3. No subir `.env` a ningún repositorio. `.env.example` contiene únicamente
   nombres de variables y valores de ejemplo.

## Puesta en marcha

1. Importar `database/automotora.sql` en MariaDB/MySQL.
2. Copiar `.env.example` a `.env` y completar los datos de la base
   (y las credenciales SMTP de Mailtrap si se quiere probar el contacto).
3. Desde la raíz del proyecto: `php -S localhost:3000 -t public`
4. Abrir http://localhost:3000/index.php

## Usuarios de prueba

| Tipo | Usuario | Contraseña |
|---|---|---|
| Administrador | admin01 ... admin10 | AdminDemo2026! |
| Comprador | comprador01 ... | CompraDemo2026! |

## Arreglos y sesiones

El listado del administrador carga los autos desde la base de datos en un
arreglo guardado en `$_SESSION["autos"]` y lo recorre con `foreach`.

## Requisitos de la letra

- **Sesiones:** `app/App.php` y `controllers/Utilidades.php`.
- **Arreglos:** `$_SESSION["autos"]` en `AdministradorController::listarAutos()`.
- **Ciclos:** `foreach` en las vistas, `while` en `models/Auto.php`, `for` en `cargarAuto.php` y `modificarAuto.php`.
- **Clases y objetos:** `models/` y `controllers/`.
- **Validaciones:** en PHP (controladores) y en HTML5/JS (formularios y `script.js`).