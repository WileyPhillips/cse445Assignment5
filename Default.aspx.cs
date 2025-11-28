using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AssignmentFive
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.Cookies["CurrentCookie"] != null)
            { //has logged in
                WebUserControl1.Visible = false;
                TheSite.Visible = true;
                UserLabel.Text = "User: " + Request.Cookies["CurrentCookie"]["Username"];
            }
            else
            { //hasnt logged in
                WebUserControl1.Visible = true;
                TheSite.Visible = false;
            }
        }

        protected void ButtonCF_Click(object sender, EventArgs e)
        {
            ServiceReference1.Service1Client prxy = new ServiceReference1.Service1Client();
            try
            {
                int c = int.Parse(LabelCF.Text); //get the user inputed celsius value
                int f = prxy.c2f(c); //convert via web service
                ResultCF.Text = f.ToString(); //display the int as a string for the label
            }
            catch (FormatException)
            {
                ResultCF.Text = "Error: Invalid Input";
            }

        }

        protected void ButtonFC_Click(object sender, EventArgs e)
        {
            ServiceReference1.Service1Client prxy = new ServiceReference1.Service1Client();
            try
            {
                int fahrenheit = int.Parse(LabelFC.Text); //get the user inputed fahrenheit value
                int celsius = prxy.f2c(fahrenheit); //convert via web service
                ResultFC.Text = celsius.ToString(); //display the int as a string for the label
            }
            catch (FormatException)
            {
                ResultFC.Text = "Error: Invalid Input";
            }
        }

        protected void btnSubmissionPage_Click(object sender, EventArgs e)
        {
            Response.Redirect("WebForm1.aspx");
        }
    }
}