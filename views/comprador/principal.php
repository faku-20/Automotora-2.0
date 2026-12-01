<?php
/**
 * Variable provista por CompradorController::panel() para el formulario de cierre de sesión.
 * Se anota porque el archivo se incluye con require y el IDE lo analiza de manera aislada.
 * @var string $csrfLogout
 * @var int $totalVehiculos
 * @var array{id:int, marca:string, modelo:string, anio:int, color:string, kilometros:int, precio:float, imagen_url?:?string}|null $vehiculoDestacado
 */
$tituloPagina = "Panel del comprador";
$seccionActual = "comprador";
require __DIR__ . "/../layouts/header.php";
?>
<section class="hero-panel buyer-hero">
    <p class="eyebrow">Catálogo y financiación</p>
    <h1>Elegí un vehículo y revisá sus cuotas antes de consultar.</h1>
    <p>Compará las opciones disponibles y conocé el detalle estimado de la financiación.</p><a class="button button-primary" href="index.php?ruta=catalogo">Explorar vehículos</a>
</section>
<section class="buyer-overview" aria-label="Resumen del catálogo">
    <div class="buyer-overview-copy">
        <p class="eyebrow">Catálogo actual</p>
        <h2><?= $totalVehiculos ?> vehículo<?= $totalVehiculos === 1 ? '' : 's' ?> disponible<?= $totalVehiculos === 1 ? '' : 's' ?></h2>
        <p>Consultá los datos y simulá la financiación antes de enviar una solicitud.</p>
        <a class="button button-secondary" href="index.php?ruta=catalogo">Ver catálogo completo</a>
    </div>
    <?php if ($vehiculoDestacado !== null): ?>
        <article class="featured-vehicle">
            <div class="featured-vehicle-media <?= !empty($vehiculoDestacado['imagen_url']) ? 'has-image' : '' ?>" aria-hidden="true">
                <?php if (!empty($vehiculoDestacado['imagen_url'])): ?><img src="<?= htmlspecialchars((string) $vehiculoDestacado['imagen_url'], ENT_QUOTES, 'UTF-8') ?>" alt=""><?php endif; ?>
            </div>
            <div><p class="eyebrow">Incorporación reciente</p><h2><?= htmlspecialchars((string) $vehiculoDestacado['marca'] . ' ' . (string) $vehiculoDestacado['modelo'], ENT_QUOTES, 'UTF-8') ?></h2><p><?= (int) $vehiculoDestacado['anio'] ?> · <?= number_format((int) $vehiculoDestacado['kilometros'], 0, ',', '.') ?> km · US$ <?= number_format((float) $vehiculoDestacado['precio'], 0, ',', '.') ?></p></div>
        </article>
    <?php endif; ?>
</section>
<section class="dashboard-grid buyer-grid buyer-grid-compact"><a class="action-card" href="index.php?ruta=perfil"><span class="card-index">01</span>
        <h2>Mi perfil</h2>
        <p>Administrá tus datos personales y tu contraseña.</p><span class="card-link">Ver mi perfil</span>
    </a></section>
<?php require __DIR__ . "/../layouts/footer.php"; ?>
