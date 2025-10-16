using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;


namespace cafe_temp
{
    public partial class Register : System.Web.UI.Page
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
            signupFirstName.Text = "";
            signupLastName.Text = "";
            signupPassword.Text = "";
            signupPhone.Text = "";
            signupEmail.Text = "";
            confirmPassword.Text = "";
        }
        protected void btncreatacc_Click(object sender, EventArgs e)
        {
            if (btncreatacc.Text == "Create Account")
            {
                getcon();
               
                cmd = new SqlCommand("insert into CUser (FirstNane,LastName,Email,Phone,Password) values ('" + signupFirstName.Text + "','" + signupLastName.Text + "','" + signupEmail.Text + "', '" + signupPhone.Text + "','" + signupPassword.Text + "')", con);
                cmd.ExecuteNonQuery();
                
                clear();
                Response.Redirect(Request.RawUrl);
            }
        }
    }
}