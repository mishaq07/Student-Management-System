<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="YourNamespace.Payment" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Payment</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet" />
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body { font-family:'Poppins','Segoe UI',sans-serif; background:linear-gradient(135deg,#667eea 0%,#764ba2 100%); min-height:100vh; }

        /* NAVBAR */
        .navbar { background:rgba(255,255,255,0.97); backdrop-filter:blur(12px); display:flex; justify-content:space-between; align-items:center; padding:0.9rem 2.5rem; box-shadow:0 2px 20px rgba(102,126,234,0.12); position:sticky; top:0; z-index:100; }
        .logo { color:#667eea; font-size:1.6rem; font-weight:800; text-decoration:none; display:flex; align-items:center; gap:0.5rem; }
        .menu { display:flex; list-style:none; gap:0.3rem; }
        .menu a { color:#555; text-decoration:none; font-weight:500; font-size:0.9rem; padding:0.5rem 1rem; border-radius:8px; transition:all 0.3s; display:flex; align-items:center; gap:0.4rem; }
        .menu a:hover { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; }
        .menu-btn { display:none; }
        .menu-icon { display:none; font-size:1.6rem; color:#667eea; cursor:pointer; }

        /* PAGE */
        .page-wrapper { padding:2rem; max-width:850px; margin:0 auto; }
        .page-header { text-align:center; color:#fff; margin-bottom:2rem; }
        .page-header h1 { font-size:2.2rem; font-weight:800; }
        .page-header p { opacity:0.85; margin-top:0.4rem; }

        /* CARD */
        .pay-card { background:#fff; border-radius:20px; overflow:hidden; box-shadow:0 20px 60px rgba(0,0,0,0.15); }
        .pay-card-header { background:linear-gradient(135deg,#667eea,#764ba2); padding:1.8rem 2rem; display:flex; align-items:center; gap:1rem; }
        .pay-card-header i { font-size:2rem; color:#fff; }
        .pay-card-header h2 { color:#fff; font-size:1.5rem; font-weight:700; }
        .pay-card-header p { color:rgba(255,255,255,0.8); font-size:0.82rem; }
        .pay-body { padding:2rem; }

        /* SECTION LABEL */
        .section-label { font-size:0.78rem; font-weight:700; color:#667eea; letter-spacing:1px; text-transform:uppercase; margin-bottom:0.8rem; display:flex; align-items:center; gap:0.4rem; }
        .divider { border:none; border-top:2px solid #f0f0f8; margin:1.5rem 0; }

        /* COURSE CHECKBOXES */
        .course-grid { display:grid; grid-template-columns:1fr 1fr; gap:1rem; margin-bottom:0.5rem; }
        .course-option { display:flex; align-items:center; gap:0.8rem; background:#f5f3ff; border:2px solid #e0d9ff; border-radius:12px; padding:1rem 1.2rem; cursor:pointer; transition:all 0.3s; }
        .course-option:has(input:checked) { background:linear-gradient(135deg,rgba(102,126,234,0.1),rgba(118,75,162,0.1)); border-color:#667eea; }
        .course-option input[type=checkbox] { width:18px; height:18px; accent-color:#667eea; cursor:pointer; }
        .course-option .course-info { flex:1; }
        .course-option .course-name { font-weight:700; color:#333; font-size:0.95rem; }
        .course-option .course-fee { color:#667eea; font-weight:600; font-size:0.85rem; }

        /* TOTAL FEE DISPLAY */
        .total-display { background:linear-gradient(135deg,#667eea,#764ba2); border-radius:12px; padding:1rem 1.5rem; display:flex; align-items:center; justify-content:space-between; margin:1rem 0; }
        .total-display .label { color:rgba(255,255,255,0.8); font-size:0.85rem; font-weight:500; }
        .total-display .amount-val { color:#fff; font-size:1.5rem; font-weight:800; }

        /* FORM FIELD */
        .form-group { margin-bottom:1.2rem; }
        .form-group label { font-weight:600; font-size:0.82rem; color:#444; display:block; margin-bottom:0.4rem; }
        .input-box { width:100%; padding:0.75rem 1rem; border:2px solid #e8e8f0; border-radius:10px; font-size:0.9rem; font-family:'Poppins',sans-serif; transition:all 0.3s; background:#fafafa; color:#333; }
        .input-box:focus { outline:none; border-color:#667eea; background:#fff; box-shadow:0 0 0 4px rgba(102,126,234,0.1); }

        /* INSTALLMENT PANEL */
        .installment-panel { background:#f8f7ff; border:2px solid #e0d9ff; border-radius:14px; padding:1.5rem; margin-top:0.5rem; }
        .form-grid-2 { display:grid; grid-template-columns:1fr 1fr; gap:1rem; }

        /* BUTTONS */
        .btn { display:inline-flex; align-items:center; gap:0.5rem; padding:0.8rem 1.8rem; border:none; border-radius:10px; font-weight:700; font-size:0.9rem; cursor:pointer; font-family:'Poppins',sans-serif; transition:all 0.3s; box-shadow:0 4px 15px rgba(0,0,0,0.1); }
        .btn:hover { transform:translateY(-2px); }
        .btn-generate { background:linear-gradient(135deg,#11998e,#38ef7d); color:#fff; }
        .btn-generate:hover { box-shadow:0 8px 25px rgba(17,153,142,0.4); }
        .btn-save    { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; width:100%; justify-content:center; margin-top:1.5rem; padding:1rem; font-size:1rem; }
        .btn-save:hover { box-shadow:0 8px 25px rgba(102,126,234,0.4); }

        /* INSTALLMENT TABLE */
        .inst-table-wrap { margin-top:1rem; border-radius:10px; overflow:hidden; box-shadow:0 4px 15px rgba(0,0,0,0.06); }
        .inst-table { width:100%; border-collapse:collapse; }
        .inst-table th { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; padding:0.85rem 1rem; font-size:0.82rem; font-weight:600; text-align:left; }
        .inst-table td { padding:0.85rem 1rem; font-size:0.85rem; color:#444; border-bottom:1px solid #f0f0f5; background:#fff; }
        .inst-table tr:last-child td { border-bottom:none; }
        .inst-table tr:hover td { background:#f5f3ff; }

        /* MESSAGE */
        .msg-box { margin-top:1rem; padding:1rem 1.2rem; border-radius:10px; font-weight:600; font-size:0.9rem; text-align:center; background:#e8f5e9; color:#2e7d32; border:1px solid #a5d6a7; }

        @media(max-width:768px) {
            .menu{display:none;flex-direction:column;width:100%;background:#fff;position:absolute;top:100%;left:0;padding:1rem;}
            .menu-icon{display:block;}
            .menu-btn:checked ~ .menu{display:flex;}
            .course-grid{grid-template-columns:1fr;}
            .form-grid-2{grid-template-columns:1fr;}
            .page-wrapper{padding:1rem;}
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="Home.aspx" class="logo"><i class="fas fa-graduation-cap"></i> EduManage</a>
        <input type="checkbox" id="menu-btn" class="menu-btn" style="display:none;" />
        <label for="menu-btn" class="menu-icon"><i class="fas fa-bars"></i></label>
        <ul class="menu">
            <li><a href="Home.aspx"><i class="fas fa-home"></i> Home</a></li>
            <li><a href="Enquiry.aspx"><i class="fas fa-envelope"></i> Enquiry</a></li>
            <li><a href="FollowUp.aspx"><i class="fas fa-phone"></i> Follow Up</a></li>
            <li><a href="Admission.aspx"><i class="fas fa-user-check"></i> Admission</a></li>
            <li><a href="StudentDashboard.aspx"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
        </ul>
    </nav>

    <form runat="server">
    <div class="page-wrapper">
        <div class="page-header">
            <h1><i class="fas fa-credit-card"></i> Student Payment</h1>
            <p>Configure course fees and payment plan for the student</p>
        </div>

        <div class="pay-card">
            <div class="pay-card-header">
                <i class="fas fa-file-invoice-dollar"></i>
                <div>
                    <h2>Payment Setup</h2>
                    <p>Select course, payment type and generate installment plan</p>
                </div>
            </div>
            <div class="pay-body">

                <!-- COURSE SELECTION -->
                <div class="section-label"><i class="fas fa-book-open"></i> Select Course</div>
                <div class="course-grid">
                    <label class="course-option">
                        <asp:CheckBox ID="chk11" runat="server" AutoPostBack="true" OnCheckedChanged="Course_CheckedChanged" />
                        <div class="course-info">
                            <div class="course-name">11th Standard</div>
                            <div class="course-fee">Rs. 50,000 / year</div>
                        </div>
                    </label>
                    <label class="course-option">
                        <asp:CheckBox ID="chk12" runat="server" AutoPostBack="true" OnCheckedChanged="Course_CheckedChanged" />
                        <div class="course-info">
                            <div class="course-name">12th Standard</div>
                            <div class="course-fee">Rs. 60,000 / year</div>
                        </div>
                    </label>
                </div>

                <!-- TOTAL FEE -->
                <div class="total-display">
                    <span class="label"><i class="fas fa-receipt"></i> &nbsp;Total Fee Amount</span>
                    <div>
                        <span style="color:rgba(255,255,255,0.7);font-size:0.8rem;">Rs. </span>
                        <asp:TextBox ID="txtTotalAmount" runat="server" CssClass="amount-val" ReadOnly="true"
                            style="background:transparent;border:none;color:#fff;font-size:1.5rem;font-weight:800;width:120px;text-align:right;font-family:'Poppins',sans-serif;" />
                    </div>
                </div>

                <hr class="divider" />

                <!-- PAYMENT TYPE -->
                <div class="section-label"><i class="fas fa-wallet"></i> Payment Type</div>
                <div class="form-group">
                    <asp:DropDownList ID="ddlPaymentType" runat="server" CssClass="input-box"
                        AutoPostBack="true" OnSelectedIndexChanged="ddlPaymentType_SelectedIndexChanged">
                        <asp:ListItem Text="-- Select Payment Type --" Value="" />
                        <asp:ListItem Text="Lump Sum (Full Payment)" Value="LumpSum" />
                        <asp:ListItem Text="Installment Plan" Value="Installment" />
                    </asp:DropDownList>
                </div>

                <!-- INSTALLMENT PANEL -->
                <asp:Panel ID="pnlInstallment" runat="server" Visible="false" CssClass="installment-panel">
                    <div class="section-label" style="margin-bottom:1rem;"><i class="fas fa-calendar-alt"></i> Installment Details</div>
                    <div class="form-grid-2">
                        <div class="form-group">
                            <label><i class="fas fa-hand-holding-usd" style="color:#667eea;"></i> Down Payment (Rs.)</label>
                            <asp:TextBox ID="txtDownPayment" runat="server" CssClass="input-box" placeholder="Enter down payment amount" />
                        </div>
                        <div class="form-group">
                            <label><i class="fas fa-list-ol" style="color:#667eea;"></i> Number of Installments</label>
                            <asp:TextBox ID="txtInstallments" runat="server" CssClass="input-box" placeholder="e.g. 4" />
                        </div>
                        <div class="form-group">
                            <label><i class="fas fa-calendar" style="color:#667eea;"></i> First Installment Date</label>
                            <asp:TextBox ID="txtFirstDate" runat="server" TextMode="Date" CssClass="input-box" />
                        </div>
                        <div class="form-group" style="display:flex;align-items:flex-end;">
                            <asp:Button ID="btnGenerate" runat="server" Text="Generate Plan" CssClass="btn btn-generate" OnClick="btnGenerate_Click" style="width:100%;" />
                        </div>
                    </div>

                    <div class="inst-table-wrap">
                        <asp:GridView ID="gvInstallments" runat="server" CssClass="inst-table" AutoGenerateColumns="false" GridLines="None">
                            <Columns>
                                <asp:BoundField HeaderText="Installment #" DataField="No" />
                                <asp:BoundField HeaderText="Due Date" DataField="Date" />
                                <asp:BoundField HeaderText="Amount (Rs.)" DataField="Amount" />
                            </Columns>
                        </asp:GridView>
                    </div>
                </asp:Panel>

                <!-- SAVE BUTTON -->
                <asp:Button ID="btnPay" runat="server" Text="Save Payment Record" CssClass="btn btn-save" OnClick="btnPay_Click" />

                <asp:Label ID="lblMessage" runat="server" CssClass="msg-box" />

            </div>
        </div>
    </div>
    </form>
</body>
</html>
