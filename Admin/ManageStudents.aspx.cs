using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace OnlineTest.Admin
{
    public partial class ManageStudents : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Admin सुरक्षा (VERY IMPORTANT)
            if (Session["AdminId"] == null)
            {
                Response.Redirect("AdminLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadStudents();
            }
        }

        // 📌 Load Students
        void LoadStudents()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM Students";
                SqlDataAdapter da = new SqlDataAdapter(query, con);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gvStudents.DataSource = dt;
                gvStudents.DataBind();
            }
        }

        // ➕ Add Student
        protected void btnAdd_Click(object sender, EventArgs e)
        {
            // Basic validation
            if (txtName.Text.Trim() == "" || txtEmail.Text.Trim() == "" || txtPassword.Text.Trim() == "")
            {
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "INSERT INTO Students (Name, Email, Password) VALUES (@n, @e, @p)";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@n", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@e", txtEmail.Text.Trim());
                cmd.Parameters.AddWithValue("@p", txtPassword.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();

                // Clear fields after insert
                txtName.Text = "";
                txtEmail.Text = "";
                txtPassword.Text = "";

                LoadStudents();
            }
        }

        // ❌ Delete Student
        protected void gvStudents_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteStudent")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "DELETE FROM Students WHERE StudentId = @id";
                    SqlCommand cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@id", e.CommandArgument);

                    con.Open();
                    cmd.ExecuteNonQuery();

                    LoadStudents();
                }
            }
        }
    }
}
