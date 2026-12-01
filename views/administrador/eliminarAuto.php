<?php
/**
 * Formulario de eliminación de un automóvil (se incluye desde listarAutos.php).
 * Variables provistas por listarAutos.php antes del require.
 * La confirmación previa se pide con JavaScript (data-confirm-delete en script.js).
 * @var string $csrfToken
 * @var array{id:int} $autito
 */

/**
 * Formulario de eliminación de un automóvil (se incluye desde listarAutos.php).
 * Variables esperadas: $autito (fila del auto) y $csrfToken.
 * La confirmación previa se pide con JavaScript (data-confirm-delete en script.js).
 */
?>
<form action="index.php?ruta=auto-eliminar" method="POST" data-confirm-delete data-vehicle="<?= htmlspecialchars((string) $autito['marca'] . ' ' . (string) $autito['modelo'], ENT_QUOTES, 'UTF-8') ?>">
    <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($csrfToken, ENT_QUOTES, "UTF-8") ?>">
    <input type="hidden" name="id" value="<?= (int) $autito["id"] ?>">
    <button class="button button-small button-danger" type="submit">Eliminar</button>
</form>
