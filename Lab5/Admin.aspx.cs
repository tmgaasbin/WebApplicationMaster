using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplicationMaster.Lab5
{
    public partial class Admin : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!string.Equals(Session["UserType"] as string, "admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Lab5/LoginPage.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                UsernameLabel.Text = Convert.ToString(Session["Username"]);
                BindUsers();
            }
        }

        private void BindUsers()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["WebAppA25DB"].ConnectionString;
            const string query = "SELECT Username, [Type] FROM dbo.Customers ORDER BY Username";

            using (SqlConnection connection = new SqlConnection(connectionString))
            using (SqlCommand command = new SqlCommand(query, connection))
            using (SqlDataAdapter adapter = new SqlDataAdapter(command))
            {
                DataTable users = new DataTable();
                adapter.Fill(users);
                UsersGridView.DataSource = users;
                UsersGridView.DataBind();
            }
        }
    }
}