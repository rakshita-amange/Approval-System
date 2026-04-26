using System;
using System.Data.SqlClient;
using System.Configuration;

namespace Approval_System
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;
        protected void btnCheck_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Users WHERE email=@email";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@email", email);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    pnlReset.Visible = true;

                    ClientScript.RegisterStartupScript(
                        this.GetType(),
                        "alert",
                        "Swal.fire('Success','Email Verified! Now reset password','success');",
                        true
                    );
                }
                else
                {
                    ClientScript.RegisterStartupScript(
                        this.GetType(),
                        "alert",
                        "Swal.fire('Error','Email not found','error');",
                        true
                    );
                }
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "UPDATE Users SET password_hash=@pass WHERE email=@email";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@pass", newPassword);
                cmd.Parameters.AddWithValue("@email", email);

                con.Open();
                int result = cmd.ExecuteNonQuery();

                if (result > 0)
                {
                    ClientScript.RegisterStartupScript(
                        this.GetType(),
                        "alert",
                        "Swal.fire('Success','Password Reset Successfully','success').then(()=>{window.location='LoginPage.aspx';});",
                        true
                    );
                }
                else
                {
                    ClientScript.RegisterStartupScript(
                        this.GetType(),
                        "alert",
                        "Swal.fire('Error','Something went wrong','error');",
                        true
                    );
                }
            }
        }
    }
}