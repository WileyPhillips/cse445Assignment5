using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AssignmentFive
{
    public partial class WebUserControl1 : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
          //not needed rn
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if(UsernameField.Text == "TA") //assignment 5 version rework for other for 6
            {
                if(PasswordField.Text == "Cse445!")
                {
                    HttpCookie cookie = new HttpCookie("CurrentCookie"); //create cookie
                    cookie["Username"] = UsernameField.Text;
                    cookie["TimeStamp"] = DateTime.Now.ToString();
                    cookie.Expires = DateTime.Now.AddDays(1); //lasts 1 day
                    Response.Cookies.Add(cookie); //enable
                    Response.Redirect("Default.aspx");
                }
                else
                {
                    Result1.Text = "Invalid password"; //Username is TA password no Cse445!
                }

            }
            else
            {
                Result1.Text = "Username not found"; //Username not TA
            }
        }

    }
}