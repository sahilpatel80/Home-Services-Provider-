using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;


public static class DbHelper
{
    private static string ConnString => ConfigurationManager.ConnectionStrings["HomeServicesDb"].ConnectionString;


    public static DataTable ExecuteDataTable(string sql, params SqlParameter[] parameters)
    {
        using (var conn = new SqlConnection(ConnString))
        using (var cmd = new SqlCommand(sql, conn))
        using (var da = new SqlDataAdapter(cmd))
        {
            if (parameters != null) cmd.Parameters.AddRange(parameters);
            var dt = new DataTable();
            da.Fill(dt);
            return dt;
        }
    }


    public static int ExecuteNonQuery(string sql, params SqlParameter[] parameters)
    {
        using (var conn = new SqlConnection(ConnString))
        using (var cmd = new SqlCommand(sql, conn))
        {
            if (parameters != null) cmd.Parameters.AddRange(parameters);
            conn.Open();
            return cmd.ExecuteNonQuery();
        }
    }


    public static object ExecuteScalar(string sql, params SqlParameter[] parameters)
    {
        using (var conn = new SqlConnection(ConnString))
        using (var cmd = new SqlCommand(sql, conn))
        {
            if (parameters != null) cmd.Parameters.AddRange(parameters);
            conn.Open();
            return cmd.ExecuteScalar();
        }
    }
}