using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRUD_for_learning
{
    public partial class Update : System.Web.UI.Page
    {
        string strconn = System.Configuration.ConfigurationManager.ConnectionStrings["CRUDDB"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            BindGridView();
            DDLBind();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlConnection conn = new SqlConnection(strconn);

            string sqlQuery = @"UPDATE tbl_user 
                                SET username = @username , email = @email , password = @password, 
                                gender = @gender, hobbies = @hobbies
                                WHERE id = @id";
            conn.Open();
            SqlCommand cmd = new SqlCommand(sqlQuery, conn);
            cmd.Parameters.AddWithValue("@username", txt_username.Text);
            cmd.Parameters.AddWithValue("@email", txt_email.Text);
            cmd.Parameters.AddWithValue("@password", txt_password.Text);
            if (rdt_man.Checked) cmd.Parameters.AddWithValue("@gender", rdt_man.Text);
            if (rdt_woman.Checked) cmd.Parameters.AddWithValue("@gender", rdt_woman.Text);
            string hobbies = "";
            if (chk_coding.Checked) hobbies += chk_coding.Text + ", ";
            if (chk_drawing.Checked) hobbies += chk_drawing.Text + ", ";
            if (chk_painting.Checked) hobbies += chk_painting.Text + ", ";
            if (chk_singing.Checked) hobbies += chk_singing.Text + ", ";
            if (chk_swimming.Checked) hobbies += chk_swimming.Text;

            cmd.Parameters.AddWithValue("@hobbies", hobbies);
            cmd.Parameters.AddWithValue("@id", txt_id.Text);
            cmd.ExecuteNonQuery();
            lbl_updatestatus.Text = "Details updated successfully.👍";
            conn.Close();
            gv_user_details.SelectedIndex = -1;
            Button2_Click(sender, e);


        }

        public void BindGridView()
        {
            SqlConnection conn = new SqlConnection(strconn);

            string sqlQuery = "Select TU.* , TC.cource_name FROM tbl_cources TC Join tbl_student_cource TSC ON TC.cource_id = TSC.cource_id \r\nJoin tbl_user TU ON TU.id = TSC.id;";
            conn.Open();
            SqlDataAdapter sda = new SqlDataAdapter(sqlQuery, conn);
            DataTable  dt = new DataTable();

            sda.Fill(dt);
            gv_user_details.DataSource = dt;
            gv_user_details.DataBind();
            conn.Close();
        }

        
        protected void Button2_Click(object sender, EventArgs e)
        {
            txt_id.Text = "";
            txt_username.Text = "";
            txt_email.Text = "";
            txt_password.Text = "";
            rdt_man.Checked = false;
            rdt_woman.Checked = false;
            chk_coding.Checked = false;
            chk_drawing.Checked = false;
            chk_painting.Checked = false;
            chk_swimming.Checked = false;
            chk_singing.Checked = false;
            ddl_cource.SelectedIndex = 0;
            lbl_updatestatus.Text = "";
        }

        public void DDLBind()
        {
            SqlConnection conn = new SqlConnection(strconn);

            string sqlQuery = "SELECT * FROM tbl_cources";

            conn.Open();
            SqlDataAdapter sda = new SqlDataAdapter(sqlQuery, conn);

            DataTable dt = new DataTable();

            sda.Fill(dt);
            ddl_cource.DataSource = dt;
            ddl_cource.DataTextField = "cource_name";
            ddl_cource.DataValueField = "cource_id";
            ddl_cource.DataBind();
            conn.Close();
        }

        protected void gv_user_details_SelectedIndexChanged(object sender, EventArgs e)
        {
            Button2_Click(sender, e);
            GridViewRow row = gv_user_details.SelectedRow;
            txt_id.Text = row.Cells[1].Text;
            txt_username.Text = row.Cells[2].Text;
            txt_email.Text = row.Cells[3].Text;
            txt_password.Text = row.Cells[4].Text;
            if(rdt_man.Text == row.Cells[5].Text) rdt_man.Checked = true;
            if (rdt_woman.Text == row.Cells[5].Text) rdt_woman.Checked = true;
            string[] hobbies = row.Cells[6].Text.Split(new String[] { ", " }, StringSplitOptions.None);
            for(int i = 0; i < hobbies.Length; i++)
            {
                if (hobbies[i] == chk_coding.Text) chk_coding.Checked = true;
                if (hobbies[i] == chk_drawing.Text) chk_drawing.Checked = true;
                if (hobbies[i] == chk_painting.Text) chk_painting.Checked = true;
                if (hobbies[i] == chk_singing.Text) chk_singing.Checked = true;
                if (hobbies[i] == chk_swimming.Text) chk_swimming.Checked = true;
            }

            for(int i = 0; i < ddl_cource.Items.Count; i++)
            {
                if (row.Cells[7].Text == ddl_cource.Items[i].Text)
                {
                    ddl_cource.SelectedIndex = i;
                }
            }

        }
    }
}