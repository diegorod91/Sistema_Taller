<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Cliente.aspx.cs" Inherits="SolucionBase.Clientes.Cliente" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid">
        <asp:UpdatePanel ID="upClientes" runat="server">
            <ContentTemplate>

                <!-- ========================================== -->
                <!-- PANEL 1: LISTADO / GRILLA DE CLIENTES      -->
                <!-- ========================================== -->
                <asp:Panel ID="pnlGrillaClientes" runat="server">
                    <div class="row mb-3 align-items-center">
                        <div class="col-md-6">
                            <h2 class="m-0 font-weight-bold text-dark">Clientes</h2>
                            <small class="text-muted">Base de clientes del taller.</small>
                        </div>
                        <div class="col-md-6 text-right">
                            <asp:LinkButton ID="BTN_NuevoCliente" runat="server" CssClass="btn btn-info font-weight-bold" OnClick="BTN_NuevoCliente_Click">
                                <i class="fas fa-plus mr-1"></i>Nuevo cliente
                            </asp:LinkButton>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-4">
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text bg-white"><i class="fas fa-search text-muted"></i></span>
                                </div>
                                <input type="text" id="txtBuscarCliente" class="form-control" placeholder="Buscar por nombre, teléfono o email..." onkeyup="filtrarClientes()" />
                            </div>
                        </div>
                    </div>

                    <div class="card card-outline card-success shadow-sm">
                        <div class="card-header bg-success text-white">
                            <h3 class="card-title font-weight-bold mb-0">
                                <i class="fas fa-users mr-2"></i>Clientes (<asp:Literal ID="ltrTotalClientes" runat="server" Text="0"></asp:Literal>)
                            </h3>
                        </div>
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table id="tablaClientes" class="table table-hover mb-0">
                                    <thead class="bg-light text-muted small text-uppercase">
                                        <tr>
                                            <th>Cliente</th>
                                            <th>Contacto</th>
                                            <th>Email</th>
                                            <th class="text-center">Órdenes</th>
                                            <th class="text-right">C. Corriente</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <asp:Repeater ID="rptClientes" runat="server" OnItemCommand="rptClientes_ItemCommand">
                                            <ItemTemplate>
                                                <tr class="fila-cliente" style="cursor: pointer;" onclick="seleccionarFilaCliente(this, '<%# Eval("Id") %>')">
                                                    <td>
                                                        <div class="font-weight-bold text-dark"><%# Eval("Apeynom") %></div>
                                                        <small class="text-muted text-uppercase">
                                                            <%# string.IsNullOrWhiteSpace(Eval("Documento").ToString()) ? "SIN DOC." : Eval("Documento") %>
                                                        </small>
                                                    </td>
                                                    <td class="align-middle"><%# Eval("Telefono") %></td>
                                                    <td class="align-middle"><%# Eval("Email") %></td>
                                                    <td class="align-middle text-center font-weight-bold">
                                                        <%# Eval("CantidadOrdenes") %>

                                                    </td>
                                                    <td class="align-middle text-right font-weight-bold">$ <%# Eval("SaldoCuentaCorriente") %>
                                                    </td>
                                                </tr>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </asp:Panel>

                <!-- ========================================== -->
                <!-- PANEL 2: DETALLE DEL CLIENTE SELECCIONADO  -->
                <!-- ========================================== -->
                <asp:Panel ID="pnlDetalleCliente" runat="server" Visible="false">
                    <div class="row mb-3 align-items-center">
                        <div class="col-sm-8">
                            <nav aria-label="breadcrumb">
                                <ol class="breadcrumb bg-transparent p-0 mb-1">
                                    <li class="breadcrumb-item">
                                        <asp:LinkButton ID="lnkBreadcrumbClientes" runat="server" OnClick="btnVolverGrilla_Click" CausesValidation="false">Clientes</asp:LinkButton>
                                    </li>
                                    <li class="breadcrumb-item active" aria-current="page">
                                        <asp:Literal ID="ltrNombreBreadcrumb" runat="server"></asp:Literal>
                                    </li>
                                </ol>
                            </nav>
                            <h2 class="m-0 font-weight-bold text-dark">
                                <asp:Literal ID="ltrNombreClienteTitulo" runat="server"></asp:Literal>
                            </h2>
                            <span class="text-muted small">
                                <asp:Literal ID="ltrSubtituloEmpresa" runat="server" Text="NO POSEE"></asp:Literal>
                            </span>
                        </div>
                        <div class="col-sm-4 text-right">
                            <asp:LinkButton ID="btnVolverGrilla" runat="server" CssClass="btn btn-outline-secondary mr-2" OnClick="btnVolverGrilla_Click" CausesValidation="false">
                                <i class="fas fa-arrow-left mr-1"></i>Volver
                            </asp:LinkButton>
                            <asp:Button ID="btnNuevaOrdenCliente" runat="server" CssClass="btn btn-info font-weight-bold" Text="+ Nueva orden" OnClick="btnNuevaOrdenCliente_Click" />
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-8">
                            <div class="card card-outline card-success shadow-sm mb-4">
                                <div class="card-header bg-success text-white">
                                    <h3 class="card-title font-weight-bold mb-0">
                                        <i class="fas fa-id-card mr-2"></i>Datos del cliente
                                    </h3>
                                </div>
                                <div class="card-body">
                                    <div class="form-group mb-3">
                                        <label class="text-muted font-weight-bold small">NOMBRE</label>
                                        <asp:TextBox ID="TB_DetalleNombre" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6 form-group mb-3">
                                            <label class="text-muted font-weight-bold small">DNI / CUIT</label>
                                            <asp:TextBox ID="TB_DetalleDocumento" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6 form-group mb-3">
                                            <label class="text-muted font-weight-bold small">EMPRESA</label>
                                            <asp:TextBox ID="TB_DetalleEmpresa" runat="server" CssClass="form-control" Text="NO POSEE"></asp:TextBox>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-6 form-group mb-3">
                                            <label class="text-muted font-weight-bold small">TELÉFONO</label>
                                            <asp:TextBox ID="TB_DetalleTelefono" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6 form-group mb-3">
                                            <label class="text-muted font-weight-bold small">CELULAR</label>
                                            <asp:TextBox ID="TB_DetalleCelular" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>

                                    <div class="form-group mb-3">
                                        <label class="text-muted font-weight-bold small">EMAIL</label>
                                        <asp:TextBox ID="TB_DetalleEmail" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="form-group mb-3">
                                        <label class="text-muted font-weight-bold small">DIRECCIÓN</label>
                                        <asp:TextBox ID="TB_DetalleDireccion" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="row">
                                        <div class="col-md-5 form-group mb-3">
                                            <label class="text-muted font-weight-bold small">LOCALIDAD</label>
                                            <asp:TextBox ID="TB_DetalleLocalidad" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                        <div class="col-md-4 form-group mb-3">
                                            <label class="text-muted font-weight-bold small">PROVINCIA</label>
                                            <asp:TextBox ID="TB_DetalleProvincia" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                        <div class="col-md-3 form-group mb-3">
                                            <label class="text-muted font-weight-bold small">CP</label>
                                            <asp:TextBox ID="TB_DetalleCP" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>

                                    <div class="form-group mb-3">
                                        <label class="text-muted font-weight-bold small">NOTAS</label>
                                        <asp:TextBox ID="TB_DetalleNotas" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2"></asp:TextBox>
                                    </div>

                                    <div class="form-group mb-0 text-center">
                                        <asp:Button ID="btnGuardarCambiosCliente" runat="server" CssClass="btn btn-info btn-block font-weight-bold py-2" Text="Guardar" OnClick="btnGuardarCambiosCliente_Click" />
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="card card-outline card-success shadow-sm mb-4">
                                <div class="card-header bg-success text-white">
                                    <h3 class="card-title font-weight-bold mb-0">Historial de órdenes (<asp:Literal ID="ltrCantOrdenes" runat="server" Text="0"></asp:Literal>)
                                    </h3>
                                </div>
                                <div class="card-body p-0">
                                    <div class="list-group list-group-flush">
                                        <asp:Repeater ID="rptHistorialOrdenes" runat="server">
                                            <ItemTemplate>
                                                <div class="list-group-item list-group-item-action d-flex justify-content-between align-items-center py-2 px-3"
                                                    style="cursor: pointer;"
                                                    onclick="seleccionarOrdenHistorial('<%# Eval("Id") %>')">
                                                    <div>
                                                        <span class="font-weight-bold text-dark">#Nº orden <%# Eval("Id", "{0:D6}") %></span><br />
                                                        <small class="text-uppercase text-muted"><%# Eval("NombreModelo") %></small>
                                                    </div>
                                                    <div class="text-right">
                                                        <span class="badge badge-secondary"><%# Eval("EstadoNombre") %></span><br />
                                                        <small class="text-muted"><%# Convert.ToDateTime(Eval("FechaIngreso")).ToString("dd/MM/yy") %></small>
                                                    </div>
                                                </div>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                        <asp:HiddenField ID="hfIdOrdenSeleccionada" runat="server" Value="0" />
                                        <asp:LinkButton ID="btnSeleccionarOrden" runat="server" OnClick="btnSeleccionarOrden_Click" Style="display: none;"></asp:LinkButton>
                                    </div>
                                </div>
                            </div>

                            <div class="card card-outline card-success shadow-sm mb-4">
                                <div class="card-header bg-success text-white">
                                    <h3 class="card-title font-weight-bold mb-0">Equipos (<asp:Literal ID="ltrCantEquipos" runat="server" Text="0"></asp:Literal>)
                                    </h3>
                                </div>
                                <div class="card-body p-0">
                                    <div class="list-group list-group-flush">
                                        <asp:Repeater ID="rptEquiposCliente" runat="server">
                                            <ItemTemplate>
                                                <div class="list-group-item py-2 px-3 d-flex align-items-center">
                                                    <i class="fas fa-laptop mr-2 text-secondary"></i>
                                                    <span class="font-weight-bold"><%# Eval("NombreModelo") %></span>
                                                    <span class="ml-auto badge badge-light border text-muted"><i class="fas fa-clock mr-1"></i>en taller</span>
                                                </div>
                                            </ItemTemplate>
                                        </asp:Repeater>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>


                <!-- ========================================== -->
                <!-- PANEL 3: ALTA DE NUEVO CLIENTE (MISMA PÁGINA)-->
                <!-- ========================================== -->
                <asp:Panel ID="pnlAltaCliente" runat="server" Visible="false">
                    <div class="row mb-3 align-items-center">
                        <div class="col-sm-8">
                            <h2 class="m-0 font-weight-bold text-dark">Nuevo cliente</h2>
                            <small class="text-muted">Registrar cliente</small>
                        </div>
                        <div class="col-sm-4 text-right">
                            <asp:LinkButton ID="btnCancelarAltaCliente" runat="server" CssClass="btn btn-outline-secondary" OnClick="btnVolverGrilla_Click" CausesValidation="false">
                                <i class="fas fa-arrow-left mr-1"></i>Volver al listado
                            </asp:LinkButton>
                        </div>
                    </div>

                    <div class="card card-outline card-info shadow-sm mb-4">
                        <div class="card-header bg-info text-white">
                            <h3 class="card-title font-weight-bold mb-0">
                                <i class="fas fa-user-plus mr-2"></i>Alta nuevo cliente
                            </h3>
                        </div>
                        <div class="card-body">
                            <div class="form-group mb-3">
                                <label class="text-muted font-weight-bold small">NOMBRE / RAZÓN SOCIAL *</label>
                                <asp:TextBox ID="TB_AltaNombre" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="row">
                                <div class="col-md-6 form-group mb-3">
                                    <label class="text-muted font-weight-bold small">DNI / CUIT</label>
                                    <asp:TextBox ID="TB_AltaDocumento" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="col-md-6 form-group mb-3">
                                    <label class="text-muted font-weight-bold small">TELÉFONO</label>
                                    <asp:TextBox ID="TB_AltaTelefono" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 form-group mb-3">
                                    <label class="text-muted font-weight-bold small">CELULAR / ALTERNATIVO</label>
                                    <asp:TextBox ID="TB_AltaCelular" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <div class="col-md-6 form-group mb-3">
                                    <label class="text-muted font-weight-bold small">EMAIL / Correo Electrónico</label>
                                    <asp:TextBox ID="TB_AltaEmail" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group mb-3">
                                <label class="text-muted font-weight-bold small">DIRECCIÓN</label>
                                <asp:TextBox ID="TB_AltaDireccion" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <asp:Literal ID="ltrMensajeAlta" runat="server"></asp:Literal>

                            <div class="d-flex justify-content-end mt-3">
                                <asp:Button ID="btnGuardarNuevoCliente" runat="server" CssClass="btn btn-success font-weight-bold px-4 mr-2" Text="Guardar cliente" OnClick="BTN_NuevoCliente_Click"/>
                                <asp:Button ID="btnIrNuevaOrdenTrasAlta" runat="server" CssClass="btn btn-info font-weight-bold px-4" Text="+ Nueva orden" Visible="false" OnClick="btnIrNuevaOrdenTrasAlta_Click" />
                            </div>
                        </div>
                    </div>
                </asp:Panel>

                <!-- Controles auxiliares para postback desde la fila -->
                <asp:HiddenField ID="hfIdClienteSeleccionado" runat="server" Value="0" />
                <asp:LinkButton ID="btnSeleccionarCliente" runat="server" OnClick="btnSeleccionarCliente_Click" Style="display: none;"></asp:LinkButton>

            </ContentTemplate>
        </asp:UpdatePanel>
    </div>

    <script type="text/javascript">
       var clienteConfig = {
    hfIdClienteId: '<%= hfIdClienteSeleccionado.ClientID %>',
    btnSeleccionarUniqueId: '<%= btnSeleccionarCliente.UniqueID %>',
    hfIdOrdenId: '<%= hfIdOrdenSeleccionada.ClientID %>',
    btnSeleccionarOrdenUniqueId: '<%= btnSeleccionarOrden.UniqueID %>'
       };
    </script>
    <script src="Cliente.js?v=2"></script>
</asp:Content>
