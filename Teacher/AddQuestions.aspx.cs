using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace OnlineTest.Teacher
{
    public partial class AddQuestions : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadExams();
            }
        }

        private void LoadExams()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT ExamId, ExamName FROM Exams";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlExam.DataSource = dt;
                ddlExam.DataTextField = "ExamName";
                ddlExam.DataValueField = "ExamId";
                ddlExam.DataBind();

                ddlExam.Items.Insert(0, "-- Select Exam --");
            }
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            string correctAnswer = "";

            if (ddlAnswer.SelectedValue == "A") correctAnswer = txtA.Text;
            else if (ddlAnswer.SelectedValue == "B") correctAnswer = txtB.Text;
            else if (ddlAnswer.SelectedValue == "C") correctAnswer = txtC.Text;
            else if (ddlAnswer.SelectedValue == "D") correctAnswer = txtD.Text;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"INSERT INTO Questions 
                                (ExamId, QuestionText, OptionA, OptionB, OptionC, OptionD, CorrectAnswer)
                                VALUES (@exam, @q, @a, @b, @c, @d, @ans)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@exam", ddlExam.SelectedValue);
                cmd.Parameters.AddWithValue("@q", txtQuestion.Text);
                cmd.Parameters.AddWithValue("@a", txtA.Text);
                cmd.Parameters.AddWithValue("@b", txtB.Text);
                cmd.Parameters.AddWithValue("@c", txtC.Text);
                cmd.Parameters.AddWithValue("@d", txtD.Text);
                cmd.Parameters.AddWithValue("@ans", correctAnswer);

                con.Open();
                cmd.ExecuteNonQuery();

                lblMsg.Text = "Question Added Successfully!";
            }
        }
    }
}
