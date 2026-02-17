<%@ Page Title="Certificaciones" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Certificaciones.aspx.cs" Inherits="GestorActividades_G12.Certificaciones" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .cert-panel { background: #fdfdfd; padding: 25px; border: 1px dashed #2980b9; border-radius: 10px; }
        .badge-success { background: #27ae60; color: white; padding: 5px 10px; border-radius: 15px; font-size: 0.8em; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="cert-panel">
        <h2 style="color: #2c3e50;">Generación de Certificaciones</h2>
        <p>En esta sección se validan las participaciones para emitir certificados de finalización.</p>
        <hr />

        <div style="margin-bottom: 20px;">
            <label>Filtrar por Carnet:</label>
            <asp:TextBox ID="txtFiltroCarnet" runat="server" placeholder="Ingrese carnet para buscar..."></asp:TextBox>
            <asp:Button ID="btnBuscar" runat="server" Text="Buscar" Style="background:#2980b9; color:white; border:none; padding:5px 15px; cursor:pointer;" />
        </div>

        <asp:GridView ID="gvCertificados" runat="server" AutoGenerateColumns="False" Width="100%" CellPadding="10" GridLines="Horizontal" BorderColor="#eee">
            <Columns>
                <asp:BoundField DataField="Estudiante" HeaderText="Participante" />
                <asp:BoundField DataField="Evento" HeaderText="Actividad" />
                <asp:TemplateField HeaderText="Estado">
                    <ItemTemplate>
                        <span class="badge-success">Completado</span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Acción">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkCert" runat="server" Text="Descargar PDF" ForeColor="#2980b9" OnClientClick="alert('Generando Certificado...'); return false;" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <HeaderStyle BackColor="#f8f9fa" ForeColor="#333" Font-Bold="true" />
        </asp:GridView>
    </div>
</asp:Content>