<?php

require_once __DIR__ . "/Utilidades.php";
require_once __DIR__ . "/../models/Auto.php";
require_once __DIR__ . "/../models/Financiacion.php";
require_once __DIR__ . "/../models/Usuario.php";

class AdministradorController
{
    public function panel(): void
    {
        requiereRol("administrador");

        $csrfLogout = tokenCsrf("csrf_logout");
        $csrfUsuarioDefecto = tokenCsrf("csrf_usuario_defecto");

        $mensaje = App::obtener(App::MENSAJE, "");
        App::eliminar(App::MENSAJE);

        $auto = new Auto();
        $autos = $auto->listarAutos();
        $totalVehiculos = count($autos);
        $valorInventario = array_reduce($autos, static fn(float $total, array $vehiculo): float => $total + (float) $vehiculo["precio"], 0.0);
        $financiacion = new Financiacion();
        $tasaMensual = $financiacion->obtenerTasa();

        require __DIR__ . "/../views/administrador/principal.php";
    }

    public function listarAutos(): void
    {
        requiereRol("administrador");
        $csrfLogout = tokenCsrf("csrf_logout");
        $auto = new Auto();

        // App conserva la colección utilizada por el foreach de la vista
        // y se sincroniza con MariaDB cada vez que se abre el listado.
        $autos = $auto->listarAutos();
        $totalAutos = count($autos);
        $busqueda = $_GET["q"] ?? "";
        $marcaSeleccionada = $_GET["marca"] ?? "";
        $anioMinimo = $_GET["anio_min"] ?? "";
        $orden = $_GET["orden"] ?? "recientes";

        $busqueda = is_string($busqueda) ? trim($busqueda) : "";
        $marcaSeleccionada = is_string($marcaSeleccionada) ? trim($marcaSeleccionada) : "";
        $anioMinimo = is_string($anioMinimo) && ctype_digit($anioMinimo) ? (int) $anioMinimo : 0;
        $ordenesPermitidos = ["recientes", "marca_asc", "precio_asc", "precio_desc", "kilometros_asc"];
        $orden = is_string($orden) && in_array($orden, $ordenesPermitidos, true) ? $orden : "recientes";

        $marcas = array_values(array_unique(array_map(static fn(array $vehiculo): string => (string) $vehiculo["marca"], $autos)));
        natcasesort($marcas);
        $marcas = array_values($marcas);

        $autos = array_values(array_filter($autos, static function (array $vehiculo) use ($busqueda, $marcaSeleccionada, $anioMinimo): bool {
            $texto = strtolower((string) $vehiculo["marca"] . " " . (string) $vehiculo["modelo"] . " " . (string) $vehiculo["color"]);
            return ($busqueda === "" || str_contains($texto, strtolower($busqueda)))
                && ($marcaSeleccionada === "" || (string) $vehiculo["marca"] === $marcaSeleccionada)
                && ($anioMinimo === 0 || (int) $vehiculo["anio"] >= $anioMinimo);
        }));

        usort($autos, static function (array $a, array $b) use ($orden): int {
            return match ($orden) {
                "marca_asc" => strcasecmp((string) $a["marca"], (string) $b["marca"]) ?: strcasecmp((string) $a["modelo"], (string) $b["modelo"]),
                "precio_asc" => (float) $a["precio"] <=> (float) $b["precio"],
                "precio_desc" => (float) $b["precio"] <=> (float) $a["precio"],
                "kilometros_asc" => (int) $a["kilometros"] <=> (int) $b["kilometros"],
                default => (int) $b["anio"] <=> (int) $a["anio"],
            };
        });

        $filtros = [
            "q" => $busqueda,
            "marca" => $marcaSeleccionada,
            "anio_min" => $anioMinimo,
            "orden" => $orden,
        ];
        App::guardar(App::AUTOS, $autos);
        $csrfToken = tokenCsrf("csrf_autos");
        $mensaje = App::obtener(App::MENSAJE, "");
        App::eliminar(App::MENSAJE);

        require __DIR__ . "/../views/administrador/listarAutos.php";
    }

    public function cargarAuto(): void
    {
        requiereRol("administrador");
        $csrfLogout = tokenCsrf("csrf_logout");
        $auto = new Auto();
        $imagenesDisponibles = $auto->soportaImagenes();
        $error = "";
        $csrfToken = tokenCsrf("csrf_autos");
        $administrador_id = App::obtener(App::USUARIO_ID);

        if ($_SERVER["REQUEST_METHOD"] === "POST") {
            if (!csrfValido("csrf_autos", $_POST["csrf_token"] ?? null)) {
                $error = "Solicitud no válida.";
            } else {
                $datos = $this->validarDatosAuto($_POST);
                if (is_string($datos)) {
                    $error = $datos;
                } else {
                    $imagen = $imagenesDisponibles
                        ? $this->procesarImagenAuto($_FILES["imagen"] ?? null, null, false)
                        : ["ruta" => null, "nuevoArchivo" => null, "error" => null];

                    if ($imagen["error"] !== null) {
                        $error = $imagen["error"];
                    } else {
                        $datosConImagen = [...$datos, $imagen["ruta"]];
                        if ($auto->cargarAuto($administrador_id, ...$datosConImagen)) {
                        App::eliminar(App::AUTOS);
                        App::guardar(App::MENSAJE, "El automóvil fue cargado correctamente.");
                        redirigir("autos");
                        }
                        $this->eliminarArchivoImagen($imagen["ruta"]);
                        $error = "No se pudo cargar el automóvil.";
                    }
                }
            }
        }

        require __DIR__ . "/../views/administrador/cargarAuto.php";
    }

    public function modificarAuto(): void
    {
        requiereRol("administrador");
        $csrfLogout = tokenCsrf("csrf_logout");
        $id = idPositivo($_GET["id"] ?? null);
        if ($id === null) {
            http_response_code(400);
            exit("El id del auto es inválido.");
        }

        $auto = new Auto();
        $imagenesDisponibles = $auto->soportaImagenes();
        $datos = $auto->buscarAutoXID($id);
        if (!$datos) {
            http_response_code(404);
            exit("El auto no existe.");
        }

        $error = "";
        $csrfToken = tokenCsrf("csrf_autos");
        if ($_SERVER["REQUEST_METHOD"] === "POST") {
            if (!csrfValido("csrf_autos", $_POST["csrf_token"] ?? null)) {
                $error = "Solicitud no válida.";
            } else {
                $nuevosDatos = $this->validarDatosAuto($_POST);
                if (is_string($nuevosDatos)) {
                    $error = $nuevosDatos;
                } else {
                    $eliminarImagen = ($_POST["eliminar_imagen"] ?? "") === "1";
                    $imagen = $imagenesDisponibles
                        ? $this->procesarImagenAuto($_FILES["imagen"] ?? null, $datos["imagen_url"] ?? null, $eliminarImagen)
                        : ["ruta" => null, "nuevoArchivo" => null, "error" => null];

                    if ($imagen["error"] !== null) {
                        $error = $imagen["error"];
                    } else {
                        $datosConImagen = [...$nuevosDatos, $imagen["ruta"]];
                        if ($auto->modificarAuto($id, ...$datosConImagen)) {
                        if ($imagen["ruta"] !== ($datos["imagen_url"] ?? null)) {
                            $this->eliminarArchivoImagen($datos["imagen_url"] ?? null);
                        }
                        App::eliminar(App::AUTOS);
                        App::guardar(App::MENSAJE, "El automóvil fue modificado correctamente.");
                        redirigir("autos");
                        }
                        $this->eliminarArchivoImagen($imagen["nuevoArchivo"] !== null ? $imagen["ruta"] : null);
                        $error = "No se pudo modificar el automóvil.";
                    }
                }
            }
        }

        require __DIR__ . "/../views/administrador/modificarAuto.php";
    }

    public function eliminarAuto(): void
    {
        requiereRol("administrador");
        if ($_SERVER["REQUEST_METHOD"] !== "POST") {
            http_response_code(405);
            exit("Método no permitido.");
        }
        if (!csrfValido("csrf_autos", $_POST["csrf_token"] ?? null)) {
            http_response_code(403);
            exit("Solicitud no válida.");
        }

        $id = idPositivo($_POST["id"] ?? null);
        if ($id === null) {
            http_response_code(400);
            exit("El id del auto es inválido.");
        }

        $auto = new Auto();
        $datos = $auto->buscarAutoXID($id);
        if (!$datos) {
            http_response_code(404);
            exit("El auto no existe.");
        }
        if (!$auto->eliminarAuto($id)) {
            http_response_code(500);
            exit("No se pudo eliminar el auto.");
        }

        $this->eliminarArchivoImagen($datos["imagen_url"] ?? null);

        App::eliminar(App::AUTOS);
        App::guardar(App::MENSAJE, "El automóvil fue eliminado correctamente.");
        redirigir("autos");
    }

    public function configurarFinanciacion(): void
    {
        requiereRol("administrador");
        $csrfLogout = tokenCsrf("csrf_logout");
        $financiacion = new Financiacion();
        $mensaje = "";
        $error = "";
        $csrfToken = tokenCsrf("csrf_financiacion");
        $administrador_id = App::obtener(App::USUARIO_ID);
        if ($_SERVER["REQUEST_METHOD"] === "POST") {
            $tasa = $_POST["tasa"] ?? null;
            if (!csrfValido("csrf_financiacion", $_POST["csrf_token"] ?? null)) {
                $error = "Solicitud no válida.";
            } elseif (
                !is_string($tasa) || !is_numeric($tasa) || !is_finite((float) $tasa)
                || (float) $tasa < 0 || (float) $tasa > 100
            ) {
                $error = "Ingresá una tasa entre 0 y 100.";
            } elseif ($financiacion->modificarTasa($administrador_id, (float) $tasa)) {
                $mensaje = "Tasa actualizada correctamente.";
            } else {
                $error = "No se pudo actualizar la tasa.";
            }
        }

        $tasaActual = $financiacion->obtenerTasa();
        require __DIR__ . "/../views/administrador/configurarFinanciacion.php";
    }

    /** @return array{string,string,int,string,int,float}|string */
    private function validarDatosAuto(array $entrada): array|string
    {
        $campos = ["marca", "modelo", "anio", "color", "kilometros", "precio"];
        foreach ($campos as $campo) {
            if (!isset($entrada[$campo]) || !is_string($entrada[$campo])) {
                return "Datos inválidos en el campo: " . $campo . ".";
            }
        }

        $marca = trim($entrada["marca"]);
        $modelo = trim($entrada["modelo"]);
        $anio = trim($entrada["anio"]);
        $color = trim($entrada["color"]);
        $kilometros = trim($entrada["kilometros"]);
        $precio = trim($entrada["precio"]);
        $anioActual = (int) date("Y");

        if ($marca === "" || $modelo === "" || $anio === "" || $color === "" || $kilometros === "" || $precio === "") {
            return "Todos los campos son obligatorios.";
        }
        if (filter_var($anio, FILTER_VALIDATE_INT) === false || (int) $anio < ANIO_MINIMO_AUTO || (int) $anio > $anioActual) {
            return "El año debe estar entre " . ANIO_MINIMO_AUTO . " y " . $anioActual . ".";
        }
        if (filter_var($kilometros, FILTER_VALIDATE_INT) === false || (int) $kilometros < 0) {
            return "Los kilómetros deben ser un entero mayor o igual a cero.";
        }
        if (!is_numeric($precio) || !is_finite((float) $precio) || (float) $precio <= 0) {
            return "El precio debe ser un número mayor a cero.";
        }
        return [$marca, $modelo, (int) $anio, $color, (int) $kilometros, (float) $precio];
    }

    /** @return array{ruta:?string,nuevoArchivo:?string,error:?string} */
    private function procesarImagenAuto(mixed $archivo, ?string $imagenActual, bool $eliminarImagen): array
    {
        $respuesta = ["ruta" => $eliminarImagen ? null : $imagenActual, "nuevoArchivo" => null, "error" => null];
        if ($archivo === null) {
            return $respuesta;
        }
        if (!is_array($archivo) || !isset($archivo["error"], $archivo["tmp_name"], $archivo["size"])) {
            $respuesta["error"] = "No se pudo leer la foto seleccionada.";
            return $respuesta;
        }
        if ($archivo["error"] === UPLOAD_ERR_NO_FILE) {
            return $respuesta;
        }
        if ($archivo["error"] !== UPLOAD_ERR_OK) {
            $respuesta["error"] = match ($archivo["error"]) {
                UPLOAD_ERR_INI_SIZE, UPLOAD_ERR_FORM_SIZE => "La foto supera el límite de subida del servidor (" . ini_get("upload_max_filesize") . ").",
                UPLOAD_ERR_PARTIAL => "La foto se subió de forma incompleta. Probá nuevamente.",
                UPLOAD_ERR_NO_TMP_DIR => "El servidor no tiene un directorio temporal para procesar la foto.",
                UPLOAD_ERR_CANT_WRITE => "El servidor no pudo guardar temporalmente la foto.",
                default => "No se pudo subir la foto. Probá con otro archivo.",
            };
            return $respuesta;
        }
        if (!is_int($archivo["size"]) || $archivo["size"] < 1 || $archivo["size"] > 5 * 1024 * 1024) {
            $respuesta["error"] = "La foto debe pesar como máximo 5 MB.";
            return $respuesta;
        }
        if (!is_string($archivo["tmp_name"]) || !is_uploaded_file($archivo["tmp_name"])) {
            $respuesta["error"] = "El archivo de la foto no es válido.";
            return $respuesta;
        }

        $mime = (new finfo(FILEINFO_MIME_TYPE))->file($archivo["tmp_name"]);
        $extensiones = ["image/jpeg" => "jpg", "image/png" => "png", "image/webp" => "webp"];
        if (!is_string($mime) || !isset($extensiones[$mime])) {
            $respuesta["error"] = "La foto debe estar en formato JPG, PNG o WebP.";
            return $respuesta;
        }

        $directorio = dirname(__DIR__) . "/public/uploads/autos";
        if (!is_dir($directorio) && !mkdir($directorio, 0755, true) && !is_dir($directorio)) {
            $respuesta["error"] = "No se pudo preparar el directorio de fotos.";
            return $respuesta;
        }

        $nombre = bin2hex(random_bytes(16)) . "." . $extensiones[$mime];
        $destino = $directorio . "/" . $nombre;
        if (!move_uploaded_file($archivo["tmp_name"], $destino)) {
            $respuesta["error"] = "No se pudo guardar la foto.";
            return $respuesta;
        }

        $respuesta["ruta"] = "uploads/autos/" . $nombre;
        $respuesta["nuevoArchivo"] = $destino;
        return $respuesta;
    }

    private function eliminarArchivoImagen(?string $ruta): void
    {
        if (!is_string($ruta) || !str_starts_with($ruta, "uploads/autos/")) {
            return;
        }
        $archivo = dirname(__DIR__) . "/public/uploads/autos/" . basename($ruta);
        if (is_file($archivo)) {
            unlink($archivo);
        }
    }

    public function cargarUsuarioXDefecto(): void
    {
        requiereRol("administrador");
        $usuario = new Usuario();
        $mensaje = $usuario->crearUserXDefecto();
        App::guardar(App::MENSAJE, $mensaje);
        redirigir("admin");
    }
}
