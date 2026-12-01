<?php

require_once __DIR__ . "/Utilidades.php";
require_once __DIR__ . "/../models/Auto.php";
require_once __DIR__ . "/../models/Financiacion.php";

class CompradorController
{
    public function panel(): void
    {
        requiereRol("comprador");
        $csrfLogout = tokenCsrf("csrf_logout");
        $auto = new Auto();
        $autos = $auto->listarAutos();
        usort($autos, static fn(array $a, array $b): int => (int) $b["anio"] <=> (int) $a["anio"]);
        $totalVehiculos = count($autos);
        $vehiculoDestacado = $autos[0] ?? null;
        require __DIR__ . "/../views/comprador/principal.php";
    }

    public function catalogo(): void
    {
        requiereRol("comprador");
        $csrfLogout = tokenCsrf("csrf_logout");
        $auto = new Auto();
        $autos = $auto->listarAutos();

        $busqueda = $_GET["q"] ?? "";
        $marcaSeleccionada = $_GET["marca"] ?? "";
        $anioMinimo = $_GET["anio_min"] ?? "";
        $orden = $_GET["orden"] ?? "recientes";

        $busqueda = is_string($busqueda) ? trim($busqueda) : "";
        $marcaSeleccionada = is_string($marcaSeleccionada) ? trim($marcaSeleccionada) : "";
        $anioMinimo = is_string($anioMinimo) && ctype_digit($anioMinimo) ? (int) $anioMinimo : 0;
        $ordenesPermitidos = ["recientes", "precio_asc", "precio_desc", "kilometros_asc"];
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
        require __DIR__ . "/../views/comprador/listarAutos.php";
    }

    public function simularCompra(): void
    {
        requiereRol("comprador");
        $csrfLogout = tokenCsrf("csrf_logout");
        $id = idPositivo($_GET["id"] ?? null);
        if ($id === null) {
            redirigir("catalogo");
        }

        $auto = new Auto();
        $vehiculo = $auto->buscarAutoXID($id);
        if (!$vehiculo) {
            http_response_code(404);
            exit("El automóvil seleccionado no existe.");
        }

        $financiacion = new Financiacion();
        $tasaMensual = $financiacion->obtenerTasa();
        if ($tasaMensual === null) {
            http_response_code(500);
            exit("No se pudo obtener la configuración de financiación.");
        }

        $precio = (float) $vehiculo["precio"];

        $formularios = App::obtener(App::FORMULARIOS_SIMULACION, []);
        $simulaciones = App::obtener(App::SIMULACION_CONTACTO, []);

        $formularioRecibido = $_POST["formulario_id"] ?? "";

        $condiciones = null;

        if (
            is_string($formularioRecibido)
            && isset($formularios[$formularioRecibido])
        ) {
            $condiciones = $formularios[$formularioRecibido];
        }

        $formularioId = bin2hex(random_bytes(16));

        $error = "";
        $simulacionRealizada = false;
        $metodoPago = $_POST["metodo_pago"] ?? "tarjeta";
        $entregaIngresada = $_POST["entrega"] ?? "";
        $cuotasIngresadas = $_POST["cuotas"] ?? "";
        $entrega = 0.0;
        $cuotas = 0;
        $saldo = 0.0;
        $valorCuota = 0.0;
        $totalFinanciado = 0.0;
        $totalIntereses = 0.0;
        $totalCompra = 0.0;
        $csrfToken = tokenCsrf("csrf_simulacion");

        if ($_SERVER["REQUEST_METHOD"] === "POST") {
            if (!csrfValido("csrf_simulacion", $_POST["csrf_token"] ?? null)) {
                $error = "Solicitud no válida.";
            } elseif (
                $condiciones === null
                || $condiciones["auto_id"] !== $id
            ) {
                $error = "La simulación venció o no es válida. Revisá las condiciones y volvé a intentarlo.";

            } elseif ($condiciones["precio"] !== $precio) {
                $error = "El precio del vehículo ha cambiado. Revisá las condiciones actualizadas antes de continuar.";

            } elseif (
                $metodoPago === "prestamo"
                && $condiciones["tasa"] !== $tasaMensual
            ) {
                $error = "La tasa de financiación ha cambiado. Revisá la nueva tasa antes de continuar.";

            } elseif (!is_string($metodoPago) || !in_array($metodoPago, ["tarjeta", "prestamo"], true)) {
                $error = "Seleccioná un método de pago válido.";
            } elseif (
                !is_scalar($entregaIngresada) || !is_numeric($entregaIngresada)
                || !is_finite((float) $entregaIngresada) || (float) $entregaIngresada < 0
                || (float) $entregaIngresada > $precio
            ) {
                $error = "Ingresá una entrega inicial válida.";
            } elseif (
                !is_scalar($cuotasIngresadas) || !ctype_digit((string) $cuotasIngresadas)
                || (int) $cuotasIngresadas < 1 || (int) $cuotasIngresadas > ($metodoPago === "tarjeta" ? CUOTAS_MAX_TARJETA : CUOTAS_MAX_PRESTAMO)
            ) {
                $error = "La cantidad de cuotas no es válida para el método seleccionado.";
            } else {
                $entrega = (float) $entregaIngresada;
                $cuotas = (int) $cuotasIngresadas;
                $saldo = $precio - $entrega;

                if ($metodoPago === "tarjeta") {
                    // Tarjeta: hasta 12 cuotas sin intereses.
                    $valorCuota = $saldo / $cuotas;
                } else {
                    // Préstamo: sistema de amortización francés.
                    $tasa = $tasaMensual / 100;
                    $valorCuota = $tasa == 0
                        ? $saldo / $cuotas
                        : ($saldo * $tasa) / (1 - pow(1 + $tasa, -$cuotas));
                }

                $totalFinanciado = $valorCuota * $cuotas;
                $totalIntereses = max(0, $totalFinanciado - $saldo);
                $totalCompra = $entrega + $totalFinanciado;
                $simulacionRealizada = true;

                // Guardamos en sesión los datos de esta simulación para usarlos
                // al abrir el formulario de contacto, sin confiar en datos del navegador.
                $simulaciones[$formularioId] = [
                    "auto" => [
                        "id" => (int) $vehiculo["id"],
                        "marca" => (string) $vehiculo["marca"],
                        "modelo" => (string) $vehiculo["modelo"],
                        "anio" => (int) $vehiculo["anio"],
                        "precio" => $precio,
                    "imagen_url" => isset($vehiculo["imagen_url"]) ? (string) $vehiculo["imagen_url"] : "",
                    ],
                    "metodo_pago" => $metodoPago,
                    "entrega" => $entrega,
                    "cuotas" => $cuotas,
                    "saldo" => $saldo,
                    "valor_cuota" => $valorCuota,
                    "total_intereses" => $totalIntereses,
                    "total_compra" => $totalCompra,
                ];

                // Conservar las últimas 20 simulaciones realizadas.
                $simulaciones = array_slice($simulaciones, -20, null, true);

                App::guardar(App::SIMULACION_CONTACTO, $simulaciones);
            }
        }
        $formularios[$formularioId] = [
            "auto_id" => $id,
            "precio" => $precio,
            "tasa" => $tasaMensual,
        ];

        // Conservar únicamente los últimos 20 formularios.
        $formularios = array_slice($formularios, -20, null, true);

        App::guardar(App::FORMULARIOS_SIMULACION, $formularios);

        require __DIR__ . "/../views/comprador/simularCompra.php";
    }
}
