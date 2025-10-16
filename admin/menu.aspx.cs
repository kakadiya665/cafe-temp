using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;
using static System.Runtime.CompilerServices.RuntimeHelpers;

namespace cafe_temp.admin
{
    public partial class menu : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;
        string fnm;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        void imgupload()
        {
            if (itemImage.HasFile)
            {
                fnm = "image/" + itemImage.FileName;
                itemImage.SaveAs(Server.MapPath(fnm));
            }
        }
        protected void saveMenuItem_Click(object sender, EventArgs e)
        {
            getcon();
            imgupload();
            cmd = new SqlCommand("insert into product (ItemName,Category,Price,Description,status,image) values ('" + itemName.Text + "','" + itemCategory.SelectedValue + "','" + itemPrice.Text + "','" + itemDescription.Text + "', '" + itemStatus.SelectedValue + "','"+fnm+"')", con);
            cmd.ExecuteNonQuery();
        }
    }
}