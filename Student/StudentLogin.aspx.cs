using System;
using System.Configuration;
using System.Data.SqlClient;

namespace OnlineTest.Student
{
    public partial class StudentLogin : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT StudentId, Name FROM Students WHERE Email=@Email AND Password=@Password";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    // ✅ Store session (CONSISTENT KEYS)
                    Session["StudentId"] = dr["StudentId"].ToString();
                    Session["Name"] = dr["Name"].ToString();

                    Response.Redirect("~/Student/Dashboard.aspx");
                }
                else
                {
                    lblMsg.Text = "Invalid Email or Password!";
                }
            }
        }
    }
}
