using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace Approval_System
{
    public partial class ApproveRequests : System.Web.UI.Page
    {
        string conStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["username"] == null)
            {
                Response.Redirect("LoginPage.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadData();
            }
        }

        // Load only pending requests
        void LoadData()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
                SELECT g.pass_id, g.reason, g.status, u.username AS student_name
                FROM Gate_pass g
                INNER JOIN Users u ON g.user_id = u.user_id
                WHERE g.status = 'Pending'
                ORDER BY g.pass_id DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvRequests.DataSource = dt;
                gvRequests.DataBind();
            }
        }

        protected void btnApprove_Click(object sender, EventArgs e)
        {
            if (Session["user_id"] == null)
            {
                Response.Write("Session expired");
                return;
            }

            int passId = Convert.ToInt32(((Button)sender).CommandArgument);
            UpdateStatus(passId, "Approved");
        }

        protected void btnReject_Click(object sender, EventArgs e)
        {
            if (Session["user_id"] == null)
            {
                Response.Write("Session expired");
                return;
            }

            int passId = Convert.ToInt32(((Button)sender).CommandArgument);
            UpdateStatus(passId, "Rejected");
        }

        // Update status + insert approval record

        void UpdateStatus(int passId, string status)
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();
                SqlTransaction tran = con.BeginTransaction();

                try
                {
                    int userId = Convert.ToInt32(Session["user_id"]); // ✅ FIX

                    // Update Gate_pass
                    SqlCommand cmd1 = new SqlCommand(
                        "UPDATE Gate_pass SET status=@status WHERE pass_id=@id",
                        con, tran);

                    cmd1.Parameters.AddWithValue("@status", status);
                    cmd1.Parameters.AddWithValue("@id", passId);
                    cmd1.ExecuteNonQuery();

                    // ✅ FIXED TABLE NAME
                    SqlCommand cmd2 = new SqlCommand(@"
                INSERT INTO Approval (pass_id, user_id, action, remarks, [timestamp])
                VALUES (@passId, @userId, @action, @remarks, @time)", con, tran);

                    cmd2.Parameters.AddWithValue("@passId", passId);
                    cmd2.Parameters.AddWithValue("@userId", userId);
                    cmd2.Parameters.AddWithValue("@action", status);
                    cmd2.Parameters.AddWithValue("@remarks", status + " by Faculty");
                    cmd2.Parameters.AddWithValue("@time", DateTime.Now);

                    cmd2.ExecuteNonQuery();

                    tran.Commit();

                    string script = "Swal.fire('Success','Request " + status + " successfully!','success').then(()=>{window.location='" + Request.RawUrl + "';});";
                    ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                }
                catch (Exception ex)
                {
                    tran.Rollback();
                    Response.Write("Error: " + ex.Message);
                }
            }
        }
    }
}
