using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Configuration;

namespace Approval_System
{
    public partial class ApplyGatePass : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null || Session["user_id"] == null)
            {
                Response.Redirect("LoginPage.aspx");
                return;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["user_id"]);
            string dept = "";

            if (string.IsNullOrWhiteSpace(txtReason.Text))
            {
                Response.Write("<script>alert('Reason required');</script>");
                return;
            }

            if (!DateTime.TryParse(txtOutTime.Text, out DateTime fromTime) ||
                !DateTime.TryParse(txtToTime.Text, out DateTime toTime))
            {
                Response.Write("<script>alert('Invalid date format');</script>");
                return;
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                // 🔥 Get Department from Users table
                SqlCommand cmdDept = new SqlCommand(
                    "SELECT dept_name FROM Users WHERE user_id=@id", con);

                cmdDept.Parameters.AddWithValue("@id", userId);

                object res = cmdDept.ExecuteScalar();

                if (res != null)
                    dept = res.ToString();

                // 🔥 Insert Gate Pass with Department
                string query = @"
                INSERT INTO Gate_pass
                (user_id, reason, from_time, to_time, status, Department, qr_code)
                VALUES
                (@userId, @reason, @fromTime, @toTime, @status, @dept, @qrCode)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@userId", userId);
                cmd.Parameters.AddWithValue("@reason", txtReason.Text.Trim());
                cmd.Parameters.AddWithValue("@fromTime", fromTime);
                cmd.Parameters.AddWithValue("@toTime", toTime);
                cmd.Parameters.AddWithValue("@status", "Pending");
                cmd.Parameters.AddWithValue("@dept", dept);
                cmd.Parameters.AddWithValue("@qrCode", Guid.NewGuid().ToString());

                int rows = cmd.ExecuteNonQuery();

                if (rows > 0)
                {
                    Response.Write("<script>alert('Successfully Applied');window.location='StudentDashboard.aspx';</script>");
                }
                else
                {
                    Response.Write("<script>alert('Insert Failed');</script>");
                }
            }
        }
    }
}