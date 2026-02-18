<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Enquiry.aspx.cs" Inherits="YourNamespace.EnquiryForm" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Enquiry</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet" />
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body { font-family:'Poppins','Segoe UI',sans-serif; background:linear-gradient(135deg,#667eea 0%,#764ba2 100%); min-height:100vh; }

        /* NAVBAR */
        .navbar { background:rgba(255,255,255,0.97); backdrop-filter:blur(12px); display:flex; justify-content:space-between; align-items:center; padding:0.9rem 2.5rem; box-shadow:0 2px 20px rgba(102,126,234,0.12); position:sticky; top:0; z-index:100; }
        .logo { color:#667eea; font-size:1.6rem; font-weight:800; text-decoration:none; display:flex; align-items:center; gap:0.5rem; }
        .menu { display:flex; list-style:none; gap:0.3rem; }
        .menu a { color:#555; text-decoration:none; font-weight:500; font-size:0.9rem; padding:0.5rem 1rem; border-radius:8px; transition:all 0.3s ease; display:flex; align-items:center; gap:0.4rem; }
        .menu a:hover { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; }
        .menu-btn { display:none; }
        .menu-icon { display:none; font-size:1.6rem; color:#667eea; cursor:pointer; }

        /* PAGE WRAPPER */
        .page-wrapper { padding:2rem; max-width:1000px; margin:0 auto; }

        /* PAGE HEADER */
        .page-header { text-align:center; color:#fff; margin-bottom:2rem; }
        .page-header h1 { font-size:2.2rem; font-weight:800; }
        .page-header p { opacity:0.85; margin-top:0.4rem; }

        /* FORM CARD */
        .form-card { background:#fff; border-radius:20px; overflow:hidden; box-shadow:0 20px 60px rgba(0,0,0,0.15); }
        .form-card-header {
            background:linear-gradient(135deg,#667eea,#764ba2);
            padding:1.8rem 2rem;
            display:flex; align-items:center; gap:1rem;
        }
        .form-card-header i { font-size:2rem; color:#fff; }
        .form-card-header h2 { color:#fff; font-size:1.5rem; font-weight:700; }
        .form-card-header p { color:rgba(255,255,255,0.8); font-size:0.85rem; margin-top:0.1rem; }
        .form-body { padding:2rem; }

        /* ID FIELD SPECIAL */
        .id-field-wrapper { background:#fff8f0; border:2px solid #ff9800; border-radius:14px; padding:1.2rem 1.5rem; margin-bottom:1.5rem; }
        .id-field-wrapper label { color:#e65100; font-weight:700; font-size:0.85rem; display:block; margin-bottom:0.5rem; }
        .id-hint { color:#e65100; font-size:0.78rem; margin-top:0.4rem; display:flex; align-items:center; gap:0.3rem; }

        /* FORM GRID */
        .form-grid { display:grid; grid-template-columns:1fr 1fr; gap:1.2rem; }
        .form-group { display:flex; flex-direction:column; gap:0.4rem; }
        .form-group.full { grid-column:1/-1; }
        .form-group label { font-weight:600; font-size:0.85rem; color:#444; display:flex; align-items:center; gap:0.4rem; }
        .form-group label i { color:#667eea; font-size:0.9rem; }

        /* INPUTS */
        .input-box {
            width:100%; padding:0.75rem 1rem;
            border:2px solid #e8e8f0; border-radius:10px;
            font-size:0.9rem; font-family:'Poppins',sans-serif;
            transition:all 0.3s ease; background:#fafafa; color:#333;
        }
        .input-box:focus { outline:none; border-color:#667eea; background:#fff; box-shadow:0 0 0 4px rgba(102,126,234,0.1); }
        .enquiry-id-box { border-color:#ff9800 !important; background:#fff8f0; color:#e65100; font-weight:600; }
        .enquiry-id-box:focus { border-color:#e65100 !important; box-shadow:0 0 0 4px rgba(255,152,0,0.1) !important; }
        textarea.input-box { resize:vertical; min-height:80px; }

        /* RADIO */
        .radio-group { display:flex; gap:1.5rem; padding:0.5rem 0; }
        .radio-group label { font-weight:500; color:#555; display:flex; align-items:center; gap:0.4rem; cursor:pointer; }

        /* BUTTONS */
        .action-bar { display:flex; flex-wrap:wrap; gap:0.8rem; margin-top:1.8rem; justify-content:center; }
        .btn {
            display:inline-flex; align-items:center; gap:0.5rem;
            padding:0.75rem 1.6rem; border:none; border-radius:10px;
            font-weight:600; font-size:0.88rem; cursor:pointer;
            font-family:'Poppins',sans-serif;
            transition:all 0.3s ease; box-shadow:0 4px 15px rgba(0,0,0,0.1);
        }
        .btn:hover { transform:translateY(-2px); }
        .btn-primary { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; }
        .btn-primary:hover { box-shadow:0 8px 25px rgba(102,126,234,0.4); }
        .btn-view { background:linear-gradient(135deg,#11998e,#38ef7d); color:#fff; }
        .btn-view:hover { box-shadow:0 8px 25px rgba(17,153,142,0.4); }
        .btn-update { background:linear-gradient(135deg,#f7971e,#ffd200); color:#333; }
        .btn-update:hover { box-shadow:0 8px 25px rgba(247,151,30,0.4); }
        .btn-delete { background:linear-gradient(135deg,#eb3349,#f45c43); color:#fff; }
        .btn-delete:hover { box-shadow:0 8px 25px rgba(235,51,73,0.4); }
        .btn-load { background:linear-gradient(135deg,#4776e6,#8e54e9); color:#fff; }
        .btn-load:hover { box-shadow:0 8px 25px rgba(71,118,230,0.4); }

        /* MESSAGE */
        .msg-box { margin-top:1.2rem; padding:1rem 1.2rem; border-radius:10px; font-weight:600; text-align:center; font-size:0.9rem; }

        /* GRID TABLE */
        .grid-section { margin-top:1.5rem; overflow-x:auto; border-radius:14px; box-shadow:0 4px 20px rgba(0,0,0,0.06); }
        .grid-section table { width:100%; border-collapse:collapse; min-width:900px; }
        .grid-section th { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; padding:1rem 0.8rem; font-size:0.82rem; font-weight:600; white-space:nowrap; text-align:left; }
        .grid-section td { padding:0.85rem 0.8rem; font-size:0.82rem; color:#444; border-bottom:1px solid #f0f0f5; }
        .grid-section tr:last-child td { border-bottom:none; }
        .grid-section tr:hover td { background:#f5f3ff; }
        .grid-section tr:nth-child(even) td { background:#fafafa; }
        .grid-section tr:nth-child(even):hover td { background:#f5f3ff; }

        @media(max-width:768px) {
            .menu{display:none;flex-direction:column;width:100%;background:#fff;position:absolute;top:100%;left:0;padding:1rem;}
            .menu-icon{display:block;}
            .menu-btn:checked ~ .menu{display:flex;}
            .form-grid{grid-template-columns:1fr;}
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
            <li><a href="login.aspx"><i class="fas fa-chalkboard"></i> Add Lecture</a></li>
            <li><a href="Enquiry.aspx"><i class="fas fa-envelope"></i> Enquiry</a></li>
            <li><a href="FollowUp.aspx"><i class="fas fa-phone"></i> Follow Up</a></li>
            <li><a href="Admission.aspx"><i class="fas fa-user-check"></i> Admission</a></li>
        </ul>
    </nav>

    <form id="form1" runat="server">
    <div class="page-wrapper">
        <div class="page-header">
            <h1><i class="fas fa-envelope-open-text"></i> Student Enquiry</h1>
            <p>Register a new enquiry or manage existing records</p>
        </div>

        <div class="form-card">
            <div class="form-card-header">
                <i class="fas fa-clipboard-list"></i>
                <div>
                    <h2>Enquiry Form</h2>
                    <p>Fill in student details below</p>
                </div>
            </div>
            <div class="form-body">

                <!-- ID Field -->
                <div class="id-field-wrapper">
                    <label><i class="fas fa-exclamation-triangle"></i> &nbsp;Enquiry ID — Required only for View / Update / Delete</label>
                    <asp:TextBox ID="txtEnquiryID" runat="server" CssClass="input-box enquiry-id-box" placeholder="Enter Enquiry ID..." />
                    <div class="id-hint"><i class="fas fa-info-circle"></i> Leave blank when submitting a new enquiry</div>
                </div>

                <div class="form-grid">
                    <div class="form-group">
                        <label><i class="fas fa-user"></i> Full Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="input-box" placeholder="Student full name" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-venus-mars"></i> Gender</label>
                        <asp:RadioButtonList ID="rblGender" runat="server" RepeatDirection="Horizontal" CssClass="radio-group">
                            <asp:ListItem>Male</asp:ListItem>
                            <asp:ListItem>Female</asp:ListItem>
                        </asp:RadioButtonList>
                    </div>
                    <div class="form-group full">
                        <label><i class="fas fa-map-marker-alt"></i> Address</label>
                        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" CssClass="input-box" placeholder="Full address" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-phone"></i> Contact Number</label>
                        <asp:TextBox ID="txtContact" runat="server" CssClass="input-box" placeholder="10-digit mobile" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-envelope"></i> Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box" placeholder="email@example.com" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-calendar"></i> Date of Birth</label>
                        <asp:TextBox ID="txtDOB" runat="server" TextMode="Date" CssClass="input-box" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-school"></i> School Name</label>
                        <asp:TextBox ID="txtSchool" runat="server" CssClass="input-box" placeholder="School / College name" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-layer-group"></i> Standard / Class</label>
                        <asp:TextBox ID="txtStandard" runat="server" CssClass="input-box" placeholder="e.g. 11th, 12th" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-users"></i> Sibling</label>
                        <asp:TextBox ID="txtSibling" runat="server" CssClass="input-box" placeholder="Sibling name (if any)" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-user-tie"></i> Father / Guardian Name</label>
                        <asp:TextBox ID="txtFatherName" runat="server" CssClass="input-box" placeholder="Guardian full name" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-mobile-alt"></i> Guardian Mobile</label>
                        <asp:TextBox ID="txtGuardianMobile" runat="server" CssClass="input-box" placeholder="Guardian contact number" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-briefcase"></i> Occupation</label>
                        <asp:TextBox ID="txtOccupation" runat="server" CssClass="input-box" placeholder="Guardian occupation" />
                    </div>
                    <div class="form-group full">
                        <label><i class="fas fa-comment-dots"></i> Enquiry Details</label>
                        <asp:TextBox ID="txtEnquiry" runat="server" TextMode="MultiLine" CssClass="input-box" placeholder="What is the student enquiring about?" />
                    </div>
                </div>

                <div class="action-bar">
                    <asp:Button ID="btnSubmit" runat="server" Text="Submit Enquiry" CssClass="btn btn-primary" OnClick="btnSubmit_Click" />
                    <asp:Button ID="btnView"   runat="server" Text="View"           CssClass="btn btn-view"    OnClick="btnView_Click" />
                    <asp:Button ID="btnUpdate" runat="server" Text="Update"         CssClass="btn btn-update"  OnClick="btnUpdate_Click" />
                    <asp:Button ID="btnDelete" runat="server" Text="Delete"         CssClass="btn btn-delete"  OnClick="btnDelete_Click" />
                    <asp:Button ID="btnLoadAll" runat="server" Text="Load All"      CssClass="btn btn-load"    OnClick="btnLoadAll_Click" />
                </div>

                <asp:Label ID="lblMessage" runat="server" CssClass="msg-box" />

                <div class="grid-section">
                    <asp:GridView ID="gvEnquiries" runat="server" AutoGenerateColumns="False" HeaderStyle-HorizontalAlign="Left">
                        <Columns>
                            <asp:BoundField DataField="EnquiryID" HeaderText="ID" />
                            <asp:BoundField DataField="Name" HeaderText="Name" />
                            <asp:BoundField DataField="Gender" HeaderText="Gender" />
                            <asp:BoundField DataField="Address" HeaderText="Address" />
                            <asp:BoundField DataField="Contact" HeaderText="Contact" />
                            <asp:BoundField DataField="Email" HeaderText="Email" />
                            <asp:BoundField DataField="DOB" HeaderText="DOB" DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="School" HeaderText="School" />
                            <asp:BoundField DataField="Standard" HeaderText="Standard" />
                            <asp:BoundField DataField="Sibling" HeaderText="Sibling" />
                            <asp:BoundField DataField="FatherName" HeaderText="Father" />
                            <asp:BoundField DataField="GuardianMobile" HeaderText="Guardian Mobile" />
                            <asp:BoundField DataField="Occupation" HeaderText="Occupation" />
                            <asp:BoundField DataField="EnquiryDetails" HeaderText="Details" />
                        </Columns>
                    </asp:GridView>
                </div>

            </div>
        </div>
    </div>
    </form>
</body>
</html>
