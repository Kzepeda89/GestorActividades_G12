using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GestorActividades_G12
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        
            // Verificamos si existe la sesión
            if (Session["UsuarioLogueado"] != null)
            {
                string nombreUsuario = Session["UsuarioLogueado"].ToString();
                lblBienvenida.Text = "¡Qué onda, <strong>" + nombreUsuario + "</strong>! Bienvenido al panel de administración del Grupo 12.";
            }
            else
            {
                // Si alguien intenta entrar por la mala, lo mandamos al login
                Response.Redirect("Login.aspx");
            }
        }
    }
    
}