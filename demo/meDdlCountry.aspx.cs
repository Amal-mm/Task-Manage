using Amal9909.App_Code;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Amal9909.demo
{
    public partial class meDdlCountry : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (!Page.IsPostBack)
            {
                populateDdlcountry();
                populateCblcountry();
                populateRblcountry();
            }

        }

        protected void populateDdlcountry()
        {
            CRUD myCrud = new CRUD();
            string mySql = @"select country, countryId from country";
            SqlDataReader dr = myCrud.getDrPassSql(mySql);
            ddlCountry.DataValueField = "countryId";
            ddlCountry.DataTextField = "country";
            ddlCountry.DataSource = dr;
            ddlCountry.DataBind();
        }

        protected void populateCblcountry()
        {
            CRUD myCrud = new CRUD();
            string mySql = @"select country, countryId from country";
            SqlDataReader dr = myCrud.getDrPassSql(mySql);
            cblCountry.DataValueField = "countryId";
            cblCountry.DataTextField = "country";
            cblCountry.DataSource = dr;
            cblCountry.DataBind();
        }
        protected void populateRblcountry()
        {
            CRUD myCrud = new CRUD();
            string mySql = @"select country, countryId from country";
            SqlDataReader dr = myCrud.getDrPassSql(mySql);
            rblCountry.DataValueField = "countryId";
            rblCountry.DataTextField = "country";
            rblCountry.DataSource = dr;
            rblCountry.DataBind();
        }



        protected void btnCountry_Click(object sender, EventArgs e)
        {
            string myCountry = ddlCountry.SelectedItem.Text;
            lblOutput.Text = "selected country is:  " + myCountry;
        }

        protected void cbtnCountry_Click(object sender, EventArgs e)
        {
            string selectedCountries = "";// لتخزين الدول اللي اختارها اليوزر

            foreach (ListItem item in cblCountry.Items)// لوب يمر على كل الدول الموجوده في الشك بوكس
            {
                if (item.Selected)// اتاكد اذا العنصر هذا محدد من قبل اليوزر ولا لا
                {
                    selectedCountries += item.Text + ", ";//  اضافة العنصر المختار في المتغير اللي انشأته فوق
                }
            }

            lblOut.Text = "Selected countries are: " + selectedCountries;// طباعته في الليبل
        }

        protected void rcbtnCountry_Click(object sender, EventArgs e)
        {
            string selectedCountries = "";

            foreach (ListItem item in rblCountry.Items)

                if (item.Selected)
                {
                    selectedCountries += item.Text + " ";
                }

            lblOu.Text = "Selected countries are: " + selectedCountries;
        }

        protected void cblCountry_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void cblCountry_SelectedIndexChanged1(object sender, EventArgs e)
        {

        }

        protected void rblCountry_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}