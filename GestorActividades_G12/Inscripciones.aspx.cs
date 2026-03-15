using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace GestorActividades_G12
{
    public partial class Inscripciones : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarEventos();
                ListarInscripciones(""); // Carga todo al inicio
            }
        }

        private void CargarEventos()
        {
            using (SqlConnection con = Conexion.Conectar())
            {
                SqlCommand cmd = new SqlCommand("SELECT id_evento, nombre_evento FROM Eventos", con);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                ddlEventosDisponibles.DataSource = dt;
                ddlEventosDisponibles.DataTextField = "nombre_evento";
                ddlEventosDisponibles.DataValueField = "id_evento";
                ddlEventosDisponibles.DataBind();
                ddlEventosDisponibles.Items.Insert(0, new ListItem("-- Seleccione Evento --", "0"));
            }
        }

        private void ListarInscripciones(string filtro)
        {
            using (SqlConnection con = Conexion.Conectar())
            {
                string query = @"SELECT i.carnet_estudiante, i.nombre_estudiante, e.nombre_evento, i.fecha_registro 
                                 FROM Inscripciones i INNER JOIN Eventos e ON i.id_evento = e.id_evento";

                // Aplicamos el filtro si el usuario escribió algo
                if (!string.IsNullOrEmpty(filtro))
                {
                    query += " WHERE i.carnet_estudiante LIKE @filtro";
                }

                SqlCommand cmd = new SqlCommand(query, con);
                if (!string.IsNullOrEmpty(filtro))
                {
                    cmd.Parameters.AddWithValue("@filtro", "%" + filtro + "%");
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvInscripciones.DataSource = dt;
                gvInscripciones.DataBind();
            }
        }

        protected void btnInscribir_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = Conexion.Conectar())
            {
                string query = "INSERT INTO Inscripciones (carnet_estudiante, nombre_estudiante, id_evento) VALUES (@carnet, @nom, @idv)";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@carnet", txtCarnet.Text);
                cmd.Parameters.AddWithValue("@nom", txtEstudiante.Text);
                cmd.Parameters.AddWithValue("@idv", ddlEventosDisponibles.SelectedValue);
                cmd.ExecuteNonQuery();
                ListarInscripciones("");
            }
        }

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            ListarInscripciones(txtBuscarCarnet.Text); // Ejecuta el filtro
        }
    }
}