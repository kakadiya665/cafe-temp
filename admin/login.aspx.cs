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
    public partial class login1 : System.Web.UI.Page
    {
        String s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;
        String fnm;
        int i;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            if (adminEmail.Text != null && adminPassword.Text != null)
            {
                getcon();
                cmd = new SqlCommand("SELECT COUNT(*) FROM AdminUser WHERE Email='" + adminEmail.Text + "' AND Password='" + adminPassword.Text + "'", con);
                i = Convert.ToInt32(cmd.ExecuteScalar());

                if (i > 0)
                {
                    Session["user"] = adminEmail.Text;
                    Response.Redirect("Index.aspx");
                }

            }
        }
    }
}