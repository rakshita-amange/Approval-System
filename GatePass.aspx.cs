using System;
using System.Data.SqlClient;
using System.Configuration;

namespace Approval_System
{
    public partial class GatePass : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Session check
            if (Session["username"] == null || Session["user_id"] == null)
            {
                Response.Redirect("LoginPage.aspx");
                return;
            }

            if (!IsPostBack)
            {
                int userId = Convert.ToInt32(Session["user_id"]);
                LoadGatePass(userId);
            }
        }

        // 📄 Load Gate Pass
        void LoadGatePass(int userId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                SELECT TOP 1
                    u.username,
                    u.dept_name,
                    g.from_time,
                    g.to_time,
                    g.reason,
                    g.status,
                    ISNULL(ap.username, '') AS ApprovedBy,
                    ISNULL(a.remarks, '') AS remarks,
                    a.timestamp

                FROM Gate_pass g
                INNER JOIN Users u ON g.user_id = u.user_id
                LEFT JOIN Approval a ON g.pass_id = a.pass_id
                LEFT JOIN Users ap ON a.user_id = ap.user_id

                WHERE g.user_id = @user_id
                ORDER BY g.pass_id DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@user_id", userId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblName.Text = dr["username"].ToString();
                    lblDept.Text = dr["dept_name"].ToString();
                    lblReason.Text = dr["reason"].ToString();

                    lblFrom.Text = Convert.ToDateTime(dr["from_time"])
                        .ToString("dd-MM-yyyy HH:mm");

                    lblTo.Text = Convert.ToDateTime(dr["to_time"])
                        .ToString("dd-MM-yyyy HH:mm");

                    string status = dr["status"].ToString();
                    lblStatus.Text = status;

                    // 🎨 Status color + PRINT CONTROL
                    if (status.Contains("Approved"))
                    {
                        lblStatus.CssClass = "approved";
                        btnPrint.Enabled = true;   // ✅ allow print
                    }
                    else if (status.Contains("Rejected"))
                    {
                        lblStatus.CssClass = "rejected";
                        btnPrint.Enabled = false;  // ❌ block print
                    }
                    else
                    {
                        lblStatus.CssClass = "pending";
                        btnPrint.Enabled = false;  // ❌ block print
                    }

                    // 👨‍🏫 Approved By
                    lblApprovedBy.Text =
                        string.IsNullOrEmpty(dr["ApprovedBy"].ToString())
                        ? "Pending"
                        : dr["ApprovedBy"].ToString();

                    // 📝 Remarks
                    lblRemarks.Text =
                        string.IsNullOrEmpty(dr["remarks"].ToString())
                        ? "-"
                        : dr["remarks"].ToString();

                    // ⏰ Timestamp
                    lblActionTime.Text =
                        dr["timestamp"] == DBNull.Value
                        ? "-"
                        : Convert.ToDateTime(dr["timestamp"])
                            .ToString("dd-MM-yyyy HH:mm");
                }
                else
                {
                    ShowAlert("No Gate Pass Found for this User");
                    btnPrint.Enabled = false;
                }

                dr.Close();
            }
        }

        // 🖨️ Print Button Click
        protected void btnPrint_Click(object sender, EventArgs e)
        {
            // 🔒 Double check
            if (!lblStatus.Text.Contains("Approved"))
            {
                ShowAlert("Gate Pass is not approved yet. Cannot print.");
                return;
            }

            // ✅ Print
            ClientScript.RegisterStartupScript(
                this.GetType(),
                "print",
                "window.print();",
                true
            );
        }

        // ⚠ Alert
        void ShowAlert(string msg)
        {
            ClientScript.RegisterStartupScript(
                this.GetType(),
                "alert",
                "alert('" + msg + "');",
                true
            );
        }
    }
}