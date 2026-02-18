using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;

namespace School
{
    public partial class StudentDashboard : Page
    {
        string conStr = @"Data Source=DESKTOP-EQ443B1;Initial Catalog=EnquiryDB;User ID=sa;Password=admin123;TrustServerCertificate=True";

        // AdmissionID persisted via HiddenField - survives every postback
        int AdmissionID
        {
            get { int id = 0; int.TryParse(hfAdmissionID.Value, out id); return id; }
            set { hfAdmissionID.Value = value.ToString(); }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            LoadStudents(); // always reload sidebar

            if (!IsPostBack)
            {
                int aid = 0;
                if (Request.QueryString["AdmissionID"] != null &&
                    int.TryParse(Request.QueryString["AdmissionID"], out aid) && aid > 0)
                {
                    AdmissionID = aid;
                    ShowStudentPanel(true);
                    LoadAllStudentData();
                }
                else
                {
                    ShowStudentPanel(false);
                }
            }
            else
            {
                if (AdmissionID > 0)
                    ShowStudentPanel(true);
            }
        }

        void ShowStudentPanel(bool show)
        {
            pnlNoStudent.Visible = !show;
            divStudentDetails.Visible = show;
        }

        void LoadAllStudentData()
        {
            LoadStudentDetails();
            LoadGuardianInfo();
            LoadPaymentDetails();
            LoadInstallments();
        }

        void LoadStudents()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conStr))
                {
                    SqlDataAdapter da = new SqlDataAdapter("SELECT AdmissionID, Name FROM Admission ORDER BY Name", con);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    rptStudents.DataSource = dt;
                    rptStudents.DataBind();
                }
            }
            catch (Exception ex) { System.Diagnostics.Debug.WriteLine("LoadStudents: " + ex.Message); }
        }

        void LoadStudentDetails()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conStr))
                {
                    SqlCommand cmd = new SqlCommand(@"
                        SELECT Name,Gender,Contact,Email,DOB,School,Standard,Subjects
                        FROM Admission WHERE AdmissionID=@ID", con);
                    cmd.Parameters.AddWithValue("@ID", AdmissionID);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        lblName.Text = dr["Name"] != DBNull.Value ? dr["Name"].ToString() : "N/A";
                        lblGender.Text = dr["Gender"] != DBNull.Value ? dr["Gender"].ToString() : "N/A";
                        lblContact.Text = dr["Contact"] != DBNull.Value ? dr["Contact"].ToString() : "N/A";
                        lblEmail.Text = dr["Email"] != DBNull.Value ? dr["Email"].ToString() : "N/A";
                        lblDOB.Text = dr["DOB"] != DBNull.Value ? Convert.ToDateTime(dr["DOB"]).ToString("dd MMM yyyy") : "N/A";
                        lblSchool.Text = dr["School"] != DBNull.Value ? dr["School"].ToString() : "N/A";
                        lblStandard.Text = dr["Standard"] != DBNull.Value ? dr["Standard"].ToString() : "N/A";
                        lblSubjects.Text = dr["Subjects"] != DBNull.Value ? dr["Subjects"].ToString() : "N/A";
                    }
                    dr.Close();
                }
            }
            catch (Exception ex) { lblName.Text = "Error: " + ex.Message; }
        }

        void LoadGuardianInfo()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conStr))
                {
                    SqlCommand cmd = new SqlCommand(@"
                        SELECT E.FatherName, E.Occupation, E.GuardianMobile
                        FROM Admission A
                        LEFT JOIN StudentEnquiry E ON A.EnquiryID = E.EnquiryID
                        WHERE A.AdmissionID=@ID", con);
                    cmd.Parameters.AddWithValue("@ID", AdmissionID);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        lblFatherName.Text = dr["FatherName"] != DBNull.Value ? dr["FatherName"].ToString() : "N/A";
                        lblGuardianWork.Text = dr["Occupation"] != DBNull.Value ? dr["Occupation"].ToString() : "N/A";
                        lblGuardianMobile.Text = dr["GuardianMobile"] != DBNull.Value ? dr["GuardianMobile"].ToString() : "N/A";
                    }
                    else { lblFatherName.Text = lblGuardianWork.Text = lblGuardianMobile.Text = "N/A"; }
                    dr.Close();
                }
            }
            catch (Exception ex) { lblFatherName.Text = "Error: " + ex.Message; }
        }

        void LoadPaymentDetails()
        {
            try
            {
                RecalculatePaymentAmounts();

                using (SqlConnection con = new SqlConnection(conStr))
                {
                    SqlCommand cmd = new SqlCommand(@"
                        SELECT TotalFee, PaidAmount, RemainingAmount
                        FROM Payment WHERE AdmissionID=@ID", con);
                    cmd.Parameters.AddWithValue("@ID", AdmissionID);
                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        decimal total = dr["TotalFee"] != DBNull.Value ? Convert.ToDecimal(dr["TotalFee"]) : 0;
                        decimal paid = dr["PaidAmount"] != DBNull.Value ? Convert.ToDecimal(dr["PaidAmount"]) : 0;
                        decimal remaining = dr["RemainingAmount"] != DBNull.Value ? Convert.ToDecimal(dr["RemainingAmount"]) : 0;
                        lblTotal.Text = "Rs. " + total.ToString("N2");
                        lblPaid.Text = "Rs. " + paid.ToString("N2");
                        lblRemaining.Text = "Rs. " + remaining.ToString("N2");
                    }
                    else { lblTotal.Text = lblPaid.Text = lblRemaining.Text = "Rs. 0.00"; }
                    dr.Close();
                }
                LoadNextDueDate();
            }
            catch (Exception ex) { lblTotal.Text = "Error: " + ex.Message; System.Diagnostics.Debug.WriteLine("LoadPaymentDetails: " + ex.Message); }
        }

        void RecalculatePaymentAmounts()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conStr))
                {
                    // YOUR Installments table has: InstallmentID, PaymentID, InstallmentNo, DueDate, Amount, Status
                    // YOUR Payment table has: PaymentID, AdmissionID, TotalFee, PaymentType, PaidAmount, RemainingAmount, PaymentDate, DownPayment
                    // NO PaidDate column in Installments - fixed here
                    SqlCommand cmd = new SqlCommand(@"
                        UPDATE Payment
                        SET
                            PaidAmount = ISNULL(DownPayment,0) + (
                                SELECT ISNULL(SUM(I.Amount),0)
                                FROM Installments I
                                WHERE I.PaymentID = Payment.PaymentID
                                  AND I.Status = 'Paid'
                            ),
                            RemainingAmount = TotalFee - (
                                ISNULL(DownPayment,0) + (
                                    SELECT ISNULL(SUM(I.Amount),0)
                                    FROM Installments I
                                    WHERE I.PaymentID = Payment.PaymentID
                                      AND I.Status = 'Paid'
                                )
                            )
                        WHERE AdmissionID = @ID", con);
                    cmd.Parameters.AddWithValue("@ID", AdmissionID);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            catch (Exception ex) { System.Diagnostics.Debug.WriteLine("RecalcPayment: " + ex.Message); }
        }

        void LoadNextDueDate()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conStr))
                {
                    SqlCommand cmd = new SqlCommand(@"
                        SELECT TOP 1 I.DueDate
                        FROM Installments I
                        JOIN Payment P ON I.PaymentID = P.PaymentID
                        WHERE P.AdmissionID = @ID
                          AND I.Status = 'Pending'
                        ORDER BY I.DueDate ASC", con);
                    cmd.Parameters.AddWithValue("@ID", AdmissionID);
                    con.Open();
                    object result = cmd.ExecuteScalar();
                    if (result != null && result != DBNull.Value)
                    {
                        DateTime dt = Convert.ToDateTime(result);
                        lblNextDue.Text = dt.ToString("dd MMM yyyy");
                        if (dt < DateTime.Now) lblNextDue.Text += " Warning";
                    }
                    else { lblNextDue.Text = "All Paid"; }
                }
            }
            catch (Exception ex) { lblNextDue.Text = "N/A"; System.Diagnostics.Debug.WriteLine("NextDueDate: " + ex.Message); }
        }

        void LoadInstallments()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(conStr))
                {
                    // Exact columns from your Installments table:
                    // InstallmentID, PaymentID, InstallmentNo, DueDate, Amount, Status
                    SqlDataAdapter da = new SqlDataAdapter(@"
                        SELECT I.InstallmentID, I.InstallmentNo, I.DueDate, I.Amount, I.Status
                        FROM Installments I
                        JOIN Payment P ON I.PaymentID = P.PaymentID
                        WHERE P.AdmissionID = @ID
                        ORDER BY I.InstallmentNo", con);
                    da.SelectCommand.Parameters.AddWithValue("@ID", AdmissionID);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvInstallments.DataSource = dt;
                    gvInstallments.DataBind();
                    gvInstallments.Visible = dt.Rows.Count > 0;
                }
            }
            catch (Exception ex) { System.Diagnostics.Debug.WriteLine("LoadInstallments: " + ex.Message); gvInstallments.Visible = false; }
        }

        // PAY NOW BUTTON - This is the fixed handler
        protected void gvInstallments_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName != "Pay") return;

            try
            {
                int installmentID = Convert.ToInt32(e.CommandArgument);

                System.Diagnostics.Debug.WriteLine($"[PAY CLICKED] InstallmentID={installmentID} AdmissionID={AdmissionID}");

                if (AdmissionID <= 0)
                {
                    System.Diagnostics.Debug.WriteLine("ERROR: AdmissionID missing!");
                    return;
                }

                using (SqlConnection con = new SqlConnection(conStr))
                {
                    con.Open();

                    // FIXED: Only updating Status - NO PaidDate column in your Installments table
                    SqlCommand cmd = new SqlCommand(@"
                        UPDATE Installments
                        SET Status = 'Paid'
                        WHERE InstallmentID = @InstallmentID
                          AND Status = 'Pending'", con);

                    cmd.Parameters.AddWithValue("@InstallmentID", installmentID);
                    int rows = cmd.ExecuteNonQuery();

                    System.Diagnostics.Debug.WriteLine($"[PAY] Rows updated = {rows}");
                }

                // Reload UI after payment
                ShowStudentPanel(true);
                LoadPaymentDetails();   // updates PaidAmount, RemainingAmount cards
                LoadInstallments();     // refreshes grid - paid row turns green
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("RowCommand ERROR: " + ex.Message);
            }
        }

        protected void gvInstallments_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.DataRow) return;

            try
            {
                string status = DataBinder.Eval(e.Row.DataItem, "Status").ToString();
                Button btnPay = e.Row.FindControl("btnPay") as Button;

                if (status.Equals("Paid", StringComparison.OrdinalIgnoreCase))
                {
                    e.Row.Cells[3].ForeColor = System.Drawing.Color.Green;
                    e.Row.Cells[3].Font.Bold = true;
                    if (btnPay != null)
                    {
                        btnPay.Enabled = false;
                        btnPay.Text = "Paid";
                        btnPay.CssClass = "paybtn-disabled";
                    }
                }
                else
                {
                    e.Row.Cells[3].ForeColor = System.Drawing.Color.Red;
                    e.Row.Cells[3].Font.Bold = true;
                    if (btnPay != null)
                    {
                        btnPay.Enabled = true;
                        btnPay.Text = "Pay Now";
                        btnPay.CssClass = "paybtn";
                    }
                }
            }
            catch (Exception ex) { System.Diagnostics.Debug.WriteLine("RowDataBound: " + ex.Message); }
        }
    }
}