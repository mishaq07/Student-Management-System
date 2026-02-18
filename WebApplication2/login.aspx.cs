using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication2
{
    public partial class AddLecture : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtDate.Text = DateTime.Now.ToString("dd-MM-yyyy");
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(txtId.Text))
                {
                    lblMessage.Text = "Please enter ID.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    return;
                }

                DateTime lectureDate = DateTime.ParseExact(txtDate.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture);
                DateTime inTime = DateTime.ParseExact(txtInTime.Text, "HH:mm", CultureInfo.InvariantCulture);
                DateTime outTime = DateTime.ParseExact(txtOutTime.Text, "HH:mm", CultureInfo.InvariantCulture);

                DateTime inDateTime = lectureDate.Date + inTime.TimeOfDay;
                DateTime outDateTime = lectureDate.Date + outTime.TimeOfDay;

                using (SqlConnection con = new SqlConnection(
                    "Data Source=DESKTOP-EQ443B1;Initial Catalog=Management;Persist Security Info=True;User ID=sa;Password=admin123;TrustServerCertificate=True"))
                {
                    string query = @"INSERT INTO AddLecture
                            (Id, Batch, lectdate, InTime, OutTime, FacultyName, Subject, Topic)
                            VALUES
                            (@Id, @Batch, @lectdate, @InTime, @OutTime, @FacultyName, @Subject, @Topic)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(txtId.Text));
                        cmd.Parameters.AddWithValue("@Batch", ddlBatch.SelectedItem.Text);
                        cmd.Parameters.AddWithValue("@lectdate", lectureDate);
                        cmd.Parameters.AddWithValue("@InTime", inDateTime);
                        cmd.Parameters.AddWithValue("@OutTime", outDateTime);
                        cmd.Parameters.AddWithValue("@FacultyName", txtFaculty.Text);
                        cmd.Parameters.AddWithValue("@Subject", txtSubject.Text);
                        cmd.Parameters.AddWithValue("@Topic", txtTopic.Text);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMessage.Text = "Lecture inserted successfully!";
                lblMessage.ForeColor = System.Drawing.Color.Green;
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        //protected void Button2_Click(object sender, EventArgs e)
        //{
        //    using (SqlConnection con = new SqlConnection(
        //        "Data Source=DESKTOP-EQ443B1;Initial Catalog=Management;Persist Security Info=True;User ID=sa;Password=admin123;TrustServerCertificate=True"))
        //    {
        //        SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM AddLecture", con);
        //        DataTable dt = new DataTable();
        //        da.Fill(dt);

        //        GridView1.DataSource = dt;
        //        GridView1.DataBind();
        //    }
        //}

        protected void Button2_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(
                "Data Source=DESKTOP-EQ443B1;Initial Catalog=Management;Persist Security Info=True;User ID=sa;Password=admin123;TrustServerCertificate=True"))
            {
                string query = "SELECT * FROM AddLecture"; // default query
                SqlCommand cmd = new SqlCommand();
                cmd.Connection = con;

                // If txtId has value, filter by ID
                if (!string.IsNullOrWhiteSpace(txtId.Text))
                {
                    int lectureId;
                    if (!int.TryParse(txtId.Text, out lectureId))
                    {
                        lblMessage.Text = "Invalid ID. Please enter a numeric value.";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        return;
                    }

                    query += " WHERE Id = @Id";
                    cmd.Parameters.AddWithValue("@Id", lectureId);
                }

                cmd.CommandText = query;

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                    lblMessage.Text = "";
                }
                else
                {
                    GridView1.DataSource = null;
                    GridView1.DataBind();
                    lblMessage.Text = "No lecture found.";
                    lblMessage.ForeColor = System.Drawing.Color.Blue;
                }
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtId.Text))
            {
                lblMessage.Text = "Please enter ID to delete.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            using (SqlConnection con = new SqlConnection(
                "Data Source=DESKTOP-EQ443B1;Initial Catalog=Management;Persist Security Info=True;User ID=sa;Password=admin123;TrustServerCertificate=True"))
            {
                string query = "DELETE FROM AddLecture WHERE Id = @Id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(txtId.Text));

                con.Open();
                int rows = cmd.ExecuteNonQuery();

                lblMessage.Text = rows > 0
                    ? "Lecture deleted successfully!"
                    : "No record found with this ID.";

                lblMessage.ForeColor = rows > 0
                    ? System.Drawing.Color.Green
                    : System.Drawing.Color.Blue;
            }
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtId.Text))
            {
                lblMessage.Text = "Please enter the Lecture ID to update.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            int lectureId;
            if (!int.TryParse(txtId.Text, out lectureId))
            {
                lblMessage.Text = "Invalid ID. Please enter a numeric value.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            try
            {
                string connectionString = "Data Source=DESKTOP-EQ443B1;Initial Catalog=Management;Persist Security Info=True;User ID=sa;Password=admin123;TrustServerCertificate=True";

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    // Build dynamic SQL for partial update
                    string query = "UPDATE AddLecture SET ";
                    List<string> updates = new List<string>();
                    SqlCommand cmd = new SqlCommand();
                    cmd.Connection = con;

                    if (!string.IsNullOrWhiteSpace(ddlBatch.SelectedItem.Text) && ddlBatch.SelectedItem.Text != "Select Batch")
                    {
                        updates.Add("Batch=@Batch");
                        cmd.Parameters.AddWithValue("@Batch", ddlBatch.SelectedItem.Text);
                    }
                    if (!string.IsNullOrWhiteSpace(txtDate.Text))
                    {
                        DateTime lectureDate = DateTime.ParseExact(txtDate.Text, "dd-MM-yyyy", CultureInfo.InvariantCulture);
                        updates.Add("lectdate=@lectdate");
                        cmd.Parameters.AddWithValue("@lectdate", lectureDate);
                    }
                    if (!string.IsNullOrWhiteSpace(txtInTime.Text))
                    {
                        DateTime inTime = DateTime.ParseExact(txtInTime.Text, "HH:mm:ss", CultureInfo.InvariantCulture);
                        updates.Add("InTime=@InTime");
                        cmd.Parameters.AddWithValue("@InTime", inTime);
                    }
                    if (!string.IsNullOrWhiteSpace(txtOutTime.Text))
                    {
                        DateTime outTime = DateTime.ParseExact(txtOutTime.Text, "HH:mm:ss", CultureInfo.InvariantCulture);
                        updates.Add("OutTime=@OutTime");
                        cmd.Parameters.AddWithValue("@OutTime", outTime);
                    }
                    if (!string.IsNullOrWhiteSpace(txtFaculty.Text))
                    {
                        updates.Add("FacultyName=@FacultyName");
                        cmd.Parameters.AddWithValue("@FacultyName", txtFaculty.Text);
                    }
                    if (!string.IsNullOrWhiteSpace(txtSubject.Text))
                    {
                        updates.Add("Subject=@Subject");
                        cmd.Parameters.AddWithValue("@Subject", txtSubject.Text);
                    }
                    if (!string.IsNullOrWhiteSpace(txtTopic.Text))
                    {
                        updates.Add("Topic=@Topic");
                        cmd.Parameters.AddWithValue("@Topic", txtTopic.Text);
                    }

                    if (updates.Count == 0)
                    {
                        lblMessage.Text = "Please enter at least one field to update.";
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        return;
                    }

                    query += string.Join(", ", updates);
                    query += " WHERE Id=@Id";
                    cmd.CommandText = query;
                    cmd.Parameters.AddWithValue("@Id", lectureId);

                    int rows = cmd.ExecuteNonQuery();
                    if (rows > 0)
                    {
                        lblMessage.Text = "Lecture updated successfully!";
                        lblMessage.ForeColor = System.Drawing.Color.Green;
                    }
                    else
                    {
                        lblMessage.Text = "No lecture found with this ID.";
                        lblMessage.ForeColor = System.Drawing.Color.Blue;
                    }
                }
            }
            catch (FormatException)
            {
                lblMessage.Text = "Date or Time format is incorrect. Please use dd-MM-yyyy for date and HH:mm:ss for time.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }



    }
}
