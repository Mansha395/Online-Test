using System;
using System.Configuration;
using System.Data.SqlClient;

namespace OnlineTest.Teacher
{
    public partial class TeacherLogin : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM Teachers WHERE Username=@u AND Password=@p";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@u", txtUsername.Text);
                cmd.Parameters.AddWithValue("@p", txtPassword.Text);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    Session["TeacherId"] = dr["TeacherId"].ToString();
                    Response.Redirect("TeacherDashboard.aspx");
                }
                else
                {
                    lblMsg.Text = "Invalid Login!";
                }
            }
        }
    }
}
