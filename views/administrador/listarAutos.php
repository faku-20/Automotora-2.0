<?php
/**
 * Variables provistas por AdministradorController::listarAutos() antes del require.
 * Se documentan porque el IDE analiza esta vista aislada, aunque PHP comparte el alcance.
 * @var string $csrfLogout
 * @var string $csrfToken
 * @var string $mensaje
 * @var list<string> $marcas
 * @var array{q:string,marca:string,anio_min:int,orden:string} $filtros
 * @var int $totalAutos
 */
$tituloPagina = "Vehículos";
$seccionActual = "autos";
$autos = App::obtener(App::AUTOS, []);
require __DIR__ . "/../layouts/header.php";
?>
<section class="page-heading">
    <div>
        <p class="eyebrow">Inventario</p>
        <h1>Vehículos</h1>
        <p>Gestioná los automóviles disponibles en la automotora.</p>
    </div>
    <a class="button button-primary" href="index.php?ruta=auto-cargar">Cargar automóvil</a>
</section>
<?php if ($mensaje !== ""): ?><div class="alert alert-success" role="status"><?= htmlspecialchars($mensaje, ENT_QUOTES, "UTF-8") ?></div><?php endif; ?>
<details class="catalog-filters" open>
<summary>Filtros y orden</summary>
<form class="catalog-toolbar" method="GET" action="index.php">
    <input type="hidden" name="ruta" value="autos">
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
            <option value="marca_asc" <?= $filtros['orden'] === 'marca_asc' ? 'selected' : '' ?>>Marca A–Z</option>
            <option value="precio_asc" <?= $filtros['orden'] === 'precio_asc' ? 'selected' : '' ?>>Menor precio</option>
            <option value="precio_desc" <?= $filtros['orden'] === 'precio_desc' ? 'selected' : '' ?>>Mayor precio</option>
            <option value="kilometros_asc" <?= $filtros['orden'] === 'kilometros_asc' ? 'selected' : '' ?>>Menos kilómetros</option>
        </select>
    </div>
    <button class="button button-primary" type="submit">Aplicar</button>
    <?php if ($filtros['q'] !== '' || $filtros['marca'] !== '' || $filtros['anio_min'] !== 0 || $filtros['orden'] !== 'recientes'): ?>
        <a class="button button-secondary" href="index.php?ruta=autos">Restablecer</a>
    <?php endif; ?>
</form>
</details>
<section class="content-card table-card">
    <div class="table-caption"><span><?= count($autos) ?> vehículo<?= count($autos) === 1 ? "" : "s" ?> encontrado<?= count($autos) === 1 ? "" : "s" ?></span><span>Datos sincronizados con MariaDB</span></div>
    <?php if (empty($autos)): ?>
        <div class="empty-state">
            <?php if ($totalAutos === 0): ?>
                <h2>No hay vehículos cargados</h2>
                <p>Comenzá agregando el primer automóvil al inventario.</p><a class="button button-primary" href="index.php?ruta=auto-cargar">Cargar automóvil</a>
            <?php else: ?>
                <h2>No hay vehículos para estos filtros</h2>
                <p>Probá ampliar la búsqueda o restablecé los filtros.</p><a class="button button-secondary" href="index.php?ruta=autos">Restablecer filtros</a>
            <?php endif; ?>
        </div>
    <?php else: ?>
        <div class="table-scroll">
            <table>
                <thead>
                    <tr>
                        <th>Marca</th>
                        <th>Modelo</th>
                        <th>Año</th>
                        <th>Color</th>
                        <th>Kilómetros</th>
                        <th>Precio</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <?php foreach ($autos as $autito): ?>
                        <tr>
                            <td><?= htmlspecialchars((string) $autito["marca"], ENT_QUOTES, "UTF-8") ?></td>
                            <td><?= htmlspecialchars((string) $autito["modelo"], ENT_QUOTES, "UTF-8") ?></td>
                            <td><?= htmlspecialchars((string) $autito["anio"], ENT_QUOTES, "UTF-8") ?></td>
                            <td><?= htmlspecialchars((string) $autito["color"], ENT_QUOTES, "UTF-8") ?></td>
                            <td><?= number_format((int) $autito["kilometros"], 0, ",", ".") ?> km</td>
                            <td class="price-cell">US$ <?= number_format((float) $autito["precio"], 0, ",", ".") ?></td>
                            <td>
                                <div class="table-actions"><a class="button button-small button-secondary" href="index.php?ruta=auto-modificar&amp;id=<?= (int) $autito["id"] ?>">Modificar</a>
                                <?php require __DIR__ . "/eliminarAuto.php"; ?>
                                </div>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                </tbody>
            </table>
        </div>
    <?php endif; ?>
</section>
<?php require __DIR__ . "/../layouts/footer.php"; ?>
