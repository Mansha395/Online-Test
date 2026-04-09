using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace OnlineTest.Teacher
{
    public partial class Exams : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadExams();
            }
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

        // ✅ THIS WAS MISSING (CAUSE OF ERROR)
        protected void gvExams_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int examId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditExam")
            {
                // Redirect to edit page with exam id
                Response.Redirect("CreateExam.aspx?ExamId=" + examId);
            }

            else if (e.CommandName == "DeleteExam")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    SqlCommand cmd = new SqlCommand("DELETE FROM Exams WHERE ExamId=@id", con);
                    cmd.Parameters.AddWithValue("@id", examId);
                    cmd.ExecuteNonQuery();
                }

                lblMsg.Text = "Exam deleted successfully!";
                LoadExams(); // refresh grid
            }
        }
    }
}
