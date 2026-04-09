using System;

namespace OnlineTest.Student
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Session Check
            if (Session["StudentId"] == null || Session["Name"] == null)
            {
                Response.Redirect("~/Student/StudentLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string username = Session["Name"] as string;

                if (lblName != null)
                {
                    lblName.Text = !string.IsNullOrEmpty(username) ? username : "Student";
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            // ✅ Correct path
            Response.Redirect("~/Student/StudentLogin.aspx");
        }
    }
}
