<?php
require_once __DIR__ . '/Conexion.php';

class Auto
{
    //preguntar si no lleva el atributo
    private $conexion;
    private ?bool $admiteImagen = null;
    public function __construct()
    {
        $db = new Conexion();
        $this->conexion = $db->conectar();
    }
    public function listarAutos()
    {
        $sql = "SELECT * FROM autos";

        // utiliza la conexión que creamos anteriormente para preparar la consulta anterior.
        $consulta = $this->conexion->prepare($sql);
        $consulta->execute();

        //obtengo todos los resultados con get_result
        $resultado = $consulta->get_result();
        // Recupero todas las filas como un arreglo de arreglos asociativos con fetch_all
        $datos = [];
        while ($fila = $resultado->fetch_assoc()) {
            $datos[] = $fila;
        }
        $consulta->close();

        return $datos;
    }

    public function cargarAuto($administrador_id, $marca, $modelo, $anio, $color, $kilometros, $precio, $imagenUrl)
    {
        $conImagen = $this->admiteImagen();
        $sql = $conImagen
            ? "INSERT INTO autos (administrador_id, marca, modelo, anio, color, kilometros, precio, imagen_url) VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
            : "INSERT INTO autos (administrador_id, marca, modelo, anio, color, kilometros, precio) VALUES (?, ?, ?, ?, ?, ?, ?)";
        $consulta = $this->conexion->prepare($sql);
        if ($conImagen) {
            $consulta->bind_param("issisids", $administrador_id, $marca, $modelo, $anio, $color, $kilometros, $precio, $imagenUrl);
        } else {
            $consulta->bind_param("issisid", $administrador_id, $marca, $modelo, $anio, $color, $kilometros, $precio);
        }
        $resultado = $consulta->execute();
        $consulta->close();
        return $resultado;
    }

    public function buscarAutoXID($id)
    {
        $sql = "SELECT * FROM autos WHERE id = ?";
        $consulta = $this->conexion->prepare($sql);
        $consulta->bind_param("i", $id);
        $consulta->execute();
        $resultado = $consulta->get_result();
        $datos = $resultado->fetch_assoc();
        $consulta->close();
        return $datos;
    }

    public function modificarAuto($id, $marca, $modelo, $anio, $color, $kilometros, $precio, $imagenUrl)
    {
        $conImagen = $this->admiteImagen();
        $sql = $conImagen
            ? "UPDATE autos SET marca = ?, modelo = ?, anio = ?, color = ?, kilometros = ?, precio = ?, imagen_url = ? WHERE id = ?"
            : "UPDATE autos SET marca = ?, modelo = ?, anio = ?, color = ?, kilometros = ?, precio = ? WHERE id = ?";
        $consulta = $this->conexion->prepare($sql);
        if ($conImagen) {
            $consulta->bind_param("ssisidsi", $marca, $modelo, $anio, $color, $kilometros, $precio, $imagenUrl, $id);
        } else {
            $consulta->bind_param("ssisidi", $marca, $modelo, $anio, $color, $kilometros, $precio, $id);
        }
        $resultado = $consulta->execute();
        $consulta->close();
        return $resultado;
    }

    public function eliminarAuto($id)
    {
        //creamos la consulta
        $sql = "DELETE FROM autos WHERE id = ?";
        //preparamos la consulta
        $consulta = $this->conexion->prepare($sql);
        //vinculamos el id
        $consulta->bind_param("i", $id);
        //ejecutamos la consulta
        $resultado = $consulta->execute();
        //cerramos la consulta
        $consulta->close();
        //retornamos el resultado
        return $resultado;
    }

    public function soportaImagenes(): bool
    {
        return $this->admiteImagen();
    }

    private function admiteImagen(): bool
    {
        if ($this->admiteImagen !== null) {
            return $this->admiteImagen;
        }

        $resultado = $this->conexion->query("SHOW COLUMNS FROM autos LIKE 'imagen_url'");
        $this->admiteImagen = $resultado->num_rows === 1;
        $resultado->free();

        return $this->admiteImagen;
    }
}
