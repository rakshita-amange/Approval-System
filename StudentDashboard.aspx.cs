using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Configuration;

namespace Approval_System
{
    public partial class StudentDashboard : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check Login Session
            if (Session["username"] == null || Session["role"] == null)
            {
                Response.Redirect("LoginPage.aspx");
                return;
            }

            // Allow Only Student
            if (Session["role"].ToString() != "Student")
            {
                Response.Redirect("LoginPage.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadStudentName();
            }
        }

        // Show Student Name
        void LoadStudentName()
        {
            if (Session["user_id"] != null)
            {
                using (SqlConnection con = new SqlConnection(conStr))
                {
                    con.Open();

                    SqlCommand cmd = new SqlCommand(
                        "SELECT username FROM Users WHERE user_id=@id", con);

                    cmd.Parameters.AddWithValue("@id", Session["user_id"]);

                    object result = cmd.ExecuteScalar();

                    if (result != null)
                    {
                        lblName.Text = "Welcome, " + result.ToString();
                    }
                }
            }
            else if (Session["username"] != null)
            {
                lblName.Text = "Welcome, " + Session["username"].ToString();
            }
        }

        // Logout
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("LoginPage.aspx");
        }

        protected void btntrack_Click(object sender, EventArgs e)
        {
            if (Session["user_id"] == null)
            {
                Response.Redirect("LoginPage.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["user_id"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
        SELECT TOP 1 pass_id
        FROM Gate_pass
        WHERE user_id = @userId
        ORDER BY pass_id DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@userId", userId);

                con.Open();
                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    int passId = Convert.ToInt32(result);
                    Response.Redirect("GatePass.aspx?id=" + passId);
                }
                else
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert",
                        "alert('No Gate Pass Found');", true);
                }
            }
        }
    }
}