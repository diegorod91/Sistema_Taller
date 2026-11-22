using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Utilities;
using BOL.Entidades;
using ListadoCliente = BOL.Entidades.Cliente;

namespace SolucionBase.Clientes
{
    public partial class Cliente : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Ejemplo de recepción de ID por QueryString encriptado
                if (Request.QueryString["Id"] != null)
                {
                    try
                    {
                        string idDesencriptado = FwkCrypto.DecryptQueryString(Request.QueryString["Id"]);
                        int idCliente = Convert.ToInt32(idDesencriptado);
                        CargarDatosCliente(idCliente);
                    }
                    catch
                    {
                        // Manejo de error si el link es inválido
                        Response.Redirect("ListadoClientes.aspx");
                    }
                }
            }
            CargarClientes();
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
                SaldoCuentaCorriente = "0" // Ajustar cuando tengas el campo/cálculo de C. Corriente
            }).ToList();

            rptClientes.DataSource = datosGrilla;
            rptClientes.DataBind();

            ltrTotalClientes.Text = listaClientes != null ? listaClientes.Count.ToString() : "0";
        }

        private void CargarHistorialYEquipos(int idCliente, ListadoCliente cliente)
        {
            var movimientos = cliente?.Registro_Movimientos?
                .OrderByDescending(m => m.Id)
                .ToList() ?? new List<Registro_Movimientos>();

            // IDs únicos de modelos (si IdModelo es int?, usá .Where(x => x.HasValue).Select(x => x.Value))
            var idsModelos = movimientos
                .Select(m => m.IdModelo)
                .Distinct()
                .ToList();

            // Diccionario IdModelo -> Nombre usando GetModeloById solo por los IDs presentes
            var modelosDict = new Dictionary<int, string>();
            foreach (var idMod in idsModelos)
            {
                var mod = Modelo.GetModeloById(idMod);
                if (mod != null && !modelosDict.ContainsKey(idMod))
                {
                    modelosDict.Add(idMod, mod.Nombre);
                }
            }

            // 1. Historial de órdenes
            var historial = movimientos.Select(m => new
            {
                Id = m.Id,
                NombreModelo = modelosDict.ContainsKey(m.IdModelo) ? modelosDict[m.IdModelo] : "Equipo sin especificar",
                EstadoNombre = "Sin revisar", // Ajustar si tenés campo/estado en movimiento
                FechaIngreso = DateTime.Now // Ajustar al nombre real de la propiedad de fecha si existe en movimiento
            }).ToList();

            rptHistorialOrdenes.DataSource = historial;
            rptHistorialOrdenes.DataBind();
            ltrCantOrdenes.Text = historial.Count.ToString();

            // 2. Equipos del cliente (agrupados por modelo)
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
        private void CargarDatosCliente(int idCliente)
        {
            ListadoCliente cliente = ListadoCliente.ObtenerPorId(idCliente);
            if (cliente != null)
            {
                // Cargar Campos Principales
                ltrNombreBreadcrumb.Text = cliente.Apeynom;
                ltrNombreClienteTitulo.Text = cliente.Apeynom;

                TB_DetalleNombre.Text = cliente.Apeynom;
                TB_DetalleDocumento.Text = cliente.Documento;
                TB_DetalleTelefono.Text = cliente.Telefono;
                TB_DetalleCelular.Text = cliente.Telefono_Alternativo;
                TB_DetalleEmail.Text = cliente.Email;
                TB_DetalleDireccion.Text = cliente.Domicilio;

                // Si tienes campos adicionales en tu entidad Cliente (Localidad, Provincia, CP, Notas), los asignas aquí:
                // TB_DetalleLocalidad.Text = cliente.Localidad;
                // etc.
                CargarHistorialYEquipos(idCliente, cliente);
                // Cargar Historial de Órdenes del cliente (ejemplo de método que deberías tener en tu BOL)
                // List<Registro_Movimientos> ordenes = Registro_Movimientos.GetByClienteId(idCliente);
                // rptHistorialOrdenes.DataSource = ordenes;
                // rptHistorialOrdenes.DataBind();
                // ltrCantOrdenes.Text = ordenes.Count.ToString();

                // Cargar Equipos del cliente
                // List<Modelo> equipos = ... 
                // rptEquiposCliente.DataSource = equipos;
                // rptEquiposCliente.DataBind();
                // ltrCantEquipos.Text = equipos.Count.ToString();
            }
        }

        protected void btnNuevaOrdenCliente_Click(object sender, EventArgs e)
        {
            // Redirigir a NuevaOrden.aspx pasando el cliente preseleccionado si lo deseas
            int idCliente = Convert.ToInt32(FwkCrypto.DecryptQueryString(Request.QueryString["Id"]));
            string idEnc = FwkCrypto.EncryptQueryString(idCliente.ToString());
            Response.Redirect($"NuevaOrden.aspx?ClientId={idEnc}");
        }

        protected void btnGuardarCambiosCliente_Click(object sender, EventArgs e)
        {
            // Lógica para actualizar los datos si decides habilitar la edición en esta vista
        }

        protected void btnSeleccionarCliente_Click(object sender, EventArgs e)
        {
            if (int.TryParse(hfIdClienteSeleccionado.Value, out int idCliente) && idCliente > 0)
            {
                CargarDatosCliente(idCliente);
                pnlGrillaClientes.Visible = false;
                pnlDetalleCliente.Visible = true;
            }
        }

        protected void lnkBreadcrumbClientes_Click(object sender, EventArgs e)
        {

        }

        protected void btnVolverGrilla_Click(object sender, EventArgs e)
        {
            pnlDetalleCliente.Visible = false;
            pnlGrillaClientes.Visible = true;
            hfIdClienteSeleccionado.Value = "0";
        }

        protected void btnNuevoClienteListado_Click(object sender, EventArgs e)
        {
            Response.Redirect("NuevaOrden.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        protected void rptClientes_ItemCommand(object source, RepeaterCommandEventArgs e)
        {

        }
    }
}
