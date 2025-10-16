using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace cafe_temp.user
{
    public partial class menu : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;
        PagedDataSource pg;
        int row, p;
        protected void Page_Load(object sender, EventArgs e)
        {
            Filllist();
            if (Session["user"] != null && Session["user"].ToString() != "")
            {
                getcon();
                da = new SqlDataAdapter("SELECT * FROM CUser WHERE Email = '" + Session["user"].ToString() + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                int id = Convert.ToInt16(ds.Tables[0].Rows[0][0]);
                string s = ds.Tables[0].Rows[0][1].ToString();
                //Label3.Text = "Welcome :" + s;
            }
            else
            {
                Response.Redirect("../login.aspx");
            }
        }

        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "cmd_view")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                Response.Redirect("viewDetails.aspx?id=" + id);
            }
            else if (e.CommandName == "cmd_add")
            {
                da = new SqlDataAdapter("Select * from CUser where Email ='" + Session["user"] + "'", con);
                ds = new DataSet();
                da.Fill(ds);

                int userid = Convert.ToInt16(ds.Tables[0].Rows[0][0]);
                int prodid = Convert.ToInt32(e.CommandArgument);

                da = new SqlDataAdapter("Select * from product where Id = '" + prodid + "'", con);
                ds = new DataSet();
                da.Fill(ds);

                string prod_name = ds.Tables[0].Rows[0][1].ToString();
                string prod_price = ds.Tables[0].Rows[0][3].ToString();
                string img = ds.Tables[0].Rows[0][6].ToString();

                int quantity = 1;

                cmd = new SqlCommand("Insert into cart_tbl(User_Cart_Id, Prod_Cart_Id,Prod_Image, ItemName, Price, Prod_Quantity) values ('" + userid + "','" + prodid + "', '" + img + "','" + prod_name + "','" + prod_price + "','" + quantity + "')", con);
                cmd.ExecuteNonQuery();

            }
        }

        void Filllist()
        {
            getcon();
            da = new SqlDataAdapter("select * from product", con);
            ds = new DataSet();
            da.Fill(ds);
            row = ds.Tables[0].Rows.Count;
            pg = new PagedDataSource();

            pg.AllowPaging = true;
            pg.PageSize = 2;
            pg.CurrentPageIndex = Convert.ToInt32(ViewState["Id"]);

            pg.DataSource = ds.Tables[0].DefaultView;

            // Enable/disable navigation button
            //LinkButton1.Enabled = !pg.IsFirstPage;
            //LinkButton2.Enabled = !pg.IsLastPage;
            DataList1.DataSource = pg;
            DataList1.DataBind();
        }
    }
}