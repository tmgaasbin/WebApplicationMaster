using System;
using System.Collections.Generic;
using System.Configuration;     
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplicationMaster.Lab5
{
    public partial class LoginPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string username = TextBox1.Text.Trim();
            string password = TextBox2.Text;

            string connectionString = ConfigurationManager.ConnectionStrings["WebAppA25DB"].ConnectionString;

            const string query = "SELECT [Type] FROM dbo.Users WHERE Username = @Username AND [Password] = @Password";

            using (SqlConnection connection = new SqlConnection(connectionString))
            using (SqlCommand command = new SqlCommand(query, connection))
            {
                command.Parameters.AddWithValue("@Username", username);
                command.Parameters.AddWithValue("@Password", password);

                connection.Open();
                object userType = command.ExecuteScalar();

                if (userType != null)
                {
                    Session["Username"] = username;
                    Session["UserType"] = userType.ToString();

                    if (string.Equals(userType.ToString(), "admin", StringComparison.OrdinalIgnoreCase))
                    {
                        Response.Redirect("~/Lab5/Admin.aspx", false);
                        Context.ApplicationInstance.CompleteRequest();
                        return;
                    }

                    Response.Redirect("~/Lab6/Members.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;
                }
                else
                {
                    LabelMessage.ForeColor = System.Drawing.Color.Red;
                    LabelMessage.Text = "Invalid username or password.";
                }
            }
        }
    }
}