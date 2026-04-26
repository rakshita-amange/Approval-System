using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Approval_System
{
    public partial class PassHistory : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // ✅ Session Check (LOGIN REQUIRED)
            if (Session["user_id"] == null)
            {
                Response.Redirect("LoginPage.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindPassHistory();
            }
        }

        private void BindPassHistory()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT pass_id, reason, from_time, to_time, status
                         FROM Gate_pass
                         WHERE user_id = @UserID
                         AND status IN ('Approved by Faculty','Final Approved','Completed')
                         ORDER BY from_time DESC";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@UserID", Convert.ToInt32(Session["user_id"]));

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvPassHistory.DataSource = dt;
                gvPassHistory.DataBind();
            }
        }
    }
}