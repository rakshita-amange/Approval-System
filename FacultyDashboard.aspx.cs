using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace Approval_System
{
    public partial class FacultyDashboard : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Session Check
            if (Session["username"] == null || Session["role"] == null ||
                Session["role"].ToString() != "Faculty")
            {
                Response.Redirect("LoginPage.aspx");
            }

            if (!IsPostBack)
            {
                LoadCounts();
                LoadFacultyName();
            }
        }

        // ✅ Load Faculty Name
        void LoadFacultyName()
        {
            try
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
            catch (Exception ex)
            {
                Response.Write("<script>alert('Name Error: " + ex.Message + "');</script>");
            }
        }

        // ✅ Load Counts (FIXED Approved Issue)
        private void LoadCounts()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conStr))
                {
                    con.Open();

                    // Total
                    lblTotal.Text = new SqlCommand(
                        "SELECT COUNT(*) FROM Gate_Pass", con)
                        .ExecuteScalar().ToString();

                    // Pending
                    lblPending.Text = new SqlCommand(
                        "SELECT COUNT(*) FROM Gate_Pass WHERE status='Pending'", con)
                        .ExecuteScalar().ToString();

                    // ✅ FIXED Approved (handles all variations)
                    lblApproved.Text = new SqlCommand(
                        "SELECT COUNT(*) FROM Gate_Pass WHERE LOWER(status) LIKE '%approved%'", con)
                        .ExecuteScalar().ToString();
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Count Error: " + ex.Message + "');</script>");
            }
        }

        // ✅ Card Click Events
        protected void ShowTotal(object sender, EventArgs e)
        {
            LoadGrid("SELECT pass_id, user_id, reason, from_time, to_time, status, Department FROM Gate_Pass");
        }

        protected void ShowPending(object sender, EventArgs e)
        {
            LoadGrid("SELECT pass_id, user_id, reason, from_time, to_time, status, Department FROM Gate_Pass WHERE status='Pending'");
        }

        protected void ShowApproved(object sender, EventArgs e)
        {
            // ✅ FIXED Approved filter
            LoadGrid("SELECT pass_id, user_id, reason, from_time, to_time, status, Department FROM Gate_Pass WHERE LOWER(status) LIKE '%approved%'");
        }

        // ✅ Load Grid
        private void LoadGrid(string query)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conStr))
                {
                    SqlDataAdapter da = new SqlDataAdapter(query, con);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Grid Error: " + ex.Message + "');</script>");
            }
        }

        // ✅ Logout Button
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("LoginPage.aspx");
        }
    }
}