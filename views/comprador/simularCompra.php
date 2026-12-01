<?php

/**
 * Variables provistas por CompradorController::simularCompra() antes del require.
 * Estas anotaciones describen el alcance compartido de PHP y sólo corrigen falsos positivos del IDE.
 * @var string $csrfLogout
 * @var int $id
 * @var string $csrfToken
 * @var string $error
 * @var bool $simulacionRealizada
 * @var string $metodoPago
 * @var scalar $entregaIngresada
 * @var scalar $cuotasIngresadas
 * @var float $precio
 * @var float $entrega
 * @var int $cuotas
 * @var float $saldo
 * @var float $valorCuota
 * @var float $totalIntereses
 * @var float $totalCompra
 * @var float $tasaMensual
 * @var string $formularioId
 * @var array{id:int, marca:string, modelo:string, anio:int, color:string, kilometros:int, precio:float} $vehiculo
 */
$tituloPagina = "Simulador de compra";
$seccionActual = "simular-compra";
require __DIR__ . "/../layouts/header.php";
?>
<section class="simulator-heading"><a class="back-link" href="index.php?ruta=catalogo">Volver al catálogo</a>
    <p class="eyebrow">Financiación</p>
    <h1>Simulador de compra</h1>
    <p>Configurá una alternativa y conocé el detalle estimado de tu compra.</p>
</section>
<section class="simulator-grid">
    <article class="vehicle-sheet"><div class="vehicle-sheet-image <?= !empty($vehiculo['imagen_url']) ? 'has-image' : '' ?>" aria-hidden="true">
            <?php if (!empty($vehiculo['imagen_url'])): ?><img src="<?= htmlspecialchars((string) $vehiculo['imagen_url'], ENT_QUOTES, 'UTF-8') ?>" alt=""><?php endif; ?>
        </div>
        <p class="eyebrow">Vehículo seleccionado</p>
        <h2><?= htmlspecialchars($vehiculo["marca"], ENT_QUOTES, "UTF-8") ?>
            <?= htmlspecialchars($vehiculo["modelo"], ENT_QUOTES, "UTF-8") ?>
        </h2>
        <p class="vehicle-year"><?= htmlspecialchars((string) $vehiculo["anio"], ENT_QUOTES, "UTF-8") ?></p>
        <dl class="vehicle-facts">
            <div>
                <dt>Color</dt>
                <dd><?= htmlspecialchars($vehiculo["color"], ENT_QUOTES, "UTF-8") ?></dd>
            </div>
            <div>
                <dt>Kilometraje</dt>
                <dd><?= htmlspecialchars((string) $vehiculo["kilometros"], ENT_QUOTES, "UTF-8") ?> km</dd>
            </div>
            <div>
                <dt>Precio</dt>
                <dd>US$ <?= number_format($precio, 2, ',', '.') ?></dd>
            </div>
        </dl>
    </article>
    <section class="simulator-workspace <?= $simulacionRealizada ? 'has-result' : '' ?>">
        <?php if ($simulacionRealizada): ?><details class="recalculate-details"><summary>Modificar condiciones</summary><?php endif; ?>
        <div class="content-card form-card simulation-form">
            <p class="eyebrow">Financiación</p>
            <h2>Definí las condiciones</h2>
            <form class="form-grid simulator-form-grid" action="index.php?ruta=simular-compra&amp;id=<?= (int) $id ?>" method="POST" data-finance-form data-precio="<?= htmlspecialchars((string) $precio, ENT_QUOTES, 'UTF-8') ?>" data-tasa="<?= htmlspecialchars((string) $tasaMensual, ENT_QUOTES, 'UTF-8') ?>">

                <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($csrfToken, ENT_QUOTES, "UTF-8") ?>">

                <input type="hidden" name="formulario_id"
                    value="<?= htmlspecialchars($formularioId, ENT_QUOTES, "UTF-8") ?>">
                <fieldset class="payment-options field-full"><legend>Método de pago</legend>
                    <label class="payment-option"><input type="radio" name="metodo_pago" value="tarjeta" <?= $metodoPago === "tarjeta" ? "checked" : "" ?>><strong>Tarjeta de crédito</strong><span>Hasta 12 cuotas sin recargo</span></label>
                    <label class="payment-option"><input type="radio" name="metodo_pago" value="prestamo" <?= $metodoPago === "prestamo" ? "checked" : "" ?>><strong>Préstamo de la automotora</strong><span>Hasta 100 cuotas con interés mensual</span></label>
                </fieldset>
                <div class="field-group"><label for="entrega">Entrega inicial</label><input type="number" name="entrega" inputmode="decimal"
                        id="entrega" min="0" max="<?= htmlspecialchars((string) $precio, ENT_QUOTES, "UTF-8") ?>"
                        step="0.01"
                        value="<?= htmlspecialchars(is_scalar($entregaIngresada) ? (string) $entregaIngresada : "", ENT_QUOTES, "UTF-8") ?>"
                        required></div>
                <div class="field-group"><label for="cuotas">Cantidad de cuotas</label><input type="number"
                        name="cuotas" id="cuotas" min="1"
                        max="<?= $metodoPago === "tarjeta" ? CUOTAS_MAX_TARJETA : CUOTAS_MAX_PRESTAMO ?>"
                        value="<?= htmlspecialchars(is_scalar($cuotasIngresadas) ? (string) $cuotasIngresadas : "", ENT_QUOTES, "UTF-8") ?>"
                        required></div>
                <p id="informacion_financiacion" class="form-help field-full" aria-live="polite"></p>
                <p id="tasa_financiacion" class="form-help field-full">
                    Tasa de interés mensual del préstamo:
                    <strong><?= number_format($tasaMensual, 2, ',', '.') ?>%</strong>
                </p>
                <div class="finance-preview field-full"><span>Cuota estimada</span><output id="cuota_estimada" aria-live="polite">Completá los datos</output>
                    <div class="finance-preview-details"><span>Total estimado <output id="total_estimado">—</output></span><span>Intereses <output id="intereses_estimados">—</output></span></div>
                </div>
                <div class="form-actions field-full"><button class="button button-primary" type="submit">Ver cuota estimada</button></div>
            </form>
        </div>
        <?php if ($simulacionRealizada): ?></details><?php endif; ?>
        <?php if ($error !== ""): ?>
            <div class="alert alert-error" role="alert"><?= htmlspecialchars($error, ENT_QUOTES, "UTF-8") ?></div>
        <?php endif; ?>
        <?php if ($simulacionRealizada): ?>
            <section id="resultado-simulacion" class="simulation-result" aria-live="polite" tabindex="-1">
                <p class="eyebrow">Resultado de la simulación</p>
                <div class="monthly-payment"><span>Valor de cada
                        cuota</span><strong>US$ <?= number_format($valorCuota, 2, ',', '.') ?></strong></div>
                <dl class="result-list">
                    <div>
                        <dt>Método de pago</dt>
                        <dd><?= $metodoPago === "tarjeta" ? "Tarjeta de crédito" : "Préstamo de la automotora" ?></dd>
                    </div>
                    <div>
                        <dt>Entrega inicial</dt>
                        <dd>US$ <?= number_format($entrega, 2, ',', '.') ?></dd>
                    </div>
                    <div>
                        <dt>Saldo financiado</dt>
                        <dd>US$ <?= number_format($saldo, 2, ',', '.') ?></dd>
                    </div>
                    <div>
                        <dt>Cuotas / tasa mensual</dt>
                        <dd><?= $cuotas ?> /
                            <?= $metodoPago === "tarjeta" ? "0" : number_format($tasaMensual, 2, ',', '.') ?>%
                        </dd>
                    </div>
                    <div>
                        <dt>Total de intereses</dt>
                        <dd>US$ <?= number_format($totalIntereses, 2, ',', '.') ?></dd>
                    </div>
                    <div>
                        <dt>Total de la compra</dt>
                        <dd>US$ <?= number_format($totalCompra, 2, ',', '.') ?></dd>
                    </div>
                </dl>
                <p class="result-note">Esta es una simulación orientativa, no una oferta de crédito.</p>
                <div class="form-actions">
                    <a class="button button-primary"
                        href="index.php?ruta=contacto&amp;simulacion_id=<?= htmlspecialchars($formularioId, ENT_QUOTES, "UTF-8") ?>">
                        Contactar al vendedor
                    </a>
                </div>
            </section><?php endif; ?>
    </section>
</section>
<?php require __DIR__ . "/../layouts/footer.php"; ?>
