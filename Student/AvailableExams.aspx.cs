using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace OnlineTest.Student
{
    public partial class AvailableExams : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StudentId"] == null)
            {
                Response.Redirect("StudentLogin.aspx");
            }

            if (!IsPostBack)
            {
                LoadExams();
            }
        }

        private void LoadExams()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM Exams";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvExam.DataSource = dt;
                gvExam.DataBind();
            }
        }

        protected void gvExam_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string examId = DataBinder.Eval(e.Row.DataItem, "ExamId").ToString();

                Label lblStatus = (Label)e.Row.FindControl("lblStatus");
                Button btn = (Button)e.Row.FindControl("btnStart");

                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "SELECT COUNT(*) FROM Results WHERE StudentId=@sid AND ExamId=@eid";
                    SqlCommand cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@sid", Session["StudentId"]);
                    cmd.Parameters.AddWithValue("@eid", examId);

                    con.Open();
                    int count = (int)cmd.ExecuteScalar();

                    if (count > 0)
                    {
                        lblStatus.Text = "Completed";
                        lblStatus.CssClass = "done";

                        btn.Text = "Completed";
                        btn.Enabled = false;
                        btn.CssClass = "btn-disabled";
                    }
                    else
                    {
                        lblStatus.Text = "Pending";
                        lblStatus.CssClass = "pending";
                    }
                }
            }
        }

        protected void btnStart_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            string examId = btn.CommandArgument;

            Response.Redirect("TakeExam.aspx?ExamId=" + examId);
        }
    }
}
