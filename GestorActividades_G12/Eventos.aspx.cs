using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GestorActividades_G12
{
    public partial class Eventos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarCategorias();
                ListarEventos();
            }
        }

        private void CargarCategorias()
        {
            using (SqlConnection con = Conexion.Conectar())
            {
                SqlCommand cmd = new SqlCommand("SELECT id_categoria, nombre_categoria FROM Categorias", con);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlCategoria.DataSource = dt;
                ddlCategoria.DataTextField = "nombre_categoria";
                ddlCategoria.DataValueField = "id_categoria";
                ddlCategoria.DataBind();
                ddlCategoria.Items.Insert(0, new ListItem("-- Seleccione --", "0"));
            }
        }

        private void ListarEventos()
        {
            using (SqlConnection con = Conexion.Conectar())
            {
                // Query con INNER JOIN para traer el nombre de la categoría
                string query = @"SELECT e.id_evento, e.nombre_evento, c.nombre_categoria, e.cupos_disponibles 
                                 FROM Eventos e INNER JOIN Categorias c ON e.id_categoria = c.id_categoria";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvEventos.DataSource = dt;
                gvEventos.DataBind();
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = Conexion.Conectar())
                {
                    string query = "INSERT INTO Eventos (nombre_evento, id_categoria, cupos_disponibles) VALUES (@nombre, @cat, @cupos)";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@nombre", txtNombreEvento.Text);
                    cmd.Parameters.AddWithValue("@cat", ddlCategoria.SelectedValue);
                    cmd.Parameters.AddWithValue("@cupos", txtCupos.Text);

                    cmd.ExecuteNonQuery(); // Ejecuta el insert
                    ListarEventos(); // Refresca la tabla
                    LimpiarFormulario();
                    Response.Write("<script>alert('¡Evento guardado exitosamente!');</script>");
                }
            }
            catch (Exception ex) { Response.Write("Error: " + ex.Message); }
        }

        protected void gvEventos_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id = Convert.ToInt32(gvEventos.DataKeys[e.RowIndex].Value);
            using (SqlConnection con = Conexion.Conectar())
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Eventos WHERE id_evento = @id", con);
                cmd.Parameters.AddWithValue("@id", id);
                cmd.ExecuteNonQuery();
                ListarEventos();
            }
        }

        private void LimpiarFormulario()
        {
            txtNombreEvento.Text = "";
            txtCupos.Text = "";
            ddlCategoria.SelectedIndex = 0;
        }
    }
}