using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Collections.Generic;
using System.Web.UI.WebControls;

namespace Approval_System
{
    public partial class HODDashboard : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null || Session["role"] == null || Session["role"].ToString() != "HOD")
            {
                Response.Redirect("LoginPage.aspx");
            }

            if (!IsPostBack)
            {
                ViewState["status"] = "";
                ViewState["type"] = "Student";   // ✅ Default dashboard = Students

                gvFaculty.Visible = false;
                gvStudents.Visible = true;

                LoadHODName();
                LoadRequests();
                LoadChartData();
            }
        }

        // ================= HOD NAME =================
        void LoadHODName()
        {
            if (Session["user_id"] == null) return;

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(
                    "SELECT username FROM Users WHERE user_id=@id AND role='HOD'", con);

                cmd.Parameters.AddWithValue("@id", Session["user_id"]);
                object result = cmd.ExecuteScalar();

                lblHODName.Text = (result != null)
                    ? "Welcome, " + result.ToString()
                    : "Welcome, " + Session["username"].ToString();
            }
        }

        // ================= LOAD GRID =================
        void LoadRequests()
        {
            string type = Convert.ToString(ViewState["type"]);
            string status = Convert.ToString(ViewState["status"]);

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string q = "";

                // ---------------- FACULTY ----------------
                if (type == "Faculty")
                {
                    q = @"SELECT username AS Name,
                                 dept_name AS Department,
                                 dept_id AS DeptID,
                                 user_id AS UserID
                          FROM Users
                          WHERE role='Faculty'";
                }
                // ---------------- STUDENTS ----------------
                else
                {
                    q = @"SELECT g.pass_id,
                                 u.username AS Name,
                                 u.dept_name AS Department,
                                 u.dept_id AS DeptID,
                                 g.from_time AS Date,
                                 g.status AS Status,
                                 ISNULL(a.remarks,'') AS Remarks
                          FROM Gate_pass g
                          JOIN Users u ON g.user_id = u.user_id
                          LEFT JOIN Approval a ON g.pass_id = a.pass_id
                          WHERE u.role='Student'";

                    if (!string.IsNullOrEmpty(status))
                        q += " AND g.status=@status";
                }

                SqlDataAdapter da = new SqlDataAdapter(q, con);

                if (!string.IsNullOrEmpty(status) && type == "Student")
                    da.SelectCommand.Parameters.AddWithValue("@status", status);

                DataTable dt = new DataTable();
                da.Fill(dt);

                // ================= GRID SWITCH =================
                if (type == "Faculty")
                {
                    gvFaculty.Visible = true;
                    gvStudents.Visible = false;

                    gvFaculty.DataSource = dt;
                    gvFaculty.DataBind();
                }
                else
                {
                    gvFaculty.Visible = false;
                    gvStudents.Visible = true;

                    gvStudents.DataSource = dt;
                    gvStudents.DataBind();
                }
            }
        }

        // ================= FILTER BUTTONS =================
        protected void btnFaculty_Click(object sender, EventArgs e)
        {
            ViewState["type"] = "Faculty";
            ViewState["status"] = "";
            LoadRequests();
        }

        protected void btnStudents_Click(object sender, EventArgs e)
        {
            ViewState["type"] = "Student";
            ViewState["status"] = "";
            LoadRequests();
        }

        protected void btnTotal_Click(object sender, EventArgs e)
        {
            ViewState["type"] = "Student";   // ✅ Always show students for total
            ViewState["status"] = "";
            LoadRequests();
        }

        protected void btnPending_Click(object sender, EventArgs e)
        {
            ViewState["type"] = "Student";   // ✅ Force student view
            ViewState["status"] = "Pending";
            LoadRequests();
        }

        protected void btnApproved_Click(object sender, EventArgs e)
        {
            ViewState["type"] = "Student";   // ✅ Force student view
            ViewState["status"] = "Final Approved";
            LoadRequests();
        }

        protected void btnRejected_Click(object sender, EventArgs e)
        {
            ViewState["type"] = "Student";   // ✅ Force student view
            ViewState["status"] = "Rejected";
            LoadRequests();
        }

        // ================= APPROVE / REJECT =================
        protected void gvStudents_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            string status = "";

            if (e.CommandName == "Approve")
                status = "Final Approved";

            if (e.CommandName == "Reject")
                status = "Rejected";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand(
                    "UPDATE Gate_pass SET status=@status WHERE pass_id=@id", con);

                cmd.Parameters.AddWithValue("@status", status);
                cmd.Parameters.AddWithValue("@id", id);

                cmd.ExecuteNonQuery();
            }

            LoadRequests();
            LoadChartData();
        }

        // ================= CHART =================
        private void LoadChartData()
        {
            Dictionary<string, int> statusCounts = new Dictionary<string, int>();

            using (SqlConnection con = new SqlConnection(conStr))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT status, COUNT(*) AS total_count FROM Gate_pass GROUP BY status", con);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                while (dr.Read())
                {
                    statusCounts[dr["status"].ToString()] =
                        Convert.ToInt32(dr["total_count"]);
                }
            }

            hfPending.Value = statusCounts.ContainsKey("Pending") ? statusCounts["Pending"].ToString() : "0";
            hfApproved.Value = statusCounts.ContainsKey("Final Approved") ? statusCounts["Final Approved"].ToString() : "0";
            hfRejected.Value = statusCounts.ContainsKey("Rejected") ? statusCounts["Rejected"].ToString() : "0";
        }

        // ================= LOGOUT =================
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("LoginPage.aspx");
        }
    }
}
