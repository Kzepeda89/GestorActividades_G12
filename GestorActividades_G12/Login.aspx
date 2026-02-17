<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="GestorActividades_G12.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div style="max-width: 400px; margin: 50px auto; padding: 20px; border: 1px solid #ccc; border-radius: 10px; font-family: Arial; background-color: #f9f9f9;">
        <h2 style="text-align: center; color: #2c3e50;">Acceso al Sistema</h2>
        <p style="text-align: center; font-size: 12px;">Gestor de Actividades Extracurriculares</p>
        <hr />
        
        <div style="margin-bottom: 15px;">
            <label>Usuario (Carnet):</label>
            <asp:TextBox ID="txtUsuario" runat="server" Style="width:100%; padding:8px; box-sizing:border-box;" placeholder="Ej: 29-1757-2015"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvUsuario" runat="server" ControlToValidate="txtUsuario" 
                ErrorMessage="* El usuario es requerido" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div style="margin-bottom: 15px;">
            <label>Contraseña:</label>
            <asp:TextBox ID="txtPass" runat="server" Style="width:100%; padding:8px; box-sizing:border-box;" TextMode="Password" placeholder="********"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPass" 
                ErrorMessage="* La contraseña es requerida" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div style="text-align: center;">
            <asp:Button ID="btnLogin" runat="server" Text="Iniciar Sesión" OnClick="btnLogin_Click" 
                Style="background-color: #2c3e50; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; width: 100%;" />
        </div>
    </div>
</asp:Content>