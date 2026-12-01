# Automotora-2.0

Aplicación de gestión de automotora desarrollada con PHP puro, MySQLi, HTML, CSS y JavaScript. Usa sesiones, roles, consultas preparadas, `password_hash()`, `password_verify()` y tokens CSRF.

## Requisitos

- PHP 8.1 o superior con las extensiones `mysqli` y `mbstring` activas.
- MariaDB / MySQL.
- Las dependencias (PHPMailer) ya vienen incluidas en la carpeta `vendor/`. Si faltara, ejecutar `composer install` desde la raíz del proyecto.

## Puesta en marcha

1. Importar `database/automotora.sql` en MariaDB/MySQL (el script crea la base `automotora`; ejecutarlo sobre una base vacía).
   Si la base ya existía, ejecutar también `database/migraciones/20261201_agregar_imagen_autos.sql` para habilitar las fotos opcionales de cada vehículo.
2. Copiar `.env.example` a `.env` y completar los datos de la base de datos (`DB_HOST`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`, `DB_PORT`).
3. Desde la raíz del proyecto:

   ```bash
   php -d upload_max_filesize=5M -d post_max_size=6M -S localhost:3000 -t public
   ```

4. Abrir <http://localhost:3000>.

No se debe acceder directamente a archivos de `controllers`, `models` o `views`.

## Usuarios de prueba

| Tipo | Usuario | Contraseña |
|---|---|---|
| Administrador | admin01 ... admin10 | AdminDemo2026! |
| Comprador | comprador01 en adelante | CompraDemo2026! |

El panel del administrador incluye un botón para crear el comprador `Comprador_x_defecto` (contraseña `UsuarioXDefecto123!`).

## Estructura

```
app/          Estado compartido (App.php: claves de sesión) y constantes (config.php)
controllers/  Casos de uso (usuarios, administrador, comprador, perfil, contacto)
models/       Acceso a la base de datos mediante MySQLi
views/        HTML de cada pantalla (administrador, comprador, usuarios, layouts)
public/       Único directorio web: index.php, css/ y js/
database/     Script SQL de estructura y datos de prueba
scripts/      Utilidades de desarrollo
```

## Fotos de vehículos

El administrador puede cargar fotos JPG, PNG o WebP de hasta 5 MB. Se guardan con un nombre aleatorio en `public/uploads/autos/`; asegurate de que el usuario del servidor web pueda escribir en esa carpeta. Para el servidor local, iniciar PHP con `-d upload_max_filesize=5M -d post_max_size=6M` aplica el límite de 5 MB; en producción, configurá los límites equivalentes en PHP-FPM o Apache.

`public/index.php` es el único punto de entrada HTTP. El parámetro `ruta` se valida contra una lista cerrada y las escrituras sólo aceptan POST.

## Rutas

| Ruta | Método | Uso |
| --- | --- | --- |
| `index.php` / `?ruta=inicio` | GET | Inicio de sesión |
| `?ruta=login` / `?ruta=logout` | POST | Autenticación y cierre de sesión |
| `?ruta=admin` / `?ruta=comprador` | GET | Panel según rol |
| `?ruta=autos` | GET | Listado de administración |
| `?ruta=auto-cargar` | GET, POST | Alta de automóviles |
| `?ruta=auto-modificar&id=N` | GET, POST | Edición de automóvil |
| `?ruta=auto-eliminar` | POST | Baja de automóvil (con confirmación en JavaScript) |
| `?ruta=financiacion` | GET, POST | Configuración de la tasa de interés |
| `?ruta=catalogo` | GET | Catálogo del comprador |
| `?ruta=simular-compra&id=N` | GET, POST | Simulación de financiación |
| `?ruta=contacto` | GET | Formulario de contacto posterior a la simulación |
| `?ruta=contacto-enviar` | POST | Validación y envío de la solicitud a Mailtrap |
| `?ruta=perfil` | GET, POST | Perfil y cambio opcional de contraseña |

## Funcionamiento general

- **Administrador:** carga, lista, modifica y elimina vehículos, y configura la tasa de interés mensual de los préstamos.
- **Comprador:** consulta el catálogo, simula la compra (entrega inicial y cantidad de cuotas, con tarjeta hasta 12 cuotas sin interés o préstamo hasta 100 cuotas) y puede contactar a la automotora.
- **Ambos:** pueden modificar su nombre, apellido y contraseña.
- **Restricciones:** sin sesión no se accede a páginas privadas, y cada rol sólo accede a sus propias funciones.

## Arreglos y sesiones

El listado del administrador carga los autos desde la base de datos en un arreglo guardado en `$_SESSION["autos"]` y lo recorre con `foreach`. Cada alta, modificación o baja invalida ese arreglo y se vuelve a sincronizar con la base.

## Requisitos de la letra

- **Sesiones:** `app/App.php` y `controllers/Utilidades.php`.
- **Arreglos:** `$_SESSION["autos"]` en `AdministradorController::listarAutos()`.
- **Ciclos:** `foreach` en las vistas, `while` en `models/Auto.php`, `for` en `cargarAuto.php` y `modificarAuto.php`.
- **Clases y objetos:** `models/` y `controllers/`.
- **Validaciones:** en PHP (controladores) y en HTML5/JavaScript (formularios y `script.js`).

## Configuración de correo de prueba (Mailtrap)

La opción **Contactar al vendedor** aparece después de realizar una simulación. Envía la solicitud a un inbox de Mailtrap Email Testing; es una integración de prueba y no contacta a un vendedor real. Para probarla, completar en `.env` las credenciales SMTP del inbox:

```ini
MAIL_HOST=sandbox.smtp.mailtrap.io
MAIL_PORT=2525
MAIL_USERNAME=usuario_smtp
MAIL_PASSWORD=clave_smtp
MAIL_FROM_ADDRESS=pruebas@automotora.local
MAIL_FROM_NAME="Automotora 2.0"
MAIL_TO_ADDRESS=automotora@prueba.local
```

Sin esas credenciales el resto de la aplicación funciona igual y el formulario de contacto muestra un mensaje de error. No subir `.env` a ningún repositorio.
