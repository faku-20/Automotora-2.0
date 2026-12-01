<?php
/**
 * Variables provistas por CompradorController::catalogo() antes del require.
 * Se documentan porque el IDE no puede inferir variables que llegan mediante require.
 * @var string $csrfLogout
 * @var list<array{id:int, marca:string, modelo:string, anio:int, color:string, kilometros:int, precio:float, imagen_url?:?string}> $autos
 * @var list<string> $marcas
 * @var array{q:string,marca:string,anio_min:int,orden:string} $filtros
 */
$tituloPagina = "Catálogo";
$seccionActual = "catalogo";
$hayFiltrosActivos = $filtros['q'] !== '' || $filtros['marca'] !== '' || $filtros['anio_min'] !== 0 || $filtros['orden'] !== 'recientes';
require __DIR__ . "/../layouts/header.php";
?>
<section class="page-heading catalog-heading">
    <div>
        <p class="eyebrow">Selección disponible</p>
        <h1>Vehículos seleccionados</h1>
        <p>Compará vehículos disponibles y revisá sus alternativas de financiación.</p>
    </div><a class="button button-secondary" href="index.php?ruta=comprador">Volver al inicio</a>
</section>
<details class="catalog-filters" open>
<summary>Filtros y orden</summary>
<form class="catalog-toolbar" method="GET" action="index.php">
    <input type="hidden" name="ruta" value="catalogo">
    <div class="field-group">
        <label for="q">Buscar</label>
        <input id="q" name="q" type="search" value="<?= htmlspecialchars($filtros['q'], ENT_QUOTES, 'UTF-8') ?>" placeholder="Marca, modelo o color">
    </div>
    <div class="field-group">
        <label for="marca">Marca</label>
        <select id="marca" name="marca">
            <option value="">Todas</option>
            <?php foreach ($marcas as $marca): ?>
                <option value="<?= htmlspecialchars($marca, ENT_QUOTES, 'UTF-8') ?>" <?= $filtros['marca'] === $marca ? 'selected' : '' ?>><?= htmlspecialchars($marca, ENT_QUOTES, 'UTF-8') ?></option>
            <?php endforeach; ?>
        </select>
    </div>
    <div class="field-group">
        <label for="anio_min">Desde el año</label>
        <select id="anio_min" name="anio_min">
            <option value="">Cualquiera</option>
            <?php for ($anio = (int) date('Y'); $anio >= ANIO_MINIMO_AUTO; $anio--): ?>
                <option value="<?= $anio ?>" <?= $filtros['anio_min'] === $anio ? 'selected' : '' ?>><?= $anio ?></option>
            <?php endfor; ?>
        </select>
    </div>
    <div class="field-group">
        <label for="orden">Ordenar</label>
        <select id="orden" name="orden">
            <option value="recientes" <?= $filtros['orden'] === 'recientes' ? 'selected' : '' ?>>Más recientes</option>
            <option value="precio_asc" <?= $filtros['orden'] === 'precio_asc' ? 'selected' : '' ?>>Menor precio</option>
            <option value="precio_desc" <?= $filtros['orden'] === 'precio_desc' ? 'selected' : '' ?>>Mayor precio</option>
            <option value="kilometros_asc" <?= $filtros['orden'] === 'kilometros_asc' ? 'selected' : '' ?>>Menos kilómetros</option>
        </select>
    </div>
    <button class="button button-primary" type="submit">Aplicar</button>
    <?php if ($hayFiltrosActivos): ?>
        <a class="button button-secondary" href="index.php?ruta=catalogo">Restablecer</a>
    <?php endif; ?>
</form>
</details>
<?php if (empty($autos)): ?>
    <section class="empty-state content-card">
        <?php if ($hayFiltrosActivos): ?>
            <h2>No encontramos vehículos con esos filtros</h2>
            <p>Probá ajustar la búsqueda o restablecer el catálogo completo.</p>
            <a class="button button-secondary" href="index.php?ruta=catalogo">Restablecer filtros</a>
        <?php else: ?>
            <h2>No hay vehículos disponibles</h2>
            <p>Volvé más tarde para conocer las nuevas incorporaciones.</p>
        <?php endif; ?>
    </section>
<?php else: ?>
    <p class="catalog-summary"><?= count($autos) ?> vehículo<?= count($autos) === 1 ? '' : 's' ?> disponible<?= count($autos) === 1 ? '' : 's' ?></p>
    <section class="vehicle-grid" aria-label="Vehículos disponibles">
        <?php foreach ($autos as $autito): ?>
            <article class="vehicle-card">
                <div class="vehicle-visual <?= !empty($autito['imagen_url']) ? 'has-image' : '' ?>" aria-hidden="<?= !empty($autito['imagen_url']) ? 'false' : 'true' ?>">
                    <?php if (!empty($autito['imagen_url'])): ?><img src="<?= htmlspecialchars((string) $autito['imagen_url'], ENT_QUOTES, 'UTF-8') ?>" alt="<?= htmlspecialchars((string) $autito['marca'] . ' ' . (string) $autito['modelo'], ENT_QUOTES, 'UTF-8') ?>"><?php endif; ?>
                </div>
                <div class="vehicle-card-body">
                    <div class="vehicle-topline"><p class="vehicle-brand"><?= htmlspecialchars((string) $autito["marca"], ENT_QUOTES, "UTF-8") ?></p><span class="availability">Disponible</span></div>
                    <div class="vehicle-details"><h2><?= htmlspecialchars((string) $autito["modelo"], ENT_QUOTES, "UTF-8") ?></h2>
                        <ul class="vehicle-specs"><li><?= (int) $autito["anio"] ?></li><li><?= htmlspecialchars((string) $autito["color"], ENT_QUOTES, "UTF-8") ?></li><li><?= number_format((int) $autito["kilometros"], 0, ',', '.') ?> km</li></ul>
                    </div>
                    <div class="vehicle-footer"><strong class="vehicle-price">US$ <?= number_format((float) $autito["precio"], 0, ',', '.') ?></strong><a class="button button-primary button-small" href="index.php?ruta=simular-compra&amp;id=<?= (int) $autito["id"] ?>">Ver financiación</a></div>
                </div>
            </article>
        <?php endforeach; ?>
    </section>
<?php endif; ?>
<?php require __DIR__ . "/../layouts/footer.php"; ?>
