using System;
using System.Configuration;
using System.Data.SqlClient;

namespace OnlineTest.Teacher
{
    public partial class CreateExam : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        // ✅ MUST MATCH EXACT NAME FROM ASPX
        protected void btnCreate_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "INSERT INTO Exams (ExamName, TotalQuestions, CreatedBy) VALUES (@name, @total, @teacher)";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@name", txtExamName.Text);
                cmd.Parameters.AddWithValue("@total", txtTotalQ.Text);
                cmd.Parameters.AddWithValue("@teacher", 1); // TEMP FIX (avoid null session error)

                con.Open();
                cmd.ExecuteNonQuery();

                lblMsg.Text = "Exam Created Successfully!";
            }
        }
    }
}
