using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace cafe_temp.admin
{
    public partial class register1 : System.Web.UI.Page
    {
        String s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;
        String fnm;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }
        void clear()
        {
            firstName.Text = "";
            lastName.Text = "";
            adminEmail.Text = "";
            adminPassword.Text = "";
            adminPhone.Text = "";
            confirmPassword.Text = "";
        }
        protected void btncaa_Click(object sender, EventArgs e)
        {
            if (btncaa.Text == "Create Admin Account")
            {
                getcon();

                cmd = new SqlCommand("insert into AdminUser (FirstNane,LastName,Email,Phone,Password) values ('" + firstName.Text + "','" + lastName.Text + "','" + adminEmail.Text + "', '" + adminPhone.Text + "','" + adminPassword.Text + "')", con);
                cmd.ExecuteNonQuery();

                clear();
                Response.Redirect(Request.RawUrl);
            }
        }
    }
}