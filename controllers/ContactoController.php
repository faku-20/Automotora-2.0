<?php

require_once __DIR__ . "/Utilidades.php";
require_once __DIR__ . "/../models/Contacto.php";
require_once __DIR__ . "/../models/Usuario.php";

class ContactoController
{
    public function formulario(): void
    {
        requiereRol("comprador");
        $csrfLogout = tokenCsrf("csrf_logout");

        $simulacionId = $_GET["simulacion_id"] ?? "";

        if (
            !is_string($simulacionId)
            || !preg_match('/^[a-f0-9]{32}$/D', $simulacionId)
        ) {
            redirigir("catalogo");
        }

        $enviadas = App::obtener("contacto_enviado", []);

        $contactoEnviado = isset($enviadas[$simulacionId]);

        if ($contactoEnviado) {
            unset($enviadas[$simulacionId]);
            App::guardar("contacto_enviado", $enviadas);
        }

        $simulaciones = App::obtener(App::SIMULACION_CONTACTO, []);
        $simulacion = $simulaciones[$simulacionId] ?? null;

        if (!$contactoEnviado && !is_array($simulacion)) {
            redirigir("catalogo");
        }

        $csrfToken = $contactoEnviado ? "" : tokenCsrf("csrf_contacto");
        $error = "";

        $usuario = new Usuario();
        $datosUsuario = $usuario->buscarUsuario(
            App::obtener(App::USUARIO_NOMBRE, "")
        );

        $nombreCompleto = "";

        if ($datosUsuario) {
            $nombreCompleto = trim(
                $datosUsuario["nombre"] . " " . $datosUsuario["apellido"]
            );
        }

        $valores = [
            "nombre" => $nombreCompleto,
            "email" => "",
            "telefono" => "",
            "mensaje" => "",
        ];

        require __DIR__ . "/../views/comprador/contactarVendedor.php";
    }

    public function enviar(): void
    {
        requiereRol("comprador");
        $csrfLogout = tokenCsrf("csrf_logout");
        $contactoEnviado = false;

        if ($_SERVER["REQUEST_METHOD"] !== "POST") {
            http_response_code(405);
            exit("Método no permitido.");
        }

        $simulacionId = $_POST["simulacion_id"] ?? "";

        if (
            !is_string($simulacionId)
            || !preg_match('/^[a-f0-9]{32}$/D', $simulacionId)
        ) {
            redirigir("catalogo");
        }

        $simulaciones = App::obtener(App::SIMULACION_CONTACTO, []);
        $simulacion = $simulaciones[$simulacionId] ?? null;

        if (!is_array($simulacion)) {
            redirigir("catalogo");
        }

        $csrfToken = tokenCsrf("csrf_contacto");
        $valores = [];

        foreach (["nombre", "email", "telefono", "mensaje"] as $campo) {
            $valor = $_POST[$campo] ?? "";
            $valores[$campo] = is_string($valor) ? trim($valor) : "";
        }
        $error = "";

        if (!csrfValido("csrf_contacto", $_POST["csrf_token"] ?? null)) {
            $error = "La solicitud venció o no es válida. Volvé a intentarlo.";
        } elseif (
            $valores["nombre"] === ""
            || mb_strlen($valores["nombre"]) > 120
            || !preg_match("/^\p{L}+(?:[ '\-]\p{L}+)*$/u", $valores["nombre"])
            || $valores["email"] === "" || !filter_var($valores["email"], FILTER_VALIDATE_EMAIL)
            || strlen($valores["email"]) > 254
            || ($valores["telefono"] !== "" && mb_strlen($valores["telefono"]) > 30)
            || $valores["mensaje"] === "" || mb_strlen($valores["mensaje"]) < 5
            || mb_strlen($valores["mensaje"]) > 2000
        ) {
            $error = "Revisá los campos. Nombre, correo y mensaje son obligatorios; el mensaje debe tener entre 5 y 2000 caracteres.";
        } else {
            try {
                $contacto = new Contacto();
                $contacto->enviarSolicitud($valores, $simulacion);

                // Eliminar únicamente la simulación enviada.
                unset($simulaciones[$simulacionId]);

                App::guardar(App::SIMULACION_CONTACTO, $simulaciones);

                // Registrar la confirmación de esta solicitud.
                $enviadas = App::obtener("contacto_enviado", []);
                $enviadas[$simulacionId] = true;
                $enviadas = array_slice($enviadas, -20, null, true);

                App::guardar("contacto_enviado", $enviadas);

                // PRG: evita reenviar el correo al actualizar la página.
                header(
                    "Location: index.php?ruta=contacto&simulacion_id=" . $simulacionId,
                    true,
                    303
                );
                exit;
            } catch (Throwable $e) {
                // El detalle técnico queda en el log del servidor, nunca en pantalla.
                error_log("Error al enviar solicitud de contacto: " . $e->getMessage());
                $error = "No se pudo enviar el mensaje. Verificá la configuración de Mailtrap e intentá nuevamente.";
            }
        }

        require __DIR__ . "/../views/comprador/contactarVendedor.php";
    }
}
