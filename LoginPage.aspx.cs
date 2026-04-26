using System;
using System.Data.SqlClient;
using System.Configuration;

namespace Approval_System
{
    public partial class LoginPage : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();
            string role = ddlRole.SelectedValue;

            string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                // Fetch user record
                string query = "SELECT user_id, username, password_hash, role FROM Users WHERE email=@email";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@email", email);

                SqlDataReader dr = cmd.ExecuteReader();

                if (!dr.Read())
                {
                    ShowAlert("Error", "Email not found", "error");
                    dr.Close();
                    return;
                }

                int userId = Convert.ToInt32(dr["user_id"]);
                string dbUsername = dr["username"].ToString();
                string dbPassword = dr["password_hash"].ToString();
                string dbRole = dr["role"].ToString();
                dr.Close();

                // Password check
                if (dbPassword != password)
                {
                    ShowAlert("Error", "Incorrect Password", "error");
                    return;
                }

                // Role check
                if (dbRole != role)
                {
                    ShowAlert("Error", "Role mismatch", "error");
                    return;
                }

                // ✅ SUCCESS LOGIN
                Session["user_id"] = userId;
                Session["username"] = dbUsername;
                Session["role"] = dbRole;

                switch (dbRole)
                {
                    case "HOD":
                        Response.Redirect("HODDashboard.aspx");
                        break;
                    case "Faculty":
                        Response.Redirect("FacultyDashboard.aspx");
                        break;
                    default:
                        Response.Redirect("StudentDashboard.aspx");
                        break;
                }
            }
        }

        void ShowAlert(string title, string msg, string type)
        {
            ClientScript.RegisterStartupScript(
                this.GetType(),
                "alert",
                $"Swal.fire('{title}','{msg}','{type}');",
                true
            );
        }
    }
}
