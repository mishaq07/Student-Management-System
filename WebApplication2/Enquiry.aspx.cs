using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace YourNamespace
{
    public partial class EnquiryForm : Page
    {
        string connStr = @"Data Source=DESKTOP-EQ443B1;Initial Catalog=EnquiryDB;Persist Security Info=True;User ID=sa;Password=admin123;TrustServerCertificate=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if EnquiryID is passed in query string (e.g., from FollowUp.aspx Update button)
                if (!string.IsNullOrEmpty(Request.QueryString["EnquiryID"]))
                {
                    string enquiryIDStr = Request.QueryString["EnquiryID"];
                    txtEnquiryID.Text = enquiryIDStr; // Pre-fill the EnquiryID field
                    LoadEnquiryData(enquiryIDStr); // Auto-populate the form fields
                    lblMessage.Text = "Form loaded for update. Make changes and click 'Update'.";
                }
                else
                {
                    // New enquiry mode - clear fields or set defaults if needed
                    ClearForm();
                }
            }
        }

        private void LoadEnquiryData(string enquiryID)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT Name, Gender, Address, Contact, Email, DOB, School, Standard, 
                                Sibling, FatherName, GuardianMobile, Occupation, EnquiryDetails 
                                FROM StudentEnquiry WHERE EnquiryID = @ID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@ID", enquiryID);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    txtName.Text = reader["Name"].ToString();
                    rblGender.SelectedValue = reader["Gender"].ToString();
                    txtAddress.Text = reader["Address"].ToString();
                    txtContact.Text = reader["Contact"].ToString();
                    txtEmail.Text = reader["Email"].ToString();
                    txtDOB.Text = reader["DOB"] != DBNull.Value ? Convert.ToDateTime(reader["DOB"]).ToString("yyyy-MM-dd") : "";
                    txtSchool.Text = reader["School"].ToString();
                    txtStandard.Text = reader["Standard"].ToString();
                    txtSibling.Text = reader["Sibling"].ToString();
                    txtFatherName.Text = reader["FatherName"].ToString();
                    txtGuardianMobile.Text = reader["GuardianMobile"].ToString();
                    txtOccupation.Text = reader["Occupation"].ToString();
                    txtEnquiry.Text = reader["EnquiryDetails"].ToString();
                }
                else
                {
                    lblMessage.Text = "Enquiry ID not found.";
                    ClearForm();
                }
                con.Close();
            }
        }

        private void ClearForm()
        {
            txtEnquiryID.Text = "";
            txtName.Text = "";
            rblGender.ClearSelection();
            txtAddress.Text = "";
            txtContact.Text = "";
            txtEmail.Text = "";
            txtDOB.Text = "";
            txtSchool.Text = "";
            txtStandard.Text = "";
            txtSibling.Text = "";
            txtFatherName.Text = "";
            txtGuardianMobile.Text = "";
            txtOccupation.Text = "";
            txtEnquiry.Text = "";
            lblMessage.Text = "";
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Insert new enquiry (only if EnquiryID is empty)
            if (string.IsNullOrEmpty(txtEnquiryID.Text))
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = @"INSERT INTO StudentEnquiry (Name, Gender, Address, Contact, Email, DOB, School, Standard, 
                                      Sibling, FatherName, GuardianMobile, Occupation, EnquiryDetails) 
                                      VALUES (@Name, @Gender, @Address, @Contact, @Email, @DOB, @School, @Standard, 
                                      @Sibling, @FatherName, @GuardianMobile, @Occupation, @EnquiryDetails)";
                    SqlCommand cmd = new SqlCommand(query, con);
                    AddParameters(cmd);
                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                    lblMessage.Text = "Enquiry submitted successfully!";
                    ClearForm();
                }
            }
            else
            {
                lblMessage.Text = "Enquiry ID is set. Use 'Update' for existing enquiries.";
            }
        }

        protected void btnView_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtEnquiryID.Text))
            {
                LoadEnquiryData(txtEnquiryID.Text);
                lblMessage.Text = "Enquiry data loaded.";
            }
            else
            {
                lblMessage.Text = "Please enter Enquiry ID.";
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtEnquiryID.Text))
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = @"UPDATE StudentEnquiry SET Name=@Name, Gender=@Gender, Address=@Address, 
                                      Contact=@Contact, Email=@Email, DOB=@DOB, School=@School, Standard=@Standard, 
                                      Sibling=@Sibling, FatherName=@FatherName, GuardianMobile=@GuardianMobile, 
                                      Occupation=@Occupation, EnquiryDetails=@EnquiryDetails 
                                      WHERE EnquiryID=@ID";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", txtEnquiryID.Text);
                    AddParameters(cmd);
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    con.Close();
                    if (rowsAffected > 0)
                    {
                        lblMessage.Text = "Enquiry updated successfully!";
                        // Redirect back to FollowUp.aspx after update
                        Response.Redirect("FollowUp.aspx");
                    }
                    else
                    {
                        lblMessage.Text = "Update failed. Check Enquiry ID.";
                    }
                }
            }
            else
            {
                lblMessage.Text = "Please enter Enquiry ID.";
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrEmpty(txtEnquiryID.Text))
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "DELETE FROM StudentEnquiry WHERE EnquiryID = @ID";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@ID", txtEnquiryID.Text);
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    con.Close();
                    if (rowsAffected > 0)
                    {
                        lblMessage.Text = "Enquiry deleted successfully!";
                        ClearForm();
                    }
                    else
                    {
                        lblMessage.Text = "Delete failed. Check Enquiry ID.";
                    }
                }
            }
            else
            {
                lblMessage.Text = "Please enter Enquiry ID.";
            }
        }

        protected void btnLoadAll_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM StudentEnquiry";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvEnquiries.DataSource = dt;
                gvEnquiries.DataBind();
                lblMessage.Text = "All enquiries loaded.";
            }
        }

        private void AddParameters(SqlCommand cmd)
        {
            cmd.Parameters.AddWithValue("@Name", txtName.Text);
            cmd.Parameters.AddWithValue("@Gender", rblGender.SelectedValue);
            cmd.Parameters.AddWithValue("@Address", txtAddress.Text);
            cmd.Parameters.AddWithValue("@Contact", txtContact.Text);
            cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
            cmd.Parameters.AddWithValue("@DOB", string.IsNullOrEmpty(txtDOB.Text) ? (object)DBNull.Value : Convert.ToDateTime(txtDOB.Text));
            cmd.Parameters.AddWithValue("@School", txtSchool.Text);
            cmd.Parameters.AddWithValue("@Standard", txtStandard.Text);
            cmd.Parameters.AddWithValue("@Sibling", txtSibling.Text);
            cmd.Parameters.AddWithValue("@FatherName", txtFatherName.Text);
            cmd.Parameters.AddWithValue("@GuardianMobile", txtGuardianMobile.Text);
            cmd.Parameters.AddWithValue("@Occupation", txtOccupation.Text);
            cmd.Parameters.AddWithValue("@EnquiryDetails", txtEnquiry.Text);
        }
    }
}
