<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ListadoOrdenes.aspx.cs" Inherits="SolucionBase.Taller.ListadoOrdenes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container-fluid">
        <div class="row">
            <!-- Ingreso al taller (IdEstado = 1) -->
            <div class="col-lg-3 col-6">
                <asp:LinkButton ID="lnkFiltroIngreso" runat="server" OnClick="FiltrarEstado_Click" CommandArgument="1" CssClass="d-block" Style="text-decoration: none;">
                    <div class="small-box bg-info">
                        <div class="inner">
                            <h3 runat="server" id="lblIngresoTaller">0</h3>
                            <p>Ingreso al Taller</p>
                        </div>
                        <div class="icon">
                            <i class="fas fa-box"></i>
                        </div>
                    </div>
                </asp:LinkButton>
            </div>

            <!-- Diagnóstico (IdEstado = 2) -->
            <div class="col-lg-3 col-6">
                <asp:LinkButton ID="lnkFiltroDiagnostico" runat="server" OnClick="FiltrarEstado_Click" CommandArgument="2" CssClass="d-block" Style="text-decoration: none;">
                    <div class="small-box bg-warning">
                        <div class="inner">
                            <h3 runat="server" id="lblDiagnostico">0</h3>
                            <p>En Diagnóstico</p>
                        </div>
                        <div class="icon">
                            <i class="fas fa-search"></i>
                        </div>
                    </div>
                </asp:LinkButton>
            </div>

            <!-- Pendiente de respuesta (IdEstado = 3) -->
            <div class="col-lg-3 col-6">
                <asp:LinkButton ID="lnkFiltroPendiente" runat="server" OnClick="FiltrarEstado_Click" CommandArgument="3" CssClass="d-block" Style="text-decoration: none;">
                    <div class="small-box bg-danger">
                        <div class="inner">
                            <h3 runat="server" id="lblPendienteRespuesto">0</h3>
                            <p>A la espera de repuesto</p>
                        </div>
                        <div class="icon">
                            <i class="fas fa-clock"></i>
                        </div>
                    </div>
                </asp:LinkButton>
            </div>

            <!-- Entregado (IdEstado = 4) -->
            <div class="col-lg-3 col-6">
                <asp:LinkButton ID="lnkFiltroEntregado" runat="server" OnClick="FiltrarEstado_Click" CommandArgument="4" CssClass="d-block" Style="text-decoration: none;">
                    <div class="small-box bg-success">
                        <div class="inner">
                            <h3 runat="server" id="lblEntregado">0</h3>
                            <p>Entregados</p>
                        </div>
                        <div class="icon">
                            <i class="fas fa-check-circle"></i>
                        </div>
                    </div>
                </asp:LinkButton>
            </div>
        </div>

        <!-- Botón opcional para quitar el filtro y ver todas las órdenes -->
        <div class="row mb-3">
            <div class="col-12">
                <asp:LinkButton ID="btnLimpiarFiltro" runat="server" OnClick="btnLimpiarFiltro_Click" CssClass="btn btn-secondary btn-sm">
                <i class="fas fa-sync-alt"></i> Ver todas las órdenes
                </asp:LinkButton>
            </div>
        </div>
    </div>

    <%--=========
        Inicio de la parte de la grilla
        ======== --%>

    <div class="card card-outline card-primary">
        <div class="card-header">
            <h3 class="card-title">Listado de Órdenes de Reparación</h3>
            <div class="card-tools">
                <a href="NuevaOrden.aspx" class="btn btn-primary btn-sm">
                    <i class="fa fa-plus"></i>Nueva Orden
                </a>
            </div>
        </div>
        <div class="card-body">
            <asp:GridView ID="gvOrdenes" runat="server" EmptyDataText="no posee detalle de diagnostico realizado" CssClass="table table-bordered table-striped table-hover"
                AutoGenerateColumns="false" UseAccessibleHeader="true" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="IdOrden" HeaderText="N° Orden" DataFormatString="{0:D6}" />
                    <asp:BoundField DataField="FechaIngreso" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy}" />
                    <asp:BoundField DataField="NombreCliente" HeaderText="Cliente" />
                    <asp:BoundField DataField="ModeloEquipo" HeaderText="Equipo / Modelo" />

                    <asp:TemplateField HeaderText="Estado">
                        <ItemTemplate>
                            <span class="badge bg-info"><%# Eval("Estado") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Acciones">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnEditar" runat="server" CssClass="btn btn-warning btn-sm"
                                CommandArgument='<%# Eval("IdOrden") %>' OnClick="btnEditar_Click" ToolTip="Editar / Ver Detalle">
                                  <i class="fas fa-pencil-alt"></i>
                            </asp:LinkButton>

                            <a href='<%# "https://wa.me/" + Eval("TelefonoLimpio") + "?text=Hola%20" + Eval("NombreCliente") + ",%20te%20escribimos%20de%20RD%20solution's%20por%20tu%20orden%20N°%20" + Eval("IdOrden") %>'
                                target="_blank" class="btn btn-success btn-sm" title="Enviar WhatsApp">
                                <i class="fab fa-whatsapp"></i>
                            </a>
                            <!-- Botón con imagen para Cambiar Estado -->
                            <asp:ImageButton ID="btnCambiarEstado" runat="server" ImageUrl="~/dist/img/Estado_Conexion1.png"
                                CommandName="CambiarEstado" CommandArgument='<%# Eval("IdOrden") %>'
                                OnCommand="btnCambiarEstado_Command" ToolTip="Cambiar Estado"
                                Width="24px" Height="24px" Style="vertical-align: middle; display: inline-block; margin-bottom: 2px;" />

                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <!-- Modal Cambiar Estado -->
    <div class="modal fade" id="modalCambiarEstado" tabindex="-1" role="dialog" aria-labelledby="modalCambiarEstadoLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header bg-info text-white">
                    <h5 class="modal-title" id="modalCambiarEstadoLabel">
                        <i class="fas fa-sync-alt"></i>&nbsp;Modificar Estado de la Orden
                    </h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <!-- HiddenField para retener el ID de la orden que se está modificando -->
                    <asp:HiddenField ID="hfIdOrdenModal" runat="server" />

                    <div class="form-group">
                        <label for="ddlEstadosModal">Seleccione el nuevo estado:</label>
                        <asp:DropDownList ID="ddlEstadosModal" runat="server" CssClass="form-control select2-modal" ClientIDMode="Static">
                        </asp:DropDownList>
                    </div>
                    <!-- Contenedor del campo de texto de la tarea (inicialmente oculto con style="display:none;") -->
                    <div class="form-group" id="divTareaRealizada" style="display: none;">
                        <label for="txtTareaRealizadaEstado">Tarea Realizada / Diagnóstico Técnico:</label>
                        <asp:TextBox ID="txtTareaRealizadaEstado" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Describa brevemente lo realizado o diagnosticado..."></asp:TextBox>
                    </div>
                    <asp:Label ID="LBL_Error" Text="" runat="server"  ForeColor="Red"/>
                </div>
                <div class="modal-footer">
                    <!-- Botón Cancelar -->
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">
                        Cancelar
                    </button>
                    <!-- Botón Modificar / Guardar -->
                    <asp:Button ID="btnModificarEstado" runat="server" CssClass="btn btn-primary"
                        Text="Modificar" OnClick="btnModificarEstado_Click" OnClientClick="return validarYGuardarCambioEstado();" />
                </div>
            </div>
        </div>
    </div>
    <!-- Modal Editar Orden -->
    <div class="modal fade" id="modalEditarOrden" tabindex="-1" role="dialog" aria-labelledby="modalEditarOrdenLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg" role="document">
            <!-- modal-lg por si necesitas más espacio para los campos -->
            <div class="modal-content">
                <div class="modal-header bg-warning text-dark">
                    <h5 class="modal-title" id="modalEditarOrdenLabel">
                        <i class="fas fa-pencil-alt"></i>&nbsp;Editar Orden de Trabajo
                    </h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <asp:HiddenField ID="hfIdOrdenEditar" runat="server" />
                    <div class="row">
                        <div class="col-md-6 form-group">
                            <label>Cliente:</label>
                            <asp:Label ID="LBL_Cliente" Text="" runat="server" />
                        </div>
                        <div class="col-md-6 form-group">
                            <label>DNI / Documento</label>
                            <asp:Label ID="LBL_DNI" Text="" runat="server" />
                            <%--<asp:TextBox ID="TB_DNI" runat="server" CssClass="form-control" Placeholder="Ej: 12345678"></asp:TextBox>--%>
                        </div>
                    </div>
                    <%--<asp:TextBox ID="txtClienteEditar" runat="server" CssClass="form-control" Enabled="false"></asp:TextBox>--%>
                    <div class="row">
                        <div class="col-md-6 form-group">
                            <label>Dirección</label>
                            <asp:Label ID="LBL_Direccion" Text="" runat="server" />
                            <%--<asp:TextBox ID="TB_Direccion" runat="server" CssClass="form-control"></asp:TextBox>--%>
                        </div>
                        <div class="col-md-6 form-group">
                            <label>Telefono Principal</label>
                            <asp:Label ID="LBL_TelPrincipal" Text="" runat="server" />
                            <%--<asp:TextBox ID="TB_Principal" runat="server" CssClass="form-control"></asp:TextBox>--%>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 form-group">
                            <label>Telefono Secundario</label>
                            <asp:Label ID="LBL_TelSecundario" Text="" runat="server" />
                            <%--<asp:TextBox ID="TB_Secundario" runat="server" CssClass="form-control"></asp:TextBox>--%>
                        </div>
                        <div class="col-md-6 form-group mb-0">
                            <label>Equipo / Modelo:</label>
                            <asp:Label ID="LBL_EquipoEditar" Text="" runat="server" />
                            <%--<asp:TextBox ID="TB_Correo" runat="server" CssClass="form-control" Placeholder="Ej: juan.perez@example.com"></asp:TextBox>--%>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-12 form-group">
                            <label>Correo Electrónico (Opcional)</label>
                            <asp:Label ID="LBL_Correo" Text="" runat="server" CssClass="d-block text-muted" />
                        </div>
                        <!-- Dejamos el espacio libre o para otro campo si lo necesitas, o lo expandimos a 12 si prefieres -->
                    </div>
                    <div class="row">
                        <div class="col-md-12 form-group">
                            <label>Cambiar Equipo:</label>
                            <asp:DropDownList ID="ddlModeloEditar" runat="server" CssClass="form-control select2-modal"
                                DataTextField="Nombre" DataValueField="Id">
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="row">

                        <div class="col-md-12 form-group">
                            <label>Falla reportada por el cliente:</label>
                            <asp:TextBox ID="txtFallaEditar" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                        </div>
                    </div>
                    <%--</div>--%>
                    <div class="row">
                        <div class="col-md-12 form-group">
                            <label class="control-label" style="font-weight: bold;">Historial de Tareas (Diagnostico Realizado)</label>
                            <%--<div class="form-group mb-2">--%>
                            <!-- Eliminamos el div con borde y dejamos la grilla directamente ocupando el 100% -->
                            <asp:GridView ID="gvHistorialTareas" runat="server" CssClass="table table-striped table-bordered table-condensed mb-0" Width="100%" AutoGenerateColumns="False">
                                <HeaderStyle CssClass="active" />
                                <Columns>
                                    <asp:BoundField DataField="FechaRegistro" HeaderText="Fecha y hora" DataFormatString="{0:dd/MM/yyyy HH:mm}"></asp:BoundField>
                                    <asp:BoundField DataField="DescripcionTarea" HeaderText="Tarea / Observación"></asp:BoundField>
                                    <asp:BoundField DataField="Usuario" HeaderText="Realizado Por"></asp:BoundField>
                                </Columns>
                            </asp:GridView>
                            <%--</div>--%>
                        </div>
                    </div>

                </div>





                <div class="modal-footer">
                    <!-- Botón Cancelar -->
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">
                        Cancelar
                    </button>
                    <!-- Botón Guardar Cambios -->
                    <asp:Button ID="btnGuardarEdicion" runat="server" CssClass="btn btn-primary" Text="Guardar Cambios" OnClick="btnGuardarEdicion_Click" />
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
    // @ts-nocheck
    document.addEventListener("DOMContentLoaded", function () {
        $(document).on('change', '#ddlEstadosModal', function () {
            var estadoSeleccionado = $(this).val();
            var estadosConNota = ['2', '3', '4']; 

            if (estadosConNota.includes(estadoSeleccionado)) {
                $('#divTareaRealizada').slideDown('fast');
            } else {
                $('#divTareaRealizada').slideUp('fast');   
                $('#<%= txtTareaRealizadaEstado.ClientID %>').val(''); 
            }
        });
    });
    </script>
    <script type="text/javascript">
    var idLabelError = '<%= LBL_Error.ClientID %>';
    </script>
    <script src="ListadoOrdenes.js?v=1"></script>
    
</asp:Content>
