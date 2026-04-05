using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace OnlineTest.Teacher
{
    public partial class ViewStudentResult : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcon"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadResults();
            }
        }

        private void LoadResults()
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"SELECT 
                                    s.Name AS StudentName,
                                    e.ExamName,
                                    r.Score,
                                    r.ExamDate
                                 FROM Results r
                                 INNER JOIN Students s ON r.StudentId = s.StudentId
                                 INNER JOIN Exams e ON r.ExamId = e.ExamId";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvResult.DataSource = dt;
                gvResult.DataBind();
            }
        }
    }
}
