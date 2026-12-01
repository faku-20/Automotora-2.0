document.addEventListener("DOMContentLoaded", () => {
  const navToggle = document.querySelector("[data-nav-toggle]");
  const primaryNav = document.querySelector("[data-primary-nav]");
  if (navToggle && primaryNav) {
    navToggle.addEventListener("click", () => {
      const abierto = primaryNav.classList.toggle("is-open");
      navToggle.setAttribute("aria-expanded", String(abierto));
      navToggle.textContent = abierto ? "Cerrar" : "Menú";
    });
  }

  document.querySelectorAll("input[data-image-preview]").forEach((input) => {
    input.addEventListener("change", () => {
      const archivo = input.files?.[0];
      const vistaPrevia = document.getElementById(input.dataset.imagePreview);
      if (!archivo || !vistaPrevia || !archivo.type.startsWith("image/")) return;
      vistaPrevia.src = URL.createObjectURL(archivo);
      vistaPrevia.hidden = false;
    });
  });

  document.querySelectorAll("form[data-confirm-delete]").forEach((formulario) => {
    formulario.addEventListener("submit", (evento) => {
      const vehiculo = formulario.dataset.vehicle || "este automóvil";
      if (!window.confirm(`Eliminarás ${vehiculo}. Esta acción no se puede deshacer.`)) {
        evento.preventDefault();
      }
    });
  });

  const resultadoSimulacion = document.getElementById("resultado-simulacion");
  if (resultadoSimulacion) {
    requestAnimationFrame(() => {
      resultadoSimulacion.scrollIntoView({ block: "start", behavior: "auto" });
      resultadoSimulacion.focus({ preventScroll: true });
    });
  }

  const formulario = document.querySelector("[data-finance-form]");
  if (!formulario) return;

  const cuotasInput = formulario.querySelector("#cuotas");
  const entregaInput = formulario.querySelector("#entrega");
  const informacion = formulario.querySelector("#informacion_financiacion");
  const tasaFinanciacion = formulario.querySelector("#tasa_financiacion");
  const cuotaEstimada = formulario.querySelector("#cuota_estimada");
  const totalEstimado = formulario.querySelector("#total_estimado");
  const interesesEstimados = formulario.querySelector("#intereses_estimados");
  const metodoSeleccionado = () => formulario.querySelector('input[name="metodo_pago"]:checked')?.value || "tarjeta";
  const moneda = new Intl.NumberFormat("es-UY", { style: "currency", currency: "USD", minimumFractionDigits: 2 });
  const precio = Number(formulario.dataset.precio);
  const tasa = Number(formulario.dataset.tasa) / 100;

  const actualizarSimulacion = () => {
    const esTarjeta = metodoSeleccionado() === "tarjeta";
    const maximo = esTarjeta ? 12 : 100;
    cuotasInput.max = String(maximo);
    if (cuotasInput.value !== "" && Number(cuotasInput.value) > maximo) cuotasInput.value = String(maximo);
    tasaFinanciacion.hidden = esTarjeta;
    informacion.textContent = esTarjeta
      ? "Podés financiar hasta 12 cuotas sin recargo"
      : "Podés financiar hasta 100 cuotas con la tasa mensual indicada";

    const entrega = Number(entregaInput.value);
    const cuotas = Number(cuotasInput.value);
    if (!Number.isFinite(entrega) || entrega < 0 || entrega > precio || !Number.isInteger(cuotas) || cuotas < 1) {
      cuotaEstimada.textContent = "Completá la entrega y las cuotas";
      totalEstimado.textContent = "—";
      interesesEstimados.textContent = "—";
      return;
    }
    const saldo = precio - entrega;
    const cuota = esTarjeta || tasa === 0
      ? saldo / cuotas
      : (saldo * tasa) / (1 - Math.pow(1 + tasa, -cuotas));
    const total = entrega + cuota * cuotas;
    const intereses = Math.max(0, total - precio);
    cuotaEstimada.textContent = `${moneda.format(cuota)} por mes`;
    totalEstimado.textContent = moneda.format(total);
    interesesEstimados.textContent = moneda.format(intereses);
  };

  formulario.querySelectorAll('input[name="metodo_pago"]').forEach((opcion) => opcion.addEventListener("change", actualizarSimulacion));
  [entregaInput, cuotasInput].forEach((campo) => campo.addEventListener("input", actualizarSimulacion));
  actualizarSimulacion();
});
