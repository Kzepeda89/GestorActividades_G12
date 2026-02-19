using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GestorActividades_G12
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }

        protected void lnkCerrarSesion_Click(object sender, EventArgs e)
        {
           
            // 1. Limpiamos las variables de sesión guardadas
            Session.Clear();

            // 2. Finalizamos la sesión actual en el servidor
            Session.Abandon();

            // 3. Redirigimos al Login para obligar a autenticarse de nuevo
            Response.Redirect("Login.aspx");
        }
    }
}