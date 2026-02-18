<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StudentDashboard.aspx.cs" Inherits="School.StudentDashboard" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet" />
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body { font-family:'Poppins','Segoe UI',sans-serif; background:linear-gradient(135deg,#667eea 0%,#764ba2 100%); min-height:100vh; padding-bottom:2rem; }

        /* NAVBAR */
        .navbar { background:rgba(255,255,255,0.97); backdrop-filter:blur(12px); display:flex; justify-content:space-between; align-items:center; padding:0.9rem 2.5rem; box-shadow:0 2px 20px rgba(102,126,234,0.12); position:sticky; top:0; z-index:100; }
        .logo { color:#667eea; font-size:1.6rem; font-weight:800; text-decoration:none; display:flex; align-items:center; gap:0.5rem; }
        .menu { display:flex; list-style:none; gap:0.3rem; }
        .menu a { color:#555; text-decoration:none; font-weight:500; font-size:0.9rem; padding:0.5rem 1rem; border-radius:8px; transition:all 0.3s; display:flex; align-items:center; gap:0.4rem; }
        .menu a:hover { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; }
        .menu-btn { display:none; }
        .menu-icon { display:none; font-size:1.6rem; color:#667eea; cursor:pointer; }

        /* LAYOUT */
        .container { max-width:1400px; margin:0 auto; padding:2rem; }
        .layout { display:grid; grid-template-columns:280px 1fr; gap:1.5rem; }

        /* SIDEBAR */
        .sidebar { background:#fff; border-radius:18px; padding:1.5rem; box-shadow:0 8px 30px rgba(0,0,0,0.12); height:fit-content; position:sticky; top:90px; }
        .sidebar-title { font-size:1rem; font-weight:700; color:#333; margin-bottom:1.2rem; display:flex; align-items:center; gap:0.5rem; padding-bottom:0.8rem; border-bottom:2px solid #f0f0f8; }
        .sidebar-title i { color:#667eea; }
        .student-item { padding:0.9rem 1rem; margin-bottom:0.5rem; background:#f8f7ff; border-radius:10px; cursor:pointer; transition:all 0.3s; border-left:3px solid transparent; }
        .student-item:hover { background:#ede9ff; border-left-color:#667eea; transform:translateX(4px); }
        .student-item a { color:#444; text-decoration:none; font-weight:500; font-size:0.88rem; display:flex; align-items:center; gap:0.5rem; }
        .student-item a i { color:#667eea; }

        /* CONTENT */
        .dashboard-content { display:flex; flex-direction:column; gap:1.5rem; }

        /* SECTION CARD */
        .section-card { background:#fff; border-radius:18px; padding:1.8rem; box-shadow:0 8px 30px rgba(0,0,0,0.08); }
        .section-header { display:flex; align-items:center; gap:1rem; margin-bottom:1.5rem; padding-bottom:1rem; border-bottom:2px solid #f0f0f8; }
        .section-icon { width:50px; height:50px; background:linear-gradient(135deg,#667eea,#764ba2); border-radius:12px; display:flex; align-items:center; justify-content:center; flex-shrink:0; }
        .section-icon i { font-size:1.3rem; color:#fff; }
        .section-header h2 { font-size:1.2rem; font-weight:700; color:#1a1a2e; }
        .section-header p { font-size:0.78rem; color:#999; margin-top:0.1rem; }

        /* INFO GRID */
        .info-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(220px,1fr)); gap:1rem; }
        .info-item { background:#f8f7ff; padding:1rem 1.2rem; border-radius:12px; border-left:4px solid #667eea; }
        .info-label { font-size:0.75rem; color:#888; font-weight:600; text-transform:uppercase; letter-spacing:0.5px; margin-bottom:0.4rem; }
        .info-value { font-size:0.95rem; color:#1a1a2e; font-weight:600; }

        /* PAYMENT SUMMARY */
        .payment-summary { display:grid; grid-template-columns:repeat(auto-fit,minmax(180px,1fr)); gap:1rem; margin-bottom:1.5rem; }
        .payment-card { border-radius:16px; padding:1.5rem; text-align:center; color:#fff; position:relative; overflow:hidden; }
        .payment-card::before { content:''; position:absolute; top:-20px; right:-20px; width:80px; height:80px; background:rgba(255,255,255,0.1); border-radius:50%; }
        .payment-card.total   { background:linear-gradient(135deg,#667eea,#764ba2); box-shadow:0 8px 25px rgba(102,126,234,0.35); }
        .payment-card.paid    { background:linear-gradient(135deg,#11998e,#38ef7d); box-shadow:0 8px 25px rgba(17,153,142,0.35); }
        .payment-card.remain  { background:linear-gradient(135deg,#eb3349,#f45c43); box-shadow:0 8px 25px rgba(235,51,73,0.35); }
        .payment-card.due     { background:linear-gradient(135deg,#f7971e,#ffd200); box-shadow:0 8px 25px rgba(247,151,30,0.35); }
        .payment-card h4 { font-size:0.75rem; font-weight:600; opacity:0.85; margin-bottom:0.6rem; text-transform:uppercase; letter-spacing:0.5px; }
        .payment-card .amount { font-size:1.6rem; font-weight:800; line-height:1; }
        .payment-card .amount-sub { font-size:0.75rem; opacity:0.8; margin-top:0.3rem; }

        /* INSTALLMENT TABLE */
        .inst-section h3 { font-size:1rem; font-weight:700; color:#333; margin-bottom:1rem; display:flex; align-items:center; gap:0.5rem; }
        .inst-section h3 i { color:#667eea; }
        .table-wrap { overflow-x:auto; border-radius:12px; box-shadow:0 4px 20px rgba(0,0,0,0.06); }
        .gv-installments { width:100%; border-collapse:collapse; }
        .gv-installments th { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; padding:1rem; font-size:0.82rem; font-weight:600; text-align:left; white-space:nowrap; }
        .gv-installments td { padding:1rem; font-size:0.85rem; color:#444; border-bottom:1px solid #f0f0f5; vertical-align:middle; }
        .gv-installments tr:last-child td { border-bottom:none; }
        .gv-installments tr:hover td { background:#f8f7ff; }

        /* PAY BUTTONS */
        .paybtn { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; border:none; padding:0.55rem 1.3rem; border-radius:8px; cursor:pointer; font-weight:600; font-size:0.8rem; font-family:'Poppins',sans-serif; transition:all 0.3s; box-shadow:0 4px 12px rgba(102,126,234,0.3); }
        .paybtn:hover { transform:translateY(-2px); box-shadow:0 6px 18px rgba(102,126,234,0.45); }
        .paybtn-disabled { background:linear-gradient(135deg,#11998e,#38ef7d); color:#fff; border:none; padding:0.55rem 1.3rem; border-radius:8px; cursor:not-allowed; font-weight:600; font-size:0.8rem; font-family:'Poppins',sans-serif; opacity:0.85; }

        /* EMPTY STATE */
        .empty-state { text-align:center; padding:4rem 2rem; color:#bbb; }
        .empty-state i { font-size:4rem; margin-bottom:1rem; opacity:0.4; display:block; }
        .empty-state p { font-size:1rem; }

        @media(max-width:1100px) { .layout{grid-template-columns:1fr;} .sidebar{position:static;} }
        @media(max-width:768px) {
            .menu{display:none;flex-direction:column;width:100%;background:#fff;position:absolute;top:100%;left:0;padding:1rem;}
            .menu-icon{display:block;}
            .menu-btn:checked ~ .menu{display:flex;}
            .container{padding:1rem;}
            .payment-summary{grid-template-columns:1fr 1fr;}
            .info-grid{grid-template-columns:1fr;}
        }
        @media(max-width:480px) { .payment-summary{grid-template-columns:1fr;} }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav class="navbar">
            <a href="Home.aspx" class="logo"><i class="fas fa-graduation-cap"></i> EduManage</a>
            <input type="checkbox" id="menu-btn" class="menu-btn" style="display:none;" />
            <label for="menu-btn" class="menu-icon"><i class="fas fa-bars"></i></label>
            <ul class="menu">
                <li><a href="Home.aspx"><i class="fas fa-home"></i> Home</a></li>
                <li><a href="Admission.aspx"><i class="fas fa-user-plus"></i> Admissions</a></li>
                <li><a href="Payment.aspx"><i class="fas fa-credit-card"></i> Payments</a></li>
                <li><a href="StudentDashboard.aspx"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
            </ul>
        </nav>

        <div class="container">
            <div class="layout">

                <!-- SIDEBAR -->
                <div class="sidebar">
                    <div class="sidebar-title"><i class="fas fa-users"></i> All Students</div>
                    <asp:HiddenField ID="hfAdmissionID" runat="server" Value="0" />
                    <asp:Repeater ID="rptStudents" runat="server">
                        <ItemTemplate>
                            <div class="student-item">
                                <a href='StudentDashboard.aspx?AdmissionID=<%# Eval("AdmissionID") %>'>
                                    <i class="fas fa-user-circle"></i> <%# Eval("Name") %>
                                </a>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- MAIN CONTENT -->
                <div class="dashboard-content">

                    <!-- NO STUDENT SELECTED -->
                    <asp:Panel ID="pnlNoStudent" runat="server" Visible="true" CssClass="section-card">
                        <div class="empty-state">
                            <i class="fas fa-user-slash"></i>
                            <p>Select a student from the sidebar to view their profile</p>
                        </div>
                    </asp:Panel>

                    <!-- STUDENT DETAILS PANEL (always rendered so buttons work) -->
                    <asp:Panel ID="pnlStudentDetails" runat="server" Visible="true">
                    <div id="divStudentDetails" runat="server" visible="false">

                        <!-- STUDENT INFO -->
                        <div class="section-card">
                            <div class="section-header">
                                <div class="section-icon"><i class="fas fa-user-graduate"></i></div>
                                <div>
                                    <h2>Student Details</h2>
                                    <p>Personal and academic information</p>
                                </div>
                            </div>
                            <div class="info-grid">
                                <div class="info-item">
                                    <div class="info-label">Full Name</div>
                                    <div class="info-value"><asp:Label ID="lblName" runat="server" /></div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Gender</div>
                                    <div class="info-value"><asp:Label ID="lblGender" runat="server" /></div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Contact</div>
                                    <div class="info-value"><asp:Label ID="lblContact" runat="server" /></div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Email</div>
                                    <div class="info-value"><asp:Label ID="lblEmail" runat="server" /></div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Date of Birth</div>
                                    <div class="info-value"><asp:Label ID="lblDOB" runat="server" /></div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">School</div>
                                    <div class="info-value"><asp:Label ID="lblSchool" runat="server" /></div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Standard</div>
                                    <div class="info-value"><asp:Label ID="lblStandard" runat="server" /></div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Subjects</div>
                                    <div class="info-value"><asp:Label ID="lblSubjects" runat="server" /></div>
                                </div>
                            </div>
                        </div>

                        <!-- GUARDIAN INFO -->
                        <div class="section-card">
                            <div class="section-header">
                                <div class="section-icon"><i class="fas fa-user-shield"></i></div>
                                <div>
                                    <h2>Guardian Information</h2>
                                    <p>Parent / Guardian contact details</p>
                                </div>
                            </div>
                            <div class="info-grid">
                                <div class="info-item">
                                    <div class="info-label">Father / Guardian Name</div>
                                    <div class="info-value"><asp:Label ID="lblFatherName" runat="server" /></div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Occupation</div>
                                    <div class="info-value"><asp:Label ID="lblGuardianWork" runat="server" /></div>
                                </div>
                                <div class="info-item">
                                    <div class="info-label">Guardian Mobile</div>
                                    <div class="info-value"><asp:Label ID="lblGuardianMobile" runat="server" /></div>
                                </div>
                            </div>
                        </div>

                        <!-- PAYMENT SECTION -->
                        <div class="section-card">
                            <div class="section-header">
                                <div class="section-icon"><i class="fas fa-wallet"></i></div>
                                <div>
                                    <h2>Payment Details</h2>
                                    <p>Fee summary and installment schedule</p>
                                </div>
                            </div>

                            <div class="payment-summary">
                                <div class="payment-card total">
                                    <h4><i class="fas fa-receipt"></i> Total Fee</h4>
                                    <div class="amount"><asp:Label ID="lblTotal" runat="server" /></div>
                                </div>
                                <div class="payment-card paid">
                                    <h4><i class="fas fa-check-circle"></i> Amount Paid</h4>
                                    <div class="amount"><asp:Label ID="lblPaid" runat="server" /></div>
                                </div>
                                <div class="payment-card remain">
                                    <h4><i class="fas fa-hourglass-half"></i> Remaining</h4>
                                    <div class="amount"><asp:Label ID="lblRemaining" runat="server" /></div>
                                </div>
                                <div class="payment-card due">
                                    <h4><i class="fas fa-calendar-day"></i> Next Due Date</h4>
                                    <div class="amount" style="font-size:1.1rem;"><asp:Label ID="lblNextDue" runat="server" /></div>
                                </div>
                            </div>

                            <div class="inst-section">
                                <h3><i class="fas fa-money-check-alt"></i> Installment Schedule</h3>
                                <div class="table-wrap">
                                    <asp:GridView ID="gvInstallments" runat="server"
                                        CssClass="gv-installments"
                                        AutoGenerateColumns="False"
                                        EnableViewState="true"
                                        GridLines="None"
                                        OnRowCommand="gvInstallments_RowCommand"
                                        OnRowDataBound="gvInstallments_RowDataBound">
                                        <Columns>
                                            <asp:BoundField DataField="InstallmentNo" HeaderText="Installment #" />
                                            <asp:BoundField DataField="DueDate" HeaderText="Due Date" DataFormatString="{0:dd MMM yyyy}" />
                                            <asp:BoundField DataField="Amount" HeaderText="Amount (Rs.)" DataFormatString="{0:N2}" />
                                            <asp:BoundField DataField="Status" HeaderText="Status" />
                                            <asp:TemplateField HeaderText="Action">
                                                <ItemTemplate>
                                                    <asp:Button runat="server"
                                                        ID="btnPay"
                                                        Text="Pay Now"
                                                        CssClass="paybtn"
                                                        CommandName="Pay"
                                                        CommandArgument='<%# Eval("InstallmentID") %>'
                                                        UseSubmitBehavior="false" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>
                        </div>

                    </div>
                    </asp:Panel>

                </div>
            </div>
        </div>
    </form>
</body>
</html>
