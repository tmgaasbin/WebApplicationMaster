using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplicationMaster.Lab9
{
    public partial class ViewDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!string.Equals(Session["UserType"] as string, "admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Lab5/LoginPage.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }

        protected void FetchButton_Click(object sender, EventArgs e)
        {
            BindProfiles();
            MessageLabel.Text = "Registration records loaded.";
        }

        protected void ProfilesGridView_SelectedIndexChanged(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(ProfilesGridView.SelectedDataKey.Value);
            string query = "SELECT u.UserId, p.FullName, u.Username, p.Email, p.Phone, p.Age, p.City, p.[Role] FROM dbo.UserProfiles AS p INNER JOIN dbo.Users AS u ON p.UserId=u.UserId WHERE p.UserId=@UserId";

            using (SqlConnection connection = new SqlConnection(ConfigurationManager.ConnectionStrings["WebAppA25DB"].ConnectionString))
            using (SqlCommand command = new SqlCommand(query, connection))
            using (SqlDataAdapter adapter = new SqlDataAdapter(command))
            {
                command.Parameters.AddWithValue("@UserId", userId);
                DataTable profile = new DataTable();
                adapter.Fill(profile);
                ProfileDetailsView.DataSource = profile;
                ProfileDetailsView.DataBind();
            }
        }

        private void BindProfiles()
        {
            string query = "SELECT p.UserId, p.FullName, u.Username, p.Email, p.[Role] FROM dbo.UserProfiles AS p INNER JOIN dbo.Users AS u ON p.UserId=u.UserId ORDER BY p.FullName";
            using (SqlConnection connection = new SqlConnection(ConfigurationManager.ConnectionStrings["WebAppA25DB"].ConnectionString))
            using (SqlDataAdapter adapter = new SqlDataAdapter(query, connection))
            {
                DataTable profiles = new DataTable();
                adapter.Fill(profiles);
                ProfilesGridView.DataSource = profiles;
                ProfilesGridView.DataBind();
            }
        }
    }
}
