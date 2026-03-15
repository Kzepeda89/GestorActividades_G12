<%@ Page Title="Gestión de Eventos" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Eventos.aspx.cs" Inherits="GestorActividades_G12.Eventos" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .contenedor-eventos { padding: 20px; font-family: 'Segoe UI', sans-serif; }
        .card-registro { background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); border: 1px solid #e0e0e0; margin-bottom: 30px; }
        .form-group { margin-bottom: 15px; }
        .input-control { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        .btn-primario { background-color: #27ae60; color: white; padding: 10px; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; width: 100%; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="contenedor-eventos">
        <h2 style="color: #2c3e50;">Administración de Actividades</h2>
        
        <div class="card-registro">
            <h4 style="color: #2980b9;">Registro de Nueva Actividad</h4>
            
            <div class="form-group">
                <label>Nombre del Evento:</label>
                <asp:TextBox ID="txtNombreEvento" runat="server" CssClass="input-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombreEvento" 
                    ErrorMessage="* Obligatorio" ForeColor="Red" ValidationGroup="vgEventos" Display="Dynamic" />
            </div>

            <div class="form-group">
                <label>Categoría:</label>
                <asp:DropDownList ID="ddlCategoria" runat="server" CssClass="input-control"></asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvCat" runat="server" ControlToValidate="ddlCategoria" InitialValue="0"
                    ErrorMessage="* Seleccione una" ForeColor="Red" ValidationGroup="vgEventos" Display="Dynamic" />
            </div>

            <div class="form-group">
                <label>Cupos:</label>
                <asp:TextBox ID="txtCupos" runat="server" CssClass="input-control" TextMode="Number"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvCupos" runat="server" ControlToValidate="txtCupos" 
                    ErrorMessage="* Obligatorio" ForeColor="Red" ValidationGroup="vgEventos" Display="Dynamic" />
            </div>

            <asp:Button ID="btnGuardar" runat="server" Text="Registrar Actividad" CssClass="btn-primario" 
                ValidationGroup="vgEventos" OnClick="btnGuardar_Click" />
        </div>

        <h3>Listado Oficial de Eventos</h3>
        <asp:GridView ID="gvEventos" runat="server" AutoGenerateColumns="False" Width="100%" CssClass="table" 
            DataKeyNames="id_evento" OnRowDeleting="gvEventos_RowDeleting">
            <Columns>
                <asp:BoundField DataField="id_evento" HeaderText="ID" />
                <asp:BoundField DataField="nombre_evento" HeaderText="Evento" />
                <asp:BoundField DataField="nombre_categoria" HeaderText="Categoría" />
                <asp:BoundField DataField="cupos_disponibles" HeaderText="Cupos" />
                <asp:CommandField ShowDeleteButton="True" DeleteText="Eliminar" ControlStyle-ForeColor="Red" />
            </Columns>
            <HeaderStyle BackColor="#2c3e50" ForeColor="White" />
        </asp:GridView>
    </div>
</asp:Content>