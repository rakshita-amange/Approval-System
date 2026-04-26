using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Approval_System
{
    public partial class FinalApproval : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null)
            {
                Response.Redirect("LoginPage.aspx");
                return;
            }

           
            if (!IsPostBack)
            {
                LoadApprovedData(); // show only Approved first
            }
        }

        private void LoadApprovedData()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT pass_id, reason, from_time, to_time, status FROM Gate_Pass WHERE status = 'Approved'";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void FinalApprove_Click(object sender, EventArgs e)
        {
            int passId = Convert.ToInt32(((System.Web.UI.WebControls.Button)sender).CommandArgument);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string updateQuery = "UPDATE Gate_Pass SET status = 'Final Approved' WHERE pass_id = @passId";

                SqlCommand cmd = new SqlCommand(updateQuery, con);
                cmd.Parameters.AddWithValue("@passId", passId);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            LoadApprovedData(); // refresh
        }
    }
}