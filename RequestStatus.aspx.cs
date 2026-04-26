using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Configuration;

namespace Approval_System
{
    public partial class RequestStatus : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }

        private void LoadData()
        {
            // ✅ Check session
            if (Session["user_id"] == null)
            {
                Response.Redirect("LoginPage.aspx"); // better than Response.Write
                return;
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT pass_id, [Date], Reason, Status 
                         FROM Gate_Pass 
                         WHERE user_id = @UserID
                         ORDER BY [Date] DESC"; // latest first

                SqlCommand cmd = new SqlCommand(query, con);

                // ✅ If user_id is INT in database
                cmd.Parameters.Add("@UserID", SqlDbType.Int).Value = Convert.ToInt32(Session["user_id"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                try
                {
                    da.Fill(dt);

                    gvStatus.DataSource = dt;
                    gvStatus.DataBind();

                    // ✅ If no records
                    if (dt.Rows.Count == 0)
                    {
                        Response.Write("No requests found.");
                    }
                }
                catch (Exception ex)
                {
                    Response.Write("Error: " + ex.Message);
                }
            }
        }
    }
    
}