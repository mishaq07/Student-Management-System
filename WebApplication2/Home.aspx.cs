using System;

namespace WebApplication2
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("login.aspx");
        }

        protected void btnEnquiry_Click(object sender, EventArgs e)
        {
            Response.Redirect("Enquiry.aspx");
        }

        protected void btnFollowUp_Click(object sender, EventArgs e)
        {
            Response.Redirect("FollowUp.aspx");
        }

        protected void btnAdmission_Click(object sender, EventArgs e)
        {
            Response.Redirect("Admission.aspx");
        }

    }
}
