using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
namespace CRUD_for_learning
{
    public partial class Login : System.Web.UI.Page
    {
        string strconnect = System.Configuration.ConfigurationManager.ConnectionStrings["CRUDDB"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_login_Click(object sender, EventArgs e)
        {
            SqlConnection conn = new SqlConnection(strconnect);

            string sqlQuery = "SELECT COUNT(*) FROM tbl_user WHERE email = @email AND password = @password";

            SqlCommand cmd = new SqlCommand(sqlQuery, conn);
            cmd.Parameters.AddWithValue("@email", txt_email.Text);
            cmd.Parameters.AddWithValue("@password", txt_password.Text);

            conn.Open();
            int isUserCount = Convert.ToInt16(cmd.ExecuteScalar());
            conn.Close();
            if(isUserCount > 0)
            {
                Session["email"] = txt_email;
                Response.Redirect("Update.aspx");
            }
            else
            {
                lbl_aleart.Text = "USer not found";
            }

        }

        protected void btn_clear_Click(object sender, EventArgs e)
        {

        }
    }
}