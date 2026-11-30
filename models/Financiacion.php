<?php

require_once __DIR__ . '/Conexion.php';

class Financiacion
{
    private $conexion;

    public function __construct()
    {
        $db = new Conexion();
        $this->conexion = $db->conectar();
    }

    public function obtenerTasa()
    {
        $sql = "SELECT tasa_interes_mensual
                FROM vista_tasa_vigente";

        $consulta = $this->conexion->prepare($sql);
        if (!$consulta || !$consulta->execute()) {
            return null;
        }

        $resultado = $consulta->get_result();
        if ($resultado && $fila = $resultado->fetch_assoc()) {
            $consulta->close();
            return (float) $fila["tasa_interes_mensual"];
        }

        $consulta->close();

        return null;
    }

    public function modificarTasa($administrador_id, $tasa)
    {
        if (!is_numeric($tasa) || $tasa < 0 || $tasa > 100) {
            return false;
        }

        $sql = "INSERT INTO configuracion_financiacion
                (administrador_id, tasa_interes_mensual)
                VALUES (?, ?)";

        $stmt = $this->conexion->prepare($sql);

        if (!$stmt) {
            return false;
        }

        $stmt->bind_param("id", $administrador_id, $tasa);

        $resultado = $stmt->execute();
        $stmt->close();
        return $resultado;
    }
}
