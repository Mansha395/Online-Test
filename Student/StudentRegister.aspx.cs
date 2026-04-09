using System;
using System.Configuration;
using System.Data.SqlClient;

namespace OnlineTest.Student
{
    public partial class StudentRegister : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                // 🔍 Check if email already exists
                string checkQuery = "SELECT COUNT(*) FROM Students WHERE Email=@Email";
                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());

                con.Open();
                int exists = (int)checkCmd.ExecuteScalar();
                con.Close();

                if (exists > 0)
                {
                    lblMsg.Text = "Email already registered!";
                    return;
                }

                // ✅ Insert new student
                string query = "INSERT INTO Students (Name, Email, Password) VALUES (@Name, @Email, @Password)";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                lblMsg.ForeColor = System.Drawing.Color.Green;
                lblMsg.Text = "Registration Successful!";

                // 👉 Redirect to login after 2 sec (optional)
                Response.Redirect("StudentLogin.aspx");
            }
        }
    }
}
