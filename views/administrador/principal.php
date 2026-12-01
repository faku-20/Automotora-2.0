<?php

/**
 * Variable provista por AdministradorController::panel() para el formulario de cierre de sesión.
 * La anotación aclara al IDE el alcance compartido entre el controlador y esta vista requerida.
 * @var string $csrfLogout
 */
/**
 * @var string $csrfLogout
 * @var string $csrfUsuarioDefecto
 * @var string $mensaje
 * @var int $totalVehiculos
 * @var float $valorInventario
 * @var float|null $tasaMensual
 */
$tituloPagina = "Panel de administración";
$seccionActual = "admin";
require __DIR__ . "/../layouts/header.php";
?>
<section class="hero-panel" aria-labelledby="admin-title">
    <p class="eyebrow">Administración</p>
    <h1 id="admin-title">Inventario y financiación de la automotora</h1>
    <p>Centralizá el inventario y la financiación de la automotora desde un mismo lugar.</p>
    <a class="button button-primary" href="index.php?ruta=auto-cargar">Cargar automóvil</a>
</section>
<section class="dashboard-stats" aria-label="Resumen del inventario">
    <article><span>Vehículos</span><strong><?= $totalVehiculos ?></strong><small>en inventario</small></article>
    <article><span>Valor publicado</span><strong>US$ <?= number_format($valorInventario, 0, ',', '.') ?></strong><small>suma de precios actuales</small></article>
    <article><span>Tasa mensual</span><strong><?= $tasaMensual === null ? '—' : number_format($tasaMensual, 2, ',', '.') . '%' ?></strong><small>préstamos de la automotora</small></article>
</section>
<?php if (!empty($mensaje)): ?>
    <div class="alert alert-success" role="status">
        <?= htmlspecialchars($mensaje, ENT_QUOTES, 'UTF-8') ?>
    </div>
<?php endif; ?>
<section class="dashboard-grid" aria-label="Accesos de administración">
    <a class="action-card" href="index.php?ruta=autos"><span class="card-index">01</span>
        <h2>Vehículos</h2>
        <p>Consultá, modificá o eliminá el inventario actual.</p><span class="card-link">Ver inventario</span>
    </a>
    <a class="action-card" href="index.php?ruta=auto-cargar"><span class="card-index">02</span>
        <h2>Cargar automóvil</h2>
        <p>Incorporá un vehículo con sus datos esenciales.</p><span class="card-link">Nueva carga</span>
    </a>
    <a class="action-card" href="index.php?ruta=financiacion"><span class="card-index">03</span>
        <h2>Financiación</h2>
        <p>Definí la tasa mensual para los préstamos.</p><span class="card-link">Configurar tasa</span>
    </a>
    <a class="action-card" href="index.php?ruta=perfil"><span class="card-index">04</span>
        <h2>Mi perfil</h2>
        <p>Revisá tus datos personales y seguridad.</p><span class="card-link">Administrar cuenta</span>
    </a>
</section>
<form class="admin-utility" action="index.php?ruta=usuario-default-cargar" method="POST">
    <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($csrfUsuarioDefecto, ENT_QUOTES, 'UTF-8') ?>">
    <p>Entorno de demostración: registrá un comprador de prueba sólo si todavía no existe.</p>
    <button class="button button-secondary" type="submit">Crear comprador de prueba</button>
</form>
<?php require __DIR__ . "/../layouts/footer.php"; ?>
