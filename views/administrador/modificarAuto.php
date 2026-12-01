<?php

/**
 * Variables provistas por AdministradorController::modificarAuto() antes del require.
 * Se anotan para eliminar falsos positivos del IDE sin crear valores por defecto que oculten fallos.
 * @var string $csrfLogout
 * @var int $id
 * @var string $csrfToken
 * @var string $error
 * @var array{id:int, marca:string, modelo:string, anio:int, color:string, kilometros:int, precio:float, imagen_url:?string} $datos
 */
$tituloPagina = "Modificar automóvil";
$seccionActual = "auto-modificar";
require __DIR__ . "/../layouts/header.php";
?>
<section class="page-heading compact-heading">
    <div>
        <p class="eyebrow">Inventario</p>
        <h1>Modificar automóvil</h1>
        <p>Actualizá los datos del vehículo seleccionado.</p>
    </div><a class="button button-secondary" href="index.php?ruta=autos">Volver al inventario</a>
</section>
<?php if ($error !== ""): ?><div class="alert alert-error" role="alert"><?= htmlspecialchars($error, ENT_QUOTES, "UTF-8") ?></div><?php endif; ?>
<section class="content-card form-card wide-form">
    <form class="form-grid" action="index.php?ruta=auto-modificar&amp;id=<?= (int) $id ?>" method="POST" enctype="multipart/form-data"><input type="hidden" name="csrf_token" value="<?= htmlspecialchars($csrfToken, ENT_QUOTES, "UTF-8") ?>">
        <div class="field-group"><label for="marca">Marca</label><input type="text" id="marca" name="marca" value="<?= htmlspecialchars($datos["marca"], ENT_QUOTES, "UTF-8") ?>" required></div>
        <div class="field-group"><label for="modelo">Modelo</label><input type="text" id="modelo" name="modelo" value="<?= htmlspecialchars($datos["modelo"], ENT_QUOTES, "UTF-8") ?>" required></div>
        <div class="field-group"><label for="anio">Año</label>
            <select id="anio" name="anio" required>
                <?php for ($a = (int) date("Y"); $a >= ANIO_MINIMO_AUTO; $a--): ?>
                    <option value="<?= $a ?>" <?= $a == $datos["anio"] ? "selected" : "" ?>><?= $a ?></option>
                <?php endfor; ?>
            </select>
        </div>
        <div class="field-group"><label for="color">Color</label><input type="text" id="color" name="color" value="<?= htmlspecialchars($datos["color"], ENT_QUOTES, "UTF-8") ?>" required></div>
        <div class="field-group"><label for="kilometros">Kilómetros</label><input type="number" id="kilometros" name="kilometros" value="<?= htmlspecialchars((string) $datos["kilometros"], ENT_QUOTES, "UTF-8") ?>" min="0" required></div>
        <div class="field-group"><label for="precio">Precio</label><input type="number" id="precio" name="precio" step="0.01" min="0" value="<?= htmlspecialchars((string) $datos["precio"], ENT_QUOTES, "UTF-8") ?>" required></div>
        <?php if ($imagenesDisponibles): ?>
            <div class="field-group field-full">
                <label for="imagen">Reemplazar foto</label>
                <img id="imagen-preview" class="vehicle-upload-preview" src="<?= !empty($datos['imagen_url']) ? htmlspecialchars((string) $datos['imagen_url'], ENT_QUOTES, 'UTF-8') : '' ?>" alt="<?= !empty($datos['imagen_url']) ? 'Foto actual de ' . htmlspecialchars((string) $datos['marca'] . ' ' . (string) $datos['modelo'], ENT_QUOTES, 'UTF-8') : 'Previsualización de la foto' ?>" <?= empty($datos['imagen_url']) ? 'hidden' : '' ?>>
                <input type="file" id="imagen" name="imagen" accept="image/jpeg,image/png,image/webp" data-image-preview="imagen-preview"><small>JPG, PNG o WebP de hasta 5 MB.</small>
                <?php if (!empty($datos['imagen_url'])): ?><label class="checkbox-field"><input type="checkbox" name="eliminar_imagen" value="1">Quitar foto actual</label><?php endif; ?>
            </div>
        <?php endif; ?>
        <div class="form-actions"><button class="button button-primary" type="submit">Guardar cambios</button></div>
    </form>
</section>
<?php require __DIR__ . "/../layouts/footer.php"; ?>
