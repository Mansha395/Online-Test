using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace OnlineTest.Admin
{
    public partial class ManageExams : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadExams();
        }

        void LoadExams()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Exams", con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvExams.DataSource = dt;
                gvExams.DataBind();
            }
        }

        protected void btnAddExam_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = "INSERT INTO Exams(ExamName) VALUES(@name)";
                SqlCommand cmd = new SqlCommand(q, con);

                cmd.Parameters.AddWithValue("@name", txtExamName.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();

                LoadExams();
            }
        }

        protected void gvExams_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteExam")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    string q = "DELETE FROM Exams WHERE ExamId=@id";
                    SqlCommand cmd = new SqlCommand(q, con);

                    cmd.Parameters.AddWithValue("@id", e.CommandArgument);

                    con.Open();
                    cmd.ExecuteNonQuery();

                    LoadExams();
                }
            }
        }
    }
}
