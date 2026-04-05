using System;

namespace OnlineTest.Student
{
    public partial class Result : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int score = Convert.ToInt32(Request.QueryString["score"]);
                int total = Convert.ToInt32(Request.QueryString["total"]);

                double percentage = ((double)score / total) * 100;

                lblScore.Text = "Score: " + score + " / " + total;
                lblPercentage.Text = "Percentage: " + percentage.ToString("0.00") + "%";

                // 🎯 Performance message
                if (percentage >= 80)
                {
                    lblMessage.Text = "🔥 Excellent Work!";
                }
                else if (percentage >= 50)
                {
                    lblMessage.Text = "👍 Good Job!";
                }
                else
                {
                    lblMessage.Text = "⚠️ Keep Practicing!";
                }

                // 📊 Progress bar width
                progressBar.Style["width"] = percentage + "%";
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashboard.aspx");
        }
    }
}
