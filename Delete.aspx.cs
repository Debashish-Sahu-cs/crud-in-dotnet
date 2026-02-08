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
    public partial class Delete : System.Web.UI.Page
    {
        string strcon = System.Configuration.ConfigurationManager.ConnectionStrings["CRUDDB"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            BindGridView();
        }

        public void BindGridView()
        {
            SqlConnection conn = new SqlConnection(strcon);

            string sqlQuery = "Select * from tbl_User";

            conn.Open();
            SqlDataAdapter sda = new SqlDataAdapter(sqlQuery, conn);

            DataTable dt = new DataTable();
            sda.Fill(dt);
            
            gv_display_users.DataSource = dt;
            gv_display_users.DataBind();
            conn.Close();
        }

        protected void gv_display_users_SelectedIndexChanged(object sender, EventArgs e)
        {
            
        }

        protected void btn_delete_Click(object sender, EventArgs e)
        {
            GridViewRow row = gv_display_users.SelectedRow;

            txt_selected_id.Text = row.Cells[1].Text;

            SqlConnection conn = new SqlConnection(strcon);

            string sqlQuery = "DELETE FROM tbl_user WHERE id = @id";

            SqlCommand cmd = new SqlCommand(sqlQuery, conn);
            cmd.Parameters.AddWithValue("@id", row.Cells[1].Text);
            conn.Open();
            cmd.ExecuteNonQuery();
            conn.Close();
        }
    }
}