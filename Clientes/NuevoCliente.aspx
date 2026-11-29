<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="NuevoCliente.aspx.cs" Inherits="SolucionBase.Clientes.NuevoCliente" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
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
                        <asp:TextBox ID="TB_DetalleNombre" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>

                    <div class="row">
                        <div class="col-md-6 form-group mb-3">
                            <label class="text-muted font-weight-bold small">DNI / CUIT</label>
                            <asp:TextBox ID="TB_DetalleDocumento" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                        <div class="col-md-6 form-group mb-3">
                            <label class="text-muted font-weight-bold small">EMPRESA</label>
                            <asp:TextBox ID="TB_DetalleEmpresa" runat="server" CssClass="form-control" ReadOnly="true" Text="NO POSEE"></asp:TextBox>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 form-group mb-3">
                            <label class="text-muted font-weight-bold small">TELÉFONO</label>
                            <asp:TextBox ID="TB_DetalleTelefono" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                        <div class="col-md-6 form-group mb-3">
                            <label class="text-muted font-weight-bold small">CELULAR</label>
                            <asp:TextBox ID="TB_DetalleCelular" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                    </div>

                    <div class="form-group mb-3">
                        <label class="text-muted font-weight-bold small">EMAIL</label>
                        <asp:TextBox ID="TB_DetalleEmail" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>

                    <div class="form-group mb-3">
                        <label class="text-muted font-weight-bold small">DIRECCIÓN</label>
                        <asp:TextBox ID="TB_DetalleDireccion" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>

                    <div class="row">
                        <div class="col-md-5 form-group mb-3">
                            <label class="text-muted font-weight-bold small">LOCALIDAD</label>
                            <asp:TextBox ID="TB_DetalleLocalidad" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                        <div class="col-md-4 form-group mb-3">
                            <label class="text-muted font-weight-bold small">PROVINCIA</label>
                            <asp:TextBox ID="TB_DetalleProvincia" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                        <div class="col-md-3 form-group mb-3">
                            <label class="text-muted font-weight-bold small">CP</label>
                            <asp:TextBox ID="TB_DetalleCP" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                        </div>
                    </div>

                    <div class="form-group mb-3">
                        <label class="text-muted font-weight-bold small">NOTAS</label>
                        <asp:TextBox ID="TB_DetalleNotas" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" ReadOnly="true"></asp:TextBox>
                    </div>

                    <div class="form-group mb-0 text-center">
                        <asp:Button ID="BTN_NuevoCliente" runat="server" CssClass="btn btn-info btn-block font-weight-bold py-2" Text="Guardar" OnClick="BTN_NuevoCliente_Click" />
                    </div>
                </div>
            </div>
        </div>
</asp:Content>
