using System;
using System.Web.UI;

namespace WebApplicationMaster.Lab6
{
    public partial class Members : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string username = Session["Username"] as string;
            string userType = Session["UserType"] as string;

            if (string.IsNullOrEmpty(username) || string.Equals(userType, "admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Lab5/LoginPage.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            UsernameLabel.Text = username;
        }
    }
}
