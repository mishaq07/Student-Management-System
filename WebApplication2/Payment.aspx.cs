using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace YourNamespace
{
    public partial class Payment : Page
    {
        string connStr =
@"Data Source=DESKTOP-EQ443B1;
Initial Catalog=EnquiryDB;
User ID=sa;
Password=admin123;
TrustServerCertificate=True";

        int admissionID;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["AdmissionID"] != null)
                admissionID = Convert.ToInt32(Request.QueryString["AdmissionID"]);
            else
                lblMessage.Text = "Admission ID Missing!";
        }

        // COURSE SELECTION
        protected void Course_CheckedChanged(object sender, EventArgs e)
        {
            decimal total = 0;

            if (chk11.Checked) total += 50000;
            if (chk12.Checked) total += 60000;

            txtTotalAmount.Text = total.ToString();
        }

        // SHOW INSTALLMENT PANEL
        protected void ddlPaymentType_SelectedIndexChanged(object sender, EventArgs e)
        {
            pnlInstallment.Visible =
                ddlPaymentType.SelectedValue == "Installment";
        }

        // GENERATE INSTALLMENT GRID
        protected void btnGenerate_Click(object sender, EventArgs e)
        {
            decimal totalFee = Convert.ToDecimal(txtTotalAmount.Text);
            decimal downPayment = Convert.ToDecimal(txtDownPayment.Text);
            int count = Convert.ToInt32(txtInstallments.Text);
            DateTime firstDate = Convert.ToDateTime(txtFirstDate.Text);

            decimal remaining = totalFee - downPayment;
            decimal installmentAmount = remaining / count;

            DataTable dt = new DataTable();
            dt.Columns.Add("No");
            dt.Columns.Add("Date");
            dt.Columns.Add("Amount");

            for (int i = 1; i <= count; i++)
            {
                DateTime dueDate =
                    firstDate.AddDays(30 * (i - 1));

                dt.Rows.Add(
                    i,
                    dueDate.ToShortDateString(),
                    installmentAmount.ToString("0.00")
                );
            }

            ViewState["InstallmentTable"] = dt;

            gvInstallments.DataSource = dt;
            gvInstallments.DataBind();
        }

        // SAVE PAYMENT
        protected void btnPay_Click(object sender, EventArgs e)
        {
            decimal totalFee = Convert.ToDecimal(txtTotalAmount.Text);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                if (ddlPaymentType.SelectedValue == "LumpSum")
                {
                    SqlCommand cmd = new SqlCommand(
@"INSERT INTO Payment
(AdmissionID,TotalFee,DownPayment,PaymentType,PaidAmount,RemainingAmount)
VALUES(@AID,@TF,0,'LumpSum',@TF,0)", con);

                    cmd.Parameters.AddWithValue("@AID", admissionID);
                    cmd.Parameters.AddWithValue("@TF", totalFee);

                    cmd.ExecuteNonQuery();

                    lblMessage.Text = "Lump Sum Payment Saved!";
                }

                else if (ddlPaymentType.SelectedValue == "Installment")
                {
                    decimal downPayment =
                        Convert.ToDecimal(txtDownPayment.Text);

                    decimal remaining = totalFee - downPayment;

                    SqlCommand cmd = new SqlCommand(
@"INSERT INTO Payment
(AdmissionID,TotalFee,DownPayment,PaymentType,PaidAmount,RemainingAmount)
VALUES(@AID,@TF,@DP,'Installment',@DP,@REM);
SELECT SCOPE_IDENTITY();", con);

                    cmd.Parameters.AddWithValue("@AID", admissionID);
                    cmd.Parameters.AddWithValue("@TF", totalFee);
                    cmd.Parameters.AddWithValue("@DP", downPayment);
                    cmd.Parameters.AddWithValue("@REM", remaining);

                    int paymentID =
                        Convert.ToInt32(cmd.ExecuteScalar());

                    DataTable dt =
                        (DataTable)ViewState["InstallmentTable"];

                    foreach (DataRow row in dt.Rows)
                    {
                        SqlCommand inst = new SqlCommand(
@"INSERT INTO Installments
(PaymentID,InstallmentNo,DueDate,Amount)
VALUES(@PID,@No,@Date,@Amt)", con);

                        inst.Parameters.AddWithValue("@PID", paymentID);
                        inst.Parameters.AddWithValue("@No", row["No"]);
                        inst.Parameters.AddWithValue("@Date",
                            Convert.ToDateTime(row["Date"]));
                        inst.Parameters.AddWithValue("@Amt",
                            Convert.ToDecimal(row["Amount"]));

                        inst.ExecuteNonQuery();
                    }

                    lblMessage.Text =
                        "Installment Payment Saved Successfully!";
                }
            }
        }
    }
}
