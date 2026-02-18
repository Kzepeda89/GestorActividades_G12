<%@ Page Title="Inscripciones" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Inscripciones.aspx.cs" Inherits="GestorActividades_G12.Inscripciones" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-container { background: #fff; padding: 25px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        .titulo-seccion { color: #2c3e50; font-weight: bold; border-left: 5px solid #3498db; padding-left: 10px; margin-bottom: 20px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="form-container">
        <h2 class="titulo-seccion">Inscripción de Participantes</h2>
        
        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px;">
            <div>
                <label>Carnet del Estudiante:</label>
                <asp:TextBox ID="txtCarnet" runat="server" placeholder="00-0000-0000" Width="100%"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvCarnet" runat="server" ControlToValidate="txtCarnet" 
                    ErrorMessage="* Carnet requerido" ForeColor="Red" Display="Dynamic" ValidationGroup="vgInscripcion"></asp:RequiredFieldValidator>
            </div>
            <div>
                <label>Seleccionar Actividad:</label>
                <asp:DropDownList ID="ddlEventoInscripcion" runat="server" Width="100%">
                    <asp:ListItem Text="-- Seleccione un evento --" Value=""></asp:ListItem>
                    <asp:ListItem Text="Torneo de Ajedrez" Value="1"></asp:ListItem>
                    <asp:ListItem Text="Taller de Oratoria" Value="2"></asp:ListItem>
                    <asp:ListItem Text="Canto Tipo Bad Bunny" Value="1"></asp:ListItem>
                    <asp:ListItem Text="Torneo de Chibolas" Value="1"></asp:ListItem>
                    <asp:ListItem Text="Torneo de Trompo" Value="1"></asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvEvento" runat="server" ControlToValidate="ddlEventoInscripcion" InitialValue=""
                    ErrorMessage="* Seleccione un evento" ForeColor="Red" Display="Dynamic" ValidationGroup="vgInscripcion"></asp:RequiredFieldValidator>
            </div>
        </div>

        <asp:Button ID="btnInscribir" runat="server" Text="Confirmar Inscripción" ValidationGroup="vgInscripcion"
            Style="background:#3498db; color:white; border:none; padding:10px 20px; border-radius:5px; cursor:pointer;" />

        <hr style="margin: 30px 0;" />

        <h3>Listado de Inscritos Recientemente</h3>
        <asp:GridView ID="gvInscripciones" runat="server" AutoGenerateColumns="False" Width="100%" CellPadding="10" ForeColor="#333" GridLines="None">
            <Columns>
                <asp:BoundField DataField="Carnet" HeaderText="Carnet" />
                <asp:BoundField DataField="Estudiante" HeaderText="Nombre Completo" />
                <asp:BoundField DataField="Evento" HeaderText="Evento Inscrito" />
                <asp:BoundField DataField="Fecha" HeaderText="Fecha Inscripción" />
            </Columns>
            <HeaderStyle BackColor="#34495e" ForeColor="White" Font-Bold="true" />
            <RowStyle BackColor="#f9f9f9" />
        </asp:GridView>
    </div>
</asp:Content>