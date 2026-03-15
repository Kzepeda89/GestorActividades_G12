<%@ Page Title="Inscripciones" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Inscripciones.aspx.cs" Inherits="GestorActividades_G12.Inscripciones" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="padding:20px;">
        <h2>Registro de Participantes</h2>
        
        <div class="card" style="background:#f8f9fa; padding:20px; border-radius:10px; border:1px solid #ddd; margin-bottom:20px;">
            <h4>Nueva Inscripción</h4>
            Carnet: <asp:TextBox ID="txtCarnet" runat="server" placeholder="00-0000-202X"></asp:TextBox>
            Nombre: <asp:TextBox ID="txtEstudiante" runat="server"></asp:TextBox>
            Evento: <asp:DropDownList ID="ddlEventosDisponibles" runat="server"></asp:DropDownList>
            <asp:Button ID="btnInscribir" runat="server" Text="Inscribir Estudiante" OnClick="btnInscribir_Click" BackColor="#27ae60" ForeColor="White" />
        </div>

        <div style="margin-bottom:20px; background:#e9ecef; padding:15px; border-radius:5px;">
            <strong>Buscar por Carnet:</strong>
            <asp:TextBox ID="txtBuscarCarnet" runat="server"></asp:TextBox>
            <asp:Button ID="btnBuscar" runat="server" Text="Filtrar" OnClick="btnBuscar_Click" />
        </div>

        <asp:GridView ID="gvInscripciones" runat="server" AutoGenerateColumns="False" Width="100%" CssClass="table">
            <Columns>
                <asp:BoundField DataField="carnet_estudiante" HeaderText="Carnet" />
                <asp:BoundField DataField="nombre_estudiante" HeaderText="Estudiante" />
                <asp:BoundField DataField="nombre_evento" HeaderText="Actividad" />
                <asp:BoundField DataField="fecha_registro" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy}" />
            </Columns>
            <HeaderStyle BackColor="#880e4f" ForeColor="White" />
        </asp:GridView>
    </div>
</asp:Content>