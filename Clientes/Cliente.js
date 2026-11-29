function filtrarClientes() {
    var input = document.getElementById("txtBuscarCliente");
    if (!input) return;

    var filtro = input.value.toLowerCase();
    var filas = document.querySelectorAll("#tablaClientes tbody tr.fila-cliente");

    filas.forEach(function (fila) {
        var textoFila = fila.innerText.toLowerCase();
        fila.style.display = textoFila.indexOf(filtro) > -1 ? "" : "none";
    });
}

function seleccionarFilaCliente(elementoTr, idCliente) {
    document.querySelectorAll("#tablaClientes tbody tr.fila-cliente").forEach(function (tr) {
        tr.classList.remove("table-active");
    });
    elementoTr.classList.add("table-active");

    if (typeof clienteConfig === "undefined") return;

    var hf = document.getElementById(clienteConfig.hfIdClienteId);
    if (hf) {
        hf.value = idCliente;
    }

    if (typeof __doPostBack === "function") {
        __doPostBack(clienteConfig.btnSeleccionarUniqueId, "");
    }
}
function seleccionarOrdenHistorial(idOrden) {
    if (typeof clienteConfig === "undefined") return;

    var hfOrden = document.getElementById(clienteConfig.hfIdOrdenId);
    if (hfOrden) {
        hfOrden.value = idOrden;
    }

    if (typeof __doPostBack === "function") {
        __doPostBack(clienteConfig.btnSeleccionarOrdenUniqueId, "");
    }
}