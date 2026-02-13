using System;
using System.Data.SqlClient;

public partial class AdminWallet : System.Web.UI.Page
{
    private readonly string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;
        AttachDbFilename=C:\Users\DELL\OneDrive\Documents\Service_DB.mdf;
        Integrated Security=True;Connect Timeout=30";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) LoadWallet();
    }

    private void LoadWallet()
    {
        using (SqlConnection con = new SqlConnection(connectionString))
        {
            SqlCommand cmd = new SqlCommand("SELECT TOP 1 Balance, LastUpdated FROM AdminWallet", con);
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                lblBalance.Text = "💰 Total Earnings: ₹" + dr["Balance"];
                lblUpdated.Text = "Last Updated: " + dr["LastUpdated"];
            }
        }
    }
}
