using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Web.UI.WebControls;

namespace OnlineTest.Student
{
    public partial class TakeExam : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        DataTable dtQuestions;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentId"] == null)
            {
                Response.Redirect("StudentLogin.aspx");
            }

            if (!IsPostBack)
            {
                ViewState["Index"] = 0;
                ViewState["Score"] = 0;
                ViewState["Attempted"] = 0;

                LoadQuestions();
                ShowQuestion();
            }
        }

        private void LoadQuestions()
        {
            string examId = Request.QueryString["ExamId"];

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM Questions WHERE ExamId=@ExamId";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                da.SelectCommand.Parameters.AddWithValue("@ExamId", examId);

                dtQuestions = new DataTable();
                da.Fill(dtQuestions);

                ViewState["Questions"] = dtQuestions;
                ViewState["Total"] = dtQuestions.Rows.Count;
            }
        }

        private void ShowQuestion()
        {
            dtQuestions = (DataTable)ViewState["Questions"];
            int index = (int)ViewState["Index"];

            lblQuestion.Text = dtQuestions.Rows[index]["QuestionText"].ToString();

            rblOptions.Items.Clear();

            rblOptions.Items.Add(new ListItem(dtQuestions.Rows[index]["OptionA"].ToString(), "A"));
            rblOptions.Items.Add(new ListItem(dtQuestions.Rows[index]["OptionB"].ToString(), "B"));
            rblOptions.Items.Add(new ListItem(dtQuestions.Rows[index]["OptionC"].ToString(), "C"));
            rblOptions.Items.Add(new ListItem(dtQuestions.Rows[index]["OptionD"].ToString(), "D"));

            // Last question
            if (index == dtQuestions.Rows.Count - 1)
            {
                btnNext.Visible = false;
                btnSubmit.Visible = true;
            }
        }

        private void CheckAnswer()
        {
            if (rblOptions.SelectedIndex != -1)
            {
                dtQuestions = (DataTable)ViewState["Questions"];
                int index = (int)ViewState["Index"];

                string selected = rblOptions.SelectedValue;
                string correct = dtQuestions.Rows[index]["CorrectOption"].ToString();

                // Increase attempted
                int attempted = (int)ViewState["Attempted"];
                ViewState["Attempted"] = attempted + 1;

                // Check correct
                if (selected == correct)
                {
                    int score = (int)ViewState["Score"];
                    ViewState["Score"] = score + 1;
                }
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            CheckAnswer();

            int index = (int)ViewState["Index"];
            ViewState["Index"] = index + 1;

            ShowQuestion();
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            CheckAnswer();

            int totalQuestions = (int)ViewState["Total"];
            int correctAnswers = (int)ViewState["Score"];
            int attemptedQuestions = (int)ViewState["Attempted"];

            // ✅ STORE SESSION (YOUR REQUIRED PART)
            Session["Total"] = totalQuestions;
            Session["Score"] = correctAnswers;
            Session["Attempted"] = attemptedQuestions;

            // OPTIONAL: Save to DB
            SaveResult(totalQuestions, correctAnswers, attemptedQuestions);

            Response.Redirect("Result.aspx");
        }

        private void SaveResult(int total, int correct, int attempted)
        {
            string examId = Request.QueryString["ExamId"];

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"INSERT INTO Results 
                                (StudentId, ExamId, TotalQuestions, Attempted, Correct)
                                VALUES (@sid, @eid, @total, @attempted, @correct)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@sid", Session["StudentId"]);
                cmd.Parameters.AddWithValue("@eid", examId);
                cmd.Parameters.AddWithValue("@total", total);
                cmd.Parameters.AddWithValue("@attempted", attempted);
                cmd.Parameters.AddWithValue("@correct", correct);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}
