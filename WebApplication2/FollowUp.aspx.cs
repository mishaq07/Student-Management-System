using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace YourNamespace
{
    public partial class FollowUp : Page
    {
        string connStr = @"Data Source=DESKTOP-EQ443B1;Initial Catalog=EnquiryDB;Persist Security Info=True;User ID=sa;Password=admin123;TrustServerCertificate=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                BindGrid();
        }

        private void BindGrid()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT EnquiryID, Name, Contact, Email, Standard, Status FROM StudentEnquiry";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvEnquiries.DataSource = dt;
                gvEnquiries.DataBind();
            }
        }

        protected void gvEnquiries_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int index = Convert.ToInt32(e.CommandArgument);
            int enquiryID = Convert.ToInt32(gvEnquiries.DataKeys[index].Value);

            if (e.CommandName == "UpdateEnquiry")
            {
                Response.Redirect("Enquiry.aspx?EnquiryID=" + enquiryID);
            }
            else if (e.CommandName == "Admit")
            {
                // Redirect to Admission page with EnquiryID
                Response.Redirect("Admission.aspx?EnquiryID=" + enquiryID);
            }
            else if (e.CommandName == "DeleteEnquiry")
            {
                bool deleted = DeleteEnquiry(enquiryID);
                if (!deleted)
                    lblMessage.Text = "Cannot delete enquiry. Student has already been admitted!";
                BindGrid();
            }
        }

        protected void gvEnquiries_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvEnquiries.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void gvEnquiries_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvEnquiries.EditIndex = -1;
            BindGrid();
        }

        protected void gvEnquiries_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int enquiryID = Convert.ToInt32(gvEnquiries.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvEnquiries.Rows[e.RowIndex];

            string name = ((TextBox)row.Cells[1].Controls[0]).Text;
            string contact = ((TextBox)row.Cells[2].Controls[0]).Text;
            string email = ((TextBox)row.Cells[3].Controls[0]).Text;
            string standard = ((TextBox)row.Cells[4].Controls[0]).Text;
            string status = ((TextBox)row.Cells[5].Controls[0]).Text;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"UPDATE StudentEnquiry 
                                 SET Name=@Name, Contact=@Contact, Email=@Email, Standard=@Standard, Status=@Status
                                 WHERE EnquiryID=@ID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Contact", contact);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Standard", standard);
                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@ID", enquiryID);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            gvEnquiries.EditIndex = -1;
            BindGrid();
        }

        // Deletes an enquiry ONLY if the student hasn't been admitted yet
        private bool DeleteEnquiry(int enquiryID)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                // Check if any admission exists for this enquiry
                string checkQuery = "SELECT COUNT(*) FROM Admission WHERE EnquiryID=@ID";
                SqlCommand cmdCheck = new SqlCommand(checkQuery, con);
                cmdCheck.Parameters.AddWithValue("@ID", enquiryID);
                int count = (int)cmdCheck.ExecuteScalar();

                if (count > 0)
                {
                    // Cannot delete because admission exists
                    return false;
                }

                // Safe to delete
                string deleteQuery = "DELETE FROM StudentEnquiry WHERE EnquiryID=@ID";
                SqlCommand cmdDelete = new SqlCommand(deleteQuery, con);
                cmdDelete.Parameters.AddWithValue("@ID", enquiryID);
                cmdDelete.ExecuteNonQuery();
                return true;
            }
        }
    }
}
