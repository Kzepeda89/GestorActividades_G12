<%@ Page Title="Gestión de Eventos" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Eventos.aspx.cs" Inherits="GestorActividades_G12.Eventos" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .contenedor-eventos { padding: 20px; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .card-registro { background: #ffffff; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); border: 1px solid #e0e0e0; margin-bottom: 30px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; color: #333; }
        .input-control { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        .btn-primario { background-color: #27ae60; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; width: 100%; }
        .btn-primario:hover { background-color: #219150; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="contenedor-eventos">
        <h2 style="color: #2c3e50;">Administración de Actividades</h2>
        <p>Complete el formulario para dar de alta un nuevo evento extracurricular.</p>
        <hr />

        <div class="card-registro">
            <h4 style="margin-top: 0; color: #2980b9;">Registro de Nueva Actividad</h4>
            
            <div class="form-group">
                <label>Nombre del Evento:</label>
                <asp:TextBox ID="txtNombreEvento" runat="server" CssClass="input-control" placeholder="Ej: Torneo de Ajedrez 2026"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombreEvento" 
                    ErrorMessage="* El nombre es obligatorio" ForeColor="Red" Display="Dynamic" ValidationGroup="vgEventos"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label>Categoría de la Actividad:</label>
                <asp:DropDownList ID="ddlCategoria" runat="server" CssClass="input-control">
                    <asp:ListItem Text="-- Seleccione una opción --" Value=""></asp:ListItem>
                    <asp:ListItem Text="Deportes" Value="Deportes"></asp:ListItem>
                    <asp:ListItem Text="Cultura y Arte" Value="Cultura"></asp:ListItem>
                    <asp:ListItem Text="Académico" Value="Académico"></asp:ListItem>
                    <asp:ListItem Text="Social / Voluntariado" Value="Social"></asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvCategoria" runat="server" ControlToValidate="ddlCategoria" InitialValue=""
                    ErrorMessage="* Seleccione una categoría" ForeColor="Red" Display="Dynamic" ValidationGroup="vgEventos"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label>Cupos Disponibles:</label>
                <asp:TextBox ID="txtCupos" runat="server" CssClass="input-control" TextMode="Number" placeholder="Ej: 50"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvCupos" runat="server" ControlToValidate="txtCupos" 
                    ErrorMessage="* Ingrese la cantidad de cupos" ForeColor="Red" Display="Dynamic" ValidationGroup="vgEventos"></asp:RequiredFieldValidator>
            </div>

            <asp:Button ID="btnGuardar" runat="server" Text="Registrar Actividad" CssClass="btn-primario" ValidationGroup="vgEventos" />
        </div>

        <h3 style="color: #2c3e50;">Eventos en el Sistema</h3>
        <asp:GridView ID="gvEventos" runat="server" AutoGenerateColumns="False" Width="100%" CellPadding="12" ForeColor="#333" GridLines="None" style="border: 1px solid #ddd; border-radius: 5px; overflow: hidden;">
            <AlternatingRowStyle BackColor="#f9f9f9" />
            <Columns>
                <asp:BoundField DataField="Nombre" HeaderText="Actividad Extracurricular" HeaderStyle-HorizontalAlign="Left" />
                <asp:BoundField DataField="Tipo" HeaderText="Categoría" HeaderStyle-HorizontalAlign="Left" />
                <asp:BoundField DataField="Cupos" HeaderText="Cupos" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center" />
                <asp:BoundField DataField="Estado" HeaderText="Estado" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center" />
            </Columns>
            <HeaderStyle BackColor="#2c3e50" Font-Bold="True" ForeColor="White" />
            <RowStyle BackColor="White" />
        </asp:GridView>
    </div>
</asp:Content>