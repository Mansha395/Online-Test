using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace OnlineTest.Admin
{
    public partial class ManageTeachers : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadTeachers();
        }

        void LoadTeachers()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Teachers", con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvTeachers.DataSource = dt;
                gvTeachers.DataBind();
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = "INSERT INTO Teachers(Name, Email, Password) VALUES(@n,@e,@p)";
                SqlCommand cmd = new SqlCommand(q, con);

                cmd.Parameters.AddWithValue("@n", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@e", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@p", txtPassword.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();

                LoadTeachers();
            }
        }

        protected void gvTeachers_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteTeacher")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string q = "DELETE FROM Teachers WHERE TeacherId=@id";
                    SqlCommand cmd = new SqlCommand(q, con);

                    cmd.Parameters.AddWithValue("@id", e.CommandArgument);

                    con.Open();
                    cmd.ExecuteNonQuery();

                    LoadTeachers();
                }
            }
        }
    }
}
