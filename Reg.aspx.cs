using System;
using System.Data.SqlClient;
using System.Configuration;

namespace Approval_System
{
    public partial class Reg : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string roll = txtRoll.Text.Trim();
            string password = txtPassword.Text.Trim();
            string confirm = txtConfirmPassword.Text.Trim();
            string role = ddlRole.SelectedValue;

            string deptId = ddlDept.SelectedValue;
            string deptName = ddlDept.SelectedItem.Text;

            // Validation
            if (password != confirm)
            {
                ShowAlert("Error", "Passwords do not match", "error");
                return;
            }

            if (role == "")
            {
                ShowAlert("Error", "Select Role", "error");
                return;
            }

            if (deptId == "")
            {
                ShowAlert("Error", "Select Department", "error");
                return;
            }

            string connStr = ConfigurationManager.ConnectionStrings["conn"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"INSERT INTO Users
                (username, email, roll_no, dept_id, dept_name, password_hash, role, created_at, status)
                VALUES
                (@username, @email, @roll_no, @dept_id, @dept_name, @password, @role, @created_at, @status)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@username", name);
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Parameters.AddWithValue("@roll_no", roll);
                cmd.Parameters.AddWithValue("@dept_id", deptId);
                cmd.Parameters.AddWithValue("@dept_name", deptName);
                cmd.Parameters.AddWithValue("@password", password);
                cmd.Parameters.AddWithValue("@role", role);
                cmd.Parameters.AddWithValue("@created_at", DateTime.Now);
                cmd.Parameters.AddWithValue("@status", "Active");

                con.Open();
                cmd.ExecuteNonQuery();
            }

            // ✅ SweetAlert + Redirect
            ClientScript.RegisterStartupScript(
                this.GetType(),
                "alert",
                "Swal.fire('Success','Registration Successful','success').then(() => { window.location='LoginPage.aspx'; });",
                true
            );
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