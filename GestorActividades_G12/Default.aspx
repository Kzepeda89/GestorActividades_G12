<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="GestorActividades_G12.Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div style="background-color: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); margin-top: 20px; font-family: Segoe UI, Tahoma, Geneva, Verdana, sans-serif;">
    <h1 style="color: #2c3e50; border-bottom: 2px solid #3498db; padding-bottom: 10px;">
        Gestor de Actividades Extracurriculares
    </h1>
    <p style="font-size: 1.2em; color: #34495e;">
        <asp:Label ID="lblBienvenida" runat="server" Text=""></asp:Label>
    </p>
    <div style="margin-top: 20px; display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
        <div style="background: #ecf0f1; padding: 15px; border-left: 5px solid #27ae60;">
            <strong>Próximos Eventos:</strong> 3 activos
        </div>
        <div style="background: #ecf0f1; padding: 15px; border-left: 5px solid #f39c12;">
            <strong>Inscripciones:</strong> 12 pendientes
        </div>
    </div>
</div>
</asp:Content>
