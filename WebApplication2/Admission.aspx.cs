using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace YourNamespace
{
    public partial class Admission : Page
    {
        string connStr = @"Data Source=DESKTOP-EQ443B1;Initial Catalog=EnquiryDB;User ID=sa;Password=admin123;TrustServerCertificate=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Text = "";
                BindGrid();

                // Auto-populate from EnquiryID if provided in query string (e.g., from FollowUp.aspx Admit button)
                if (!string.IsNullOrEmpty(Request.QueryString["EnquiryID"]))
                {
                    int enquiryID;
                    if (int.TryParse(Request.QueryString["EnquiryID"], out enquiryID))
                    {
                        FillFromEnquiry(enquiryID);
                        lblMessage.Text = "Form loaded for admission. Click 'Admit Student' to proceed.";
                        lblMessage.ForeColor = System.Drawing.Color.Green;
                    }
                    else
                    {
                        lblMessage.Text = "Invalid Enquiry ID.";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                    }
                }
            }
        }

        private void FillFromEnquiry(int enquiryID)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM StudentEnquiry WHERE EnquiryID=@EnquiryID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@EnquiryID", enquiryID);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    hfEnquiryID.Value = enquiryID.ToString();
                    DataRow dr = dt.Rows[0];
                    txtName.Text = dr["Name"].ToString();
                    txtGender.Text = dr["Gender"].ToString();
                    txtContact.Text = dr["Contact"].ToString();
                    txtEmail.Text = dr["Email"].ToString();
                    txtDOB.Text = dr["DOB"] != DBNull.Value ? Convert.ToDateTime(dr["DOB"]).ToString("yyyy-MM-dd") : "";
                    txtSchool.Text = dr["School"].ToString();
                    txtStandard.Text = dr["Standard"].ToString();
                    txtFatherName.Text = dr["FatherName"].ToString();
                    txtGuardianMobile.Text = dr["GuardianMobile"].ToString();
                    // Note: Subjects is not in StudentEnquiry, so leave it blank for manual entry
                }
                else
                {
                    lblMessage.Text = "Enquiry ID not found.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        protected void btnAdmit_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"INSERT INTO Admission
            (EnquiryID, Name, Gender, Contact, Email, DOB, School, Standard, FatherName, GuardianMobile, Subjects)
            VALUES
            (@EnquiryID, @Name, @Gender, @Contact, @Email, @DOB, @School, @Standard, @FatherName, @GuardianMobile, @Subjects);
            SELECT SCOPE_IDENTITY();";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@EnquiryID",
                    string.IsNullOrEmpty(hfEnquiryID.Value) ? (object)DBNull.Value : Convert.ToInt32(hfEnquiryID.Value));

                cmd.Parameters.AddWithValue("@Name", txtName.Text);
                cmd.Parameters.AddWithValue("@Gender", txtGender.Text);
                cmd.Parameters.AddWithValue("@Contact", txtContact.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);

                if (DateTime.TryParse(txtDOB.Text, out DateTime dob))
                    cmd.Parameters.AddWithValue("@DOB", dob);
                else
                    cmd.Parameters.AddWithValue("@DOB", DBNull.Value);

                cmd.Parameters.AddWithValue("@School",
                    string.IsNullOrWhiteSpace(txtSchool.Text) ? (object)DBNull.Value : txtSchool.Text);
                cmd.Parameters.AddWithValue("@Standard", txtStandard.Text);
                cmd.Parameters.AddWithValue("@FatherName", txtFatherName.Text);
                cmd.Parameters.AddWithValue("@GuardianMobile", txtGuardianMobile.Text);
                cmd.Parameters.AddWithValue("@Subjects", txtSubjects.Text);

                con.Open();
                int admissionID = Convert.ToInt32(cmd.ExecuteScalar());

                Response.Redirect("Payment.aspx?AdmissionID=" + admissionID);
            }
        }


        protected void btnView_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtAdmissionID.Text, out int admissionID))
            {
                lblMessage.Text = "❌ Enter a valid Admission ID.";
                return;
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Admission WHERE AdmissionID=@AdmissionID";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                da.SelectCommand.Parameters.AddWithValue("@AdmissionID", admissionID);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    DataRow dr = dt.Rows[0];
                    txtName.Text = dr["Name"].ToString();
                    txtGender.Text = dr["Gender"].ToString();
                    txtContact.Text = dr["Contact"].ToString();
                    txtEmail.Text = dr["Email"].ToString();
                    txtDOB.Text = dr["DOB"] != DBNull.Value ? Convert.ToDateTime(dr["DOB"]).ToString("yyyy-MM-dd") : "";
                    txtSchool.Text = dr["School"].ToString();
                    txtStandard.Text = dr["Standard"].ToString();
                    txtFatherName.Text = dr["FatherName"].ToString();
                    txtGuardianMobile.Text = dr["GuardianMobile"].ToString();
                    txtSubjects.Text = dr["Subjects"].ToString();
                    lblMessage.Text = "✅ Admission data loaded.";
                }
                else
                {
                    lblMessage.Text = "❌ No record found.";
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtAdmissionID.Text, out int admissionID))
            {
                lblMessage.Text = "❌ Invalid Admission ID.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    // Prepare dynamic update
                    string query = "UPDATE Admission SET ";
                    List<string> updates = new List<string>();
                    SqlCommand cmd = new SqlCommand();
                    cmd.Connection = con;

                    if (!string.IsNullOrWhiteSpace(txtName.Text))
                    {
                        updates.Add("Name=@Name");
                        cmd.Parameters.AddWithValue("@Name", txtName.Text);
                    }

                    if (!string.IsNullOrWhiteSpace(txtGender.Text))
                    {
                        updates.Add("Gender=@Gender");
                        cmd.Parameters.AddWithValue("@Gender", txtGender.Text);
                    }

                    if (!string.IsNullOrWhiteSpace(txtContact.Text))
                    {
                        updates.Add("Contact=@Contact");
                        cmd.Parameters.AddWithValue("@Contact", txtContact.Text);
                    }

                    if (!string.IsNullOrWhiteSpace(txtEmail.Text))
                    {
                        updates.Add("Email=@Email");
                        cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                    }

                    if (!string.IsNullOrWhiteSpace(txtDOB.Text))
                    {
                        if (DateTime.TryParse(txtDOB.Text, out DateTime dob))
                        {
                            updates.Add("DOB=@DOB");
                            cmd.Parameters.AddWithValue("@DOB", dob);
                        }
                    }

                    if (!string.IsNullOrWhiteSpace(txtSchool.Text))
                    {
                        updates.Add("School=@School");
                        cmd.Parameters.AddWithValue("@School", txtSchool.Text);
                    }

                    if (!string.IsNullOrWhiteSpace(txtStandard.Text))
                    {
                        updates.Add("Standard=@Standard");
                        cmd.Parameters.AddWithValue("@Standard", txtStandard.Text);
                    }

                    if (!string.IsNullOrWhiteSpace(txtFatherName.Text))
                    {
                        updates.Add("FatherName=@FatherName");
                        cmd.Parameters.AddWithValue("@FatherName", txtFatherName.Text);
                    }

                    if (!string.IsNullOrWhiteSpace(txtGuardianMobile.Text))
                    {
                        updates.Add("GuardianMobile=@GuardianMobile");
                        cmd.Parameters.AddWithValue("@GuardianMobile", txtGuardianMobile.Text);
                    }

                    if (!string.IsNullOrWhiteSpace(txtSubjects.Text))
                    {
                        updates.Add("Subjects=@Subjects");
                        cmd.Parameters.AddWithValue("@Subjects", txtSubjects.Text);
                    }

                    if (updates.Count == 0)
                    {
                        lblMessage.Text = "❌ Please enter at least one field to update.";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        return;
                    }

                    query += string.Join(", ", updates);
                    query += " WHERE AdmissionID=@AdmissionID";
                    cmd.CommandText = query;
                    cmd.Parameters.AddWithValue("@AdmissionID", admissionID);

                    int rows = cmd.ExecuteNonQuery();

                    if (rows > 0)
                    {
                        lblMessage.Text = "✅ Admission updated successfully!";
                        lblMessage.ForeColor = System.Drawing.Color.Green;
                    }
                    else
                    {
                        lblMessage.Text = "❌ No record found with this ID or nothing changed.";
                        lblMessage.ForeColor = System.Drawing.Color.Blue;
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "❌ Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtAdmissionID.Text, out int admissionID))
            {
                lblMessage.Text = "❌ Enter a valid Admission ID.";
                return;
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "DELETE FROM Admission WHERE AdmissionID=@AdmissionID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@AdmissionID", admissionID);
                con.Open();
                int rows = cmd.ExecuteNonQuery();
                lblMessage.Text = rows > 0 ? "✅ Admission deleted." : "❌ No record found.";
                BindGrid();
            }
        }

        private void BindGrid()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Admission", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvAdmissions.DataSource = dt;
                gvAdmissions.DataBind();
            }
        }

        protected void gvAdmissions_SelectedIndexChanged(object sender, EventArgs e)
        {
            int admissionID = Convert.ToInt32(gvAdmissions.SelectedDataKey.Value);
            txtAdmissionID.Text = admissionID.ToString();
            btnView_Click(null, null); // Load data for selected row
        }
    }
}
