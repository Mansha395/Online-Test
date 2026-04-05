using System;

namespace OnlineTest.Student
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔒 Prevent direct access without login
            if (Session["StudentId"] == null)
            {
                Response.Redirect("StudentLogin.aspx");
            }

            // 👤 Display student name
            if (!IsPostBack)
            {
                if (Session["StudentName"] != null)
                {
                    lblName.Text = Session["StudentName"].ToString();
                }
                else
                {
                    lblName.Text = "Student";
                }
            }
        }

        // 🚪 Logout functionality
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();        // remove all session data
            Session.Abandon();     // destroy session

            Response.Redirect("StudentLogin.aspx");
        }
    }
}
