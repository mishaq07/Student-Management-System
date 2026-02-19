using OfficeOpenXml;
using System;
using System.ComponentModel;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace School
{
    public partial class Report : Page
    {
        string conStr = @"Data Source=DESKTOP-EQ443B1;Initial Catalog=EnquiryDB;User ID=sa;Password=admin123;TrustServerCertificate=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set default dates
                txtStartDate.Text = DateTime.Now.AddMonths(-1).ToString("yyyy-MM-dd");
                txtEndDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        // ========================================
        // STUDENT REPORTS
        // ========================================

        protected void btnStudentStrength_Click(object sender, EventArgs e)
        {
            ShowFilters(false);
            lblReportTitle.Text = "Student Strength Report";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
                    SELECT 
                        A.AdmissionID,
                        A.Name,
                        A.Gender,
                        A.Standard,
                        A.Contact,
                        A.Email,
                        A.AdmissionDate,
                        CASE 
                            WHEN P.RemainingAmount = 0 THEN 'Fully Paid'
                            WHEN P.RemainingAmount > 0 THEN 'Pending'
                            ELSE 'No Payment'
                        END AS PaymentStatus
                    FROM Admission A
                    LEFT JOIN Payment P ON A.AdmissionID = P.AdmissionID
                    ORDER BY A.AdmissionDate DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvReport.DataSource = dt;
                gvReport.DataBind();

                LoadSummaryData();
                ShowReport();
            }
        }

        protected void btnAdmissionReport_Click(object sender, EventArgs e)
        {
            ShowFilters(true);
            lblReportTitle.Text = "Admission Report";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
                    SELECT 
                        A.AdmissionID,
                        A.Name,
                        A.Gender,
                        A.Standard,
                        A.School,
                        A.Contact,
                        FORMAT(A.AdmissionDate, 'dd MMM yyyy') AS AdmissionDate,
                        A.FatherName,
                        A.Subjects
                    FROM Admission A
                    WHERE A.AdmissionDate BETWEEN @StartDate AND @EndDate";

                if (!string.IsNullOrEmpty(ddlStandard.SelectedValue))
                {
                    query += " AND A.Standard = @Standard";
                }

                query += " ORDER BY A.AdmissionDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@StartDate", txtStartDate.Text);
                cmd.Parameters.AddWithValue("@EndDate", txtEndDate.Text);

                if (!string.IsNullOrEmpty(ddlStandard.SelectedValue))
                {
                    cmd.Parameters.AddWithValue("@Standard", ddlStandard.SelectedValue);
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvReport.DataSource = dt;
                gvReport.DataBind();

                LoadSummaryData();
                ShowReport();
            }
        }

        protected void btnStandardWise_Click(object sender, EventArgs e)
        {
            ShowFilters(false);
            lblReportTitle.Text = "Standard-wise Student Distribution";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
                    SELECT 
                        ISNULL(A.Standard, 'Not Specified') AS Standard,
                        COUNT(*) AS TotalStudents,
                        SUM(CASE WHEN A.Gender = 'Male' THEN 1 ELSE 0 END) AS Male,
                        SUM(CASE WHEN A.Gender = 'Female' THEN 1 ELSE 0 END) AS Female,
                        SUM(CASE WHEN P.RemainingAmount = 0 THEN 1 ELSE 0 END) AS FullyPaid,
                        SUM(CASE WHEN P.RemainingAmount > 0 THEN 1 ELSE 0 END) AS Pending
                    FROM Admission A
                    LEFT JOIN Payment P ON A.AdmissionID = P.AdmissionID
                    GROUP BY A.Standard
                    ORDER BY A.Standard";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvReport.DataSource = dt;
                gvReport.DataBind();

                LoadSummaryData();
                ShowReport();
            }
        }

        // ========================================
        // FEE REPORTS
        // ========================================

        protected void btnFeeCollection_Click(object sender, EventArgs e)
        {
            ShowFilters(true);
            lblReportTitle.Text = "Fee Collection Report";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
                    SELECT 
                        A.AdmissionID,
                        A.Name,
                        A.Standard,
                        P.TotalFee,
                        P.DownPayment,
                        P.PaidAmount,
                        P.RemainingAmount,
                        P.PaymentType,
                        FORMAT(P.PaymentDate, 'dd MMM yyyy') AS PaymentDate,
                        CASE 
                            WHEN P.RemainingAmount = 0 THEN 'Completed'
                            WHEN P.RemainingAmount > 0 THEN 'Pending'
                            ELSE 'No Payment'
                        END AS Status
                    FROM Admission A
                    LEFT JOIN Payment P ON A.AdmissionID = P.AdmissionID
                    WHERE P.PaymentDate BETWEEN @StartDate AND @EndDate";

                if (!string.IsNullOrEmpty(ddlPaymentStatus.SelectedValue))
                {
                    if (ddlPaymentStatus.SelectedValue == "Paid")
                        query += " AND P.RemainingAmount = 0";
                    else if (ddlPaymentStatus.SelectedValue == "Pending")
                        query += " AND P.RemainingAmount > 0";
                }

                query += " ORDER BY P.PaymentDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@StartDate", txtStartDate.Text);
                cmd.Parameters.AddWithValue("@EndDate", txtEndDate.Text);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvReport.DataSource = dt;
                gvReport.DataBind();

                LoadSummaryData();
                ShowReport();
            }
        }

        protected void btnPendingFees_Click(object sender, EventArgs e)
        {
            ShowFilters(false);
            lblReportTitle.Text = "Pending Fee Report";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
                    SELECT 
                        A.AdmissionID,
                        A.Name,
                        A.Standard,
                        A.Contact,
                        P.TotalFee,
                        P.PaidAmount,
                        P.RemainingAmount,
                        (SELECT TOP 1 DueDate 
                         FROM Installments I 
                         WHERE I.PaymentID = P.PaymentID AND I.Status = 'Pending' 
                         ORDER BY DueDate) AS NextDueDate,
                        DATEDIFF(day, GETDATE(), 
                            (SELECT TOP 1 DueDate 
                             FROM Installments I 
                             WHERE I.PaymentID = P.PaymentID AND I.Status = 'Pending' 
                             ORDER BY DueDate)) AS DaysRemaining
                    FROM Admission A
                    JOIN Payment P ON A.AdmissionID = P.AdmissionID
                    WHERE P.RemainingAmount > 0
                    ORDER BY P.RemainingAmount DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvReport.DataSource = dt;
                gvReport.DataBind();

                LoadSummaryData();
                ShowReport();
            }
        }

        protected void btnDueInstallments_Click(object sender, EventArgs e)
        {
            ShowFilters(false);
            lblReportTitle.Text = "Due Installments Report";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
                    SELECT 
                        A.AdmissionID,
                        A.Name,
                        A.Standard,
                        A.Contact,
                        I.InstallmentNo,
                        FORMAT(I.DueDate, 'dd MMM yyyy') AS DueDate,
                        I.Amount,
                        I.Status,
                        CASE 
                            WHEN I.DueDate < GETDATE() AND I.Status = 'Pending' THEN 'Overdue'
                            WHEN I.DueDate >= GETDATE() AND I.Status = 'Pending' THEN 'Upcoming'
                            ELSE 'Paid'
                        END AS PaymentStatus,
                        DATEDIFF(day, GETDATE(), I.DueDate) AS DaysUntilDue
                    FROM Installments I
                    JOIN Payment P ON I.PaymentID = P.PaymentID
                    JOIN Admission A ON P.AdmissionID = A.AdmissionID
                    WHERE I.Status = 'Pending'
                    ORDER BY I.DueDate";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvReport.DataSource = dt;
                gvReport.DataBind();

                LoadSummaryData();
                ShowReport();
            }
        }

        // ========================================
        // ENQUIRY REPORTS
        // ========================================

        protected void btnEnquiryReport_Click(object sender, EventArgs e)
        {
            ShowFilters(true);
            lblReportTitle.Text = "Enquiry Report";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
                    SELECT 
                        E.EnquiryID,
                        E.Name,
                        E.Gender,
                        E.Standard,
                        E.Contact,
                        E.Email,
                        E.School,
                        FORMAT(E.EnquiryDate, 'dd MMM yyyy') AS EnquiryDate,
                        CASE 
                            WHEN EXISTS (SELECT 1 FROM Admission WHERE EnquiryID = E.EnquiryID) 
                            THEN 'Converted' 
                            ELSE 'Pending' 
                        END AS Status
                    FROM StudentEnquiry E
                    WHERE E.EnquiryDate BETWEEN @StartDate AND @EndDate
                    ORDER BY E.EnquiryDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@StartDate", txtStartDate.Text);
                cmd.Parameters.AddWithValue("@EndDate", txtEndDate.Text);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvReport.DataSource = dt;
                gvReport.DataBind();

                LoadSummaryData();
                ShowReport();
            }
        }

        protected void btnConversionRate_Click(object sender, EventArgs e)
        {
            ShowFilters(false);
            lblReportTitle.Text = "Enquiry to Admission Conversion Report";

            using (SqlConnection con = new SqlConnection(conStr))
            {
                string query = @"
                    SELECT 
                        ISNULL(E.Standard, 'Not Specified') AS Standard,
                        COUNT(DISTINCT E.EnquiryID) AS TotalEnquiries,
                        COUNT(DISTINCT A.AdmissionID) AS TotalAdmissions,
                        CAST(COUNT(DISTINCT A.AdmissionID) * 100.0 / 
                            NULLIF(COUNT(DISTINCT E.EnquiryID), 0) AS DECIMAL(5,2)) AS ConversionRate
                    FROM StudentEnquiry E
                    LEFT JOIN Admission A ON E.EnquiryID = A.EnquiryID
                    GROUP BY E.Standard
                    ORDER BY ConversionRate DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvReport.DataSource = dt;
                gvReport.DataBind();

                LoadSummaryData();
                ShowReport();
            }
        }

        // ========================================
        // HELPER METHODS
        // ========================================

        void LoadSummaryData()
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                // Total Students
                SqlCommand cmd1 = new SqlCommand("SELECT COUNT(*) FROM Admission", con);
                con.Open();
                lblTotalStudents.Text = cmd1.ExecuteScalar().ToString();
                con.Close();

                // Total Collected
                SqlCommand cmd2 = new SqlCommand(@"
                    SELECT ISNULL(SUM(PaidAmount), 0) FROM Payment", con);
                con.Open();
                decimal totalCollected = Convert.ToDecimal(cmd2.ExecuteScalar());
                lblTotalCollected.Text = "₹ " + totalCollected.ToString("N2");
                con.Close();

                // Pending Amount
                SqlCommand cmd3 = new SqlCommand(@"
                    SELECT ISNULL(SUM(RemainingAmount), 0) FROM Payment", con);
                con.Open();
                decimal pendingAmount = Convert.ToDecimal(cmd3.ExecuteScalar());
                lblPendingAmount.Text = "₹ " + pendingAmount.ToString("N2");
                con.Close();

                // Overdue Count
                SqlCommand cmd4 = new SqlCommand(@"
                    SELECT COUNT(DISTINCT P.AdmissionID)
                    FROM Payment P
                    JOIN Installments I ON P.PaymentID = I.PaymentID
                    WHERE I.Status = 'Pending' AND I.DueDate < GETDATE()", con);
                con.Open();
                lblOverdue.Text = cmd4.ExecuteScalar().ToString();
                con.Close();
            }
        }

        void ShowFilters(bool show)
        {
            pnlFilters.Visible = show;
        }

        void ShowReport()
        {
            pnlReport.Visible = true;
            pnlNoData.Visible = false;
        }

        protected void btnApplyFilters_Click(object sender, EventArgs e)
        {
            // Reload current report with filters
            // This depends on which report was last clicked
        }

        protected void btnResetFilters_Click(object sender, EventArgs e)
        {
            txtStartDate.Text = DateTime.Now.AddMonths(-1).ToString("yyyy-MM-dd");
            txtEndDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            ddlStandard.SelectedIndex = 0;
            ddlPaymentStatus.SelectedIndex = 0;
        }

        // ========================================
        // EXPORT FUNCTIONS
        // ========================================

        protected void btnExportExcel_Click(object sender, EventArgs e)
        {
            DataTable dt = (DataTable)gvReport.DataSource;

            if (dt == null || dt.Rows.Count == 0)
            {
                return;
            }

            // Set EPPlus license context
            ExcelPackage.LicenseContext = LicenseContext.NonCommercial;

            using (ExcelPackage package = new ExcelPackage())
            {
                ExcelWorksheet worksheet = package.Workbook.Worksheets.Add("Report");

                // Add headers
                for (int i = 0; i < dt.Columns.Count; i++)
                {
                    worksheet.Cells[1, i + 1].Value = dt.Columns[i].ColumnName;
                    worksheet.Cells[1, i + 1].Style.Font.Bold = true;
                }

                // Add data
                for (int i = 0; i < dt.Rows.Count; i++)
                {
                    for (int j = 0; j < dt.Columns.Count; j++)
                    {
                        worksheet.Cells[i + 2, j + 1].Value = dt.Rows[i][j].ToString();
                    }
                }

                worksheet.Cells.AutoFitColumns();

                // Download
                Response.Clear();
                Response.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
                Response.AddHeader("content-disposition", "attachment; filename=Report_" + DateTime.Now.ToString("yyyyMMdd_HHmmss") + ".xlsx");
                Response.BinaryWrite(package.GetAsByteArray());
                Response.End();
            }
        }

        protected void btnExportPDF_Click(object sender, EventArgs e)
        {
            // PDF export would require iTextSharp or similar library
            // For now, show a message
            ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                "alert('PDF export feature coming soon! Use Excel export for now.');", true);
        }
    }
}
