<?php

class Conexion
{

    public function conectar()
    {

        // Leer las credenciales del archivo .env
        $config = parse_ini_file(__DIR__ . '/../.env');

        if ($config === false) {
            throw new Exception("No se pudo leer el archivo .env");
        }

        // Obtener los datos de conexión
        $host = $config["DB_HOST"];
        $usuario = $config["DB_USER"];
        $password = $config["DB_PASSWORD"];
        $baseDatos = $config["DB_NAME"];
        // Si existe DB_PORT en el .env, utiliza su contenido. Si no existe, utiliza el puerto x defecto.
        $puerto = (int) ($config["DB_PORT"] ?? 3306);

        // Establecemos la conexión con MySQL
        $conexion = new mysqli($host, $usuario, $password, $baseDatos, $puerto);

        // Configurar la codificación de caracteres
        $conexion->set_charset("utf8mb4");

        return $conexion;
    }
}
