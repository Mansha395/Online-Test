using System;

namespace OnlineTest.Teacher
{
    public partial class TeacherLogout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔥 Clear all session data
            Session.Clear();
            Session.Abandon();

            // 🔥 Redirect to login page
            Response.Redirect("~/Teacher/Login.aspx");
        }
    }
}
