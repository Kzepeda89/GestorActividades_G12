using System;
using System.Web.UI;

namespace GestorActividades_G12
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Opcional: Si ya hay sesión, mandarlo directo al inicio
            if (Session["UsuarioLogueado"] != null)
            {
                Response.Redirect("Default.aspx");
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // Validamos que los RequiredFieldValidator del diseño den permiso
            if (Page.IsValid)
            {
                // Requisito Entrega 1: Uso de Sesión
                // Guardamos el texto del TextBox de usuario
                Session["UsuarioLogueado"] = txtUsuario.Text;

                // Redirigimos a la pantalla principal
                Response.Redirect("Default.aspx");
            }
        }
    }
}