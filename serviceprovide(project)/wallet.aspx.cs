using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace serviceprovide_project_
{
    public partial class wallet : Page
    {
        private readonly string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;
                                                     AttachDbFilename=C:\Users\DELL\OneDrive\Documents\Service_DB.mdf;
                                                     Integrated Security=True;
                                                     Connect Timeout=30";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["WorkerID"] == null)
            {
                Response.Redirect("main.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadWalletData();
                LoadWithdrawRequests();
            }
        }

        private int GetWorkerID()
        {
            return Convert.ToInt32(Session["WorkerID"]);
        }

        private void LoadWalletData()
        {
            int workerId = GetWorkerID();
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("SELECT Balance FROM Wallet WHERE WorkerID = @WorkerID", con);
                cmd.Parameters.AddWithValue("@WorkerID", workerId);
                con.Open();
                object result = cmd.ExecuteScalar();
                con.Close();

                decimal balance = result != null ? Convert.ToDecimal(result) : 0;
                lblBalance.Text = "₹ " + balance.ToString("0.00");
            }
        }

       
        protected void btnWithdraw_Click(object sender, EventArgs e)
        {
            int workerId = GetWorkerID();
            decimal amount;
            string accountOrUpi = txtAccountNumber.Text.Trim();

            if (!decimal.TryParse(txtAmount.Text, out amount) || amount <= 0)
            {
                lblMessage.Text = "❌ Please enter a valid amount.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (string.IsNullOrEmpty(accountOrUpi))
            {
                lblMessage.Text = "⚠ Please enter your Bank Account No. or UPI ID.";
                lblMessage.ForeColor = System.Drawing.Color.Orange;
                return;
            }

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                SqlTransaction transaction = con.BeginTransaction();

                try
                {
                    // ✅ Check balance
                    SqlCommand checkCmd = new SqlCommand("SELECT Balance FROM Wallet WHERE WorkerID = @WorkerID", con, transaction);
                    checkCmd.Parameters.AddWithValue("@WorkerID", workerId);
                    decimal balance = Convert.ToDecimal(checkCmd.ExecuteScalar() ?? 0);

                    if (amount > balance)
                    {
                        lblMessage.Text = "⚠ Insufficient balance.";
                        lblMessage.ForeColor = System.Drawing.Color.Orange;
                        transaction.Rollback();
                        return;
                    }

                    // ✅ Insert withdraw request
                    SqlCommand insertCmd = new SqlCommand(@"
                INSERT INTO WithdrawRequests 
                    (WorkerID, Amount, AccountNumber, UPI_ID, Status, RequestDate)
                VALUES 
                    (@WorkerID, @Amount, @AccountNumber, @UPI_ID, 'Pending', GETDATE())",
                        con, transaction);

                    insertCmd.Parameters.AddWithValue("@WorkerID", workerId);
                    insertCmd.Parameters.AddWithValue("@Amount", amount);
                    insertCmd.Parameters.AddWithValue("@AccountNumber", accountOrUpi);
                    insertCmd.Parameters.AddWithValue("@UPI_ID", accountOrUpi);
                    insertCmd.ExecuteNonQuery();

                    // ✅ Deduct from wallet
                    SqlCommand updateCmd = new SqlCommand(
                        "UPDATE Wallet SET Balance = Balance - @Amount WHERE WorkerID = @WorkerID",
                        con, transaction);
                    updateCmd.Parameters.AddWithValue("@WorkerID", workerId);
                    updateCmd.Parameters.AddWithValue("@Amount", amount);
                    updateCmd.ExecuteNonQuery();

                    transaction.Commit();

                    lblMessage.Text = "✅ Withdraw request submitted successfully! Amount will be transferred soon.";
                    lblMessage.ForeColor = System.Drawing.Color.Green;
                }
                catch (Exception ex)
                {
                    transaction.Rollback();
                    lblMessage.Text = "❌ Error: " + ex.Message;
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
                finally
                {
                    con.Close();
                }
            }

            txtAmount.Text = "";
            txtAccountNumber.Text = "";
            LoadWalletData();
            LoadWithdrawRequests();
        }


        private void LoadWithdrawRequests()
        {
            int workerId = GetWorkerID();
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(@"
                    SELECT TOP 5 Amount, Status, 
                           CONVERT(VARCHAR(10), RequestDate, 105) AS RequestDate 
                    FROM WithdrawRequests 
                    WHERE WorkerID = @WorkerID 
                    ORDER BY RequestID DESC", con);
                cmd.Parameters.AddWithValue("@WorkerID", workerId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptWithdraws.DataSource = dt;
                rptWithdraws.DataBind();
            }
        }
    }
}
