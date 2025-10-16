using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace cafe_temp
{
    public partial class login : System.Web.UI.Page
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
        protected void btnSignin_Click(object sender, EventArgs e)
        {
            if (loginEmail.Text != null && loginPassword.Text != null)
            {
                getcon();
                cmd = new SqlCommand("SELECT COUNT(*) FROM CUser WHERE Email='" + loginEmail.Text + "' AND Password='" + loginPassword.Text + "'", con);
                i = Convert.ToInt32(cmd.ExecuteScalar());

                if (i > 0)
                {
                    Session["user"] = loginEmail.Text;
                    Response.Redirect("user/userIndex.aspx");
                }
              
            }
        }
    }
}