using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace CRUD_for_learning
{
    public partial class Registration : System.Web.UI.Page
    {
        string strconnect = System.Configuration.ConfigurationManager.ConnectionStrings["CRUDDB"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCources();
            }
        }



        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlConnection connect = new SqlConnection(strconnect);

            string sqlQuery1 = "INSERT INTO tbl_user(username, email, password, gender, hobbies) OUTPUT INSERTED.ID VALUES(@username, @email, @password, @gender, @hobbies)";
            string sqlQuery2 = "INSERT INTO tbl_student_cource Values(@id, @cource_id)" ;
            SqlCommand cmd1 = new SqlCommand(sqlQuery1, connect);
            SqlCommand cmd2 = new SqlCommand(sqlQuery2, connect);
            connect.Open();
            cmd1.Parameters.AddWithValue( "@username" ,txt_username.Text);
            cmd1.Parameters.AddWithValue("@email", txt_email.Text);
            cmd1.Parameters.AddWithValue("@password", txt_password.Text);
            if ( rdt_man.Checked )cmd1.Parameters.AddWithValue("@gender", rdt_man.Text);
            if (rdt_woman.Checked) cmd1.Parameters.AddWithValue("@gender", rdt_man.Text);
            string hobbies = "";
            if (chk_drawing.Checked) hobbies += chk_drawing.Text + ", ";
            if (chk_painting.Checked) hobbies += chk_painting.Text +  ", ";
            if (chk_coding.Checked) hobbies += chk_coding.Text + ", ";
            if (chk_singing.Checked) hobbies += chk_singing.Text + ", ";
            if (chk_swimming.Checked) hobbies += chk_swimming.Text;
            cmd1.Parameters.AddWithValue("@hobbies", hobbies);
            int studId = (int)(cmd1.ExecuteScalar());
            cmd2.Parameters.AddWithValue("@id", studId);
            cmd2.Parameters.AddWithValue("@cource_id", ddl_cource.SelectedValue);
            cmd2.ExecuteNonQuery();
            connect.Close();
            Response.Redirect("Login.aspx");
        }

        protected void Button2_Click(object sender, EventArgs e)
        {

        }

        public void BindCources()
        {
            SqlConnection conn = new SqlConnection(strconnect);

            string sqlQuery = "SELECT * FROM tbl_cources";

            conn.Open();
            SqlDataAdapter sda = new SqlDataAdapter(sqlQuery, conn);
            DataTable dt = new DataTable();
            
            sda.Fill(dt);
            ddl_cource.DataSource = dt;
            ddl_cource.DataValueField = "cource_id";
            ddl_cource.DataTextField = "cource_name";
            ddl_cource.DataBind();
            conn.Close();

        }

        protected void CheckBox2_CheckedChanged(object sender, EventArgs e)
        {

        }
    }
}