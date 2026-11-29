using BOL.Entidades;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Utilities;
using Utilities.UI;
using ListadoCliente = BOL.Entidades.Cliente;

namespace SolucionBase.Clientes
{
    public partial class Cliente : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                MostrarPanel("grilla");
                CargarClientes();
            }
        }

        private void MostrarPanel(string panel)
        {
            pnlGrillaClientes.Visible = (panel == "grilla");
            pnlDetalleCliente.Visible = (panel == "detalle");
            pnlAltaCliente.Visible = (panel == "alta");
        }

        private void CargarClientes()
        {
            List<ListadoCliente> listaClientes = ListadoCliente.GetAllClientes();

            var datosGrilla = listaClientes?.Select(c => new
            {
                c.Id,
                c.Apeynom,
                c.Documento,
                c.Telefono,
                c.Email,
                CantidadOrdenes = c.Registro_Movimientos != null ? c.Registro_Movimientos.Count : 0,
                SaldoCuentaCorriente = "0"
            }).ToList();

            rptClientes.DataSource = datosGrilla;
            rptClientes.DataBind();

            ltrTotalClientes.Text = listaClientes != null ? listaClientes.Count.ToString() : "0";
        }

        protected void BTN_NuevoCliente_Click(object sender, EventArgs e)
        {
            LimpiarCamposAlta();
            btnIrNuevaOrdenTrasAlta.Visible = false;
            ltrMensajeAlta.Text = string.Empty;
            MostrarPanel("alta");
        }

        private void LimpiarCamposAlta()
        {
            TB_AltaNombre.Text = string.Empty;
            TB_AltaDocumento.Text = string.Empty;
            TB_AltaTelefono.Text = string.Empty;
            TB_AltaCelular.Text = string.Empty;
            TB_AltaEmail.Text = string.Empty;
            TB_AltaDireccion.Text = string.Empty;
            hfIdClienteSeleccionado.Value = "0";
        }

        protected void btnGuardarNuevoCliente_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(TB_AltaNombre.Text))
            {
                ltrMensajeAlta.Text = "<div class='alert alert-warning py-2'>Ingresá el nombre del cliente.</div>";
                return;
            }

            var nuevoCliente = new ListadoCliente
            {
                Apeynom = TB_AltaNombre.Text.Trim(),
                Documento = TB_AltaDocumento.Text.Trim(),
                Telefono = TB_AltaTelefono.Text.Trim(),
                Telefono_Alternativo = TB_AltaCelular.Text.Trim(),
                Email = TB_AltaEmail.Text.Trim(),
                Domicilio = TB_AltaDireccion.Text.Trim()
            };

            // Reemplazá este guardado por el método real de tu BOL.Entidades.Cliente
            // Ejemplo: int idGenerado = nuevoCliente.Guardar();
            int idGenerado = 0;

            if (idGenerado > 0)
            {
                hfIdClienteSeleccionado.Value = idGenerado.ToString();
                btnIrNuevaOrdenTrasAlta.Visible = true;
                ltrMensajeAlta.Text = "<div class='alert alert-success py-2'>Cliente guardado. Ya podés crear una nueva orden para este cliente o volver al listado.</div>";
                CargarClientes();
            }
            else
            {
                ltrMensajeAlta.Text = "<div class='alert alert-danger py-2'>Conecta el método de guardado en BOL para persistir el cliente y obtener su ID.</div>";
            }
        }

        protected void btnIrNuevaOrdenTrasAlta_Click(object sender, EventArgs e)
        {
            if (int.TryParse(hfIdClienteSeleccionado.Value, out int idCliente) && idCliente > 0)
            {
                string idEncriptado = FwkCrypto.EncryptQueryString(idCliente.ToString());
                Response.Redirect($"~/NuevaOrden.aspx?ClientId={idEncriptado}", false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }

        protected void rptClientes_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
        }

        protected void btnSeleccionarCliente_Click(object sender, EventArgs e)
        {
            if (int.TryParse(hfIdClienteSeleccionado.Value, out int idCliente) && idCliente > 0)
            {
                CargarDetalleCliente(idCliente);
                MostrarPanel("detalle");
            }
        }

        private void CargarDetalleCliente(int idCliente)
        {
            ListadoCliente cliente = ListadoCliente.ObtenerPorId(idCliente);
            if (cliente == null) return;

            ltrNombreBreadcrumb.Text = cliente.Apeynom;
            ltrNombreClienteTitulo.Text = cliente.Apeynom;
            ltrSubtituloEmpresa.Text = "NO POSEE";

            TB_DetalleNombre.Text = cliente.Apeynom;
            TB_DetalleDocumento.Text = cliente.Documento;
            TB_DetalleEmpresa.Text = "NO POSEE";
            TB_DetalleTelefono.Text = cliente.Telefono;
            TB_DetalleCelular.Text = cliente.Telefono_Alternativo;
            TB_DetalleEmail.Text = cliente.Email;
            TB_DetalleDireccion.Text = cliente.Domicilio;

            CargarHistorialYEquipos(idCliente, cliente);
        }

        private void CargarHistorialYEquipos(int idCliente, ListadoCliente cliente)
        {
            var movimientos = cliente?.Registro_Movimientos?
                .OrderByDescending(m => m.Id)
                .ToList() ?? new List<Registro_Movimientos>();

            var idsModelos = movimientos
                .Select(m => m.IdModelo)
                .Distinct()
                .ToList();

            var modelosDict = new Dictionary<int, string>();
            foreach (var idMod in idsModelos)
            {
                var mod = Modelo.GetModeloById(idMod);
                if (mod != null && !modelosDict.ContainsKey(idMod))
                {
                    modelosDict.Add(idMod, mod.Nombre);
                }
            }
            var idsEstados = movimientos
            .Select(m => m.IdEstado)
            .Distinct()
            .ToList();
            var estadosDict = new Dictionary<int, string>();
            foreach (var idEst in idsEstados)
            {
                var est = Estado.GetNombreEstadoById(idEst);
                if (est != null && !estadosDict.ContainsKey(idEst))
                {
                    estadosDict.Add(idEst, est.Nombre);
                }
            }

            var historial = movimientos.Select(m => new
            {
                Id = m.Id,
                NombreModelo = modelosDict.ContainsKey(m.IdModelo) ? modelosDict[m.IdModelo] : "Equipo sin especificar",
                EstadoNombre = estadosDict.ContainsKey(m.IdEstado) ? estadosDict[m.IdEstado] : "Sin estado",
                FechaIngreso = DateTime.Now
            }).ToList();

            rptHistorialOrdenes.DataSource = historial;
            rptHistorialOrdenes.DataBind();
            ltrCantOrdenes.Text = historial.Count.ToString();

            var equipos = historial
                .GroupBy(h => h.NombreModelo)
                .Select(g => new
                {
                    NombreModelo = g.Key
                })
                .ToList();

            rptEquiposCliente.DataSource = equipos;
            rptEquiposCliente.DataBind();
            ltrCantEquipos.Text = equipos.Count.ToString();
        }

        protected void btnVolverGrilla_Click(object sender, EventArgs e)
        {
            hfIdClienteSeleccionado.Value = "0";
            MostrarPanel("grilla");
            CargarClientes();
        }

        protected void btnNuevaOrdenCliente_Click(object sender, EventArgs e)
        {
            if (int.TryParse(hfIdClienteSeleccionado.Value, out int idCliente) && idCliente > 0)
            {
                string idEncriptado = FwkCrypto.EncryptQueryString(idCliente.ToString());
                Response.Redirect($"~/NuevaOrden.aspx?ClientId={idEncriptado}", false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }

        protected void btnGuardarCambiosCliente_Click(object sender, EventArgs e)
        {
        }

        protected void btnSeleccionarOrden_Click(object sender, EventArgs e)
        {
            if (int.TryParse(hfIdOrdenSeleccionada.Value, out int idOrden) && idOrden > 0)
            {
                Response.Redirect($"~/Ordenes.aspx?Id={idOrden}", false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }

    }
}