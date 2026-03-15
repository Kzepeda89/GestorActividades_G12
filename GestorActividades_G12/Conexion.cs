using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;

namespace GestorActividades_G12
{
    public class Conexion
    {
        // Accedemos a la cadena que acabamos de configurar en el Web.config
        private static string cadena = ConfigurationManager.ConnectionStrings["CadenaConexion"].ConnectionString;

        // Método para abrir la conexión
        public static SqlConnection Conectar()
        {
            SqlConnection cn = new SqlConnection(cadena);
            if (cn.State == ConnectionState.Closed)
            {
                cn.Open();
            }
            return cn;
        }
    }
}