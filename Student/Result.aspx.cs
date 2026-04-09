using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace OnlineTest.Student
{
    public partial class Result : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Session safety
            if (Session["StudentId"] == null)
            {
                Response.Redirect("StudentLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                ShowLatest();
                LoadAllResults();
            }
        }

        void ShowLatest()
        {
            // ✅ Safe conversion (prevents crash)
            int total = Session["Total"] != null ? Convert.ToInt32(Session["Total"]) : 0;
            int correct = Session["Score"] != null ? Convert.ToInt32(Session["Score"]) : 0;
            int attempted = Session["Attempted"] != null ? Convert.ToInt32(Session["Attempted"]) : 0;

            int wrong = attempted - correct;
            int skipped = total - attempted;

            double per = total > 0 ? ((double)correct / total) * 100 : 0;

            lblScore.Text = $"Score: {correct}/{total}";
            lblPercentage.Text = $"Percentage: {per:F2}%";

            if (per >= 80) lblMessage.Text = "Excellent!";
            else if (per >= 50) lblMessage.Text = "Good";
            else lblMessage.Text = "Needs Improvement";
        }

        void LoadAllResults()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = @"SELECT 
                                ExamId, 
                                TotalQuestions, 
                                Attempted, 
                                Correct,
                                (Attempted - Correct) AS Wrong,
                                (TotalQuestions - Attempted) AS Skipped,
                                (CAST(Correct AS FLOAT)/TotalQuestions)*100 AS Percentage
                             FROM Results 
                             WHERE StudentId=@sid";

                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@sid", Session["StudentId"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvResults.DataSource = dt;
                gvResults.DataBind();
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashboard.aspx"); // ✅ fixed path
        }
    }
}
