<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admission.aspx.cs" Inherits="YourNamespace.Admission" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admission Form</title>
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
        .page-wrapper { padding:2rem; max-width:1100px; margin:0 auto; }
        .page-header { text-align:center; color:#fff; margin-bottom:2rem; }
        .page-header h1 { font-size:2.2rem; font-weight:800; }
        .page-header p { opacity:0.85; margin-top:0.4rem; }

        /* CARD */
        .form-card { background:#fff; border-radius:20px; overflow:hidden; box-shadow:0 20px 60px rgba(0,0,0,0.15); }
        .form-card-header { background:linear-gradient(135deg,#667eea,#764ba2); padding:1.8rem 2rem; display:flex; align-items:center; gap:1rem; }
        .form-card-header i { font-size:2rem; color:#fff; }
        .form-card-header h2 { color:#fff; font-size:1.5rem; font-weight:700; }
        .form-card-header p { color:rgba(255,255,255,0.8); font-size:0.82rem; }
        .form-body { padding:2rem; }

        /* ID SEARCH BAR */
        .search-bar { display:flex; gap:1rem; align-items:center; background:#f5f3ff; border:2px solid #e0d9ff; border-radius:14px; padding:1rem 1.2rem; margin-bottom:1.5rem; }
        .search-bar i { color:#667eea; font-size:1.2rem; flex-shrink:0; }
        .search-bar .input-box { border:none; background:transparent; flex:1; font-size:0.9rem; color:#333; font-family:'Poppins',sans-serif; }
        .search-bar .input-box:focus { outline:none; }
        .search-bar .input-box::placeholder { color:#999; }

        /* FORM GRID */
        .form-grid { display:grid; grid-template-columns:1fr 1fr; gap:1.2rem; }
        .form-group { display:flex; flex-direction:column; gap:0.4rem; }
        .form-group.full { grid-column:1/-1; }
        .form-group label { font-weight:600; font-size:0.82rem; color:#444; display:flex; align-items:center; gap:0.4rem; }
        .form-group label i { color:#667eea; }

        .input-box { width:100%; padding:0.75rem 1rem; border:2px solid #e8e8f0; border-radius:10px; font-size:0.9rem; font-family:'Poppins',sans-serif; transition:all 0.3s; background:#fafafa; color:#333; }
        .input-box:focus { outline:none; border-color:#667eea; background:#fff; box-shadow:0 0 0 4px rgba(102,126,234,0.1); }

        /* BUTTONS */
        .action-bar { display:flex; flex-wrap:wrap; gap:0.8rem; margin-top:1.8rem; }
        .btn { display:inline-flex; align-items:center; gap:0.5rem; padding:0.75rem 1.5rem; border:none; border-radius:10px; font-weight:600; font-size:0.88rem; cursor:pointer; font-family:'Poppins',sans-serif; transition:all 0.3s; box-shadow:0 4px 15px rgba(0,0,0,0.1); }
        .btn:hover { transform:translateY(-2px); }
        .btn-admit  { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; }
        .btn-admit:hover  { box-shadow:0 8px 25px rgba(102,126,234,0.4); }
        .btn-update { background:linear-gradient(135deg,#f7971e,#ffd200); color:#333; }
        .btn-update:hover { box-shadow:0 8px 25px rgba(247,151,30,0.4); }
        .btn-delete { background:linear-gradient(135deg,#eb3349,#f45c43); color:#fff; }
        .btn-delete:hover { box-shadow:0 8px 25px rgba(235,51,73,0.4); }
        .btn-view   { background:linear-gradient(135deg,#11998e,#38ef7d); color:#fff; }
        .btn-view:hover   { box-shadow:0 8px 25px rgba(17,153,142,0.4); }

        /* MESSAGE */
        .msg-box { margin-top:1.2rem; padding:1rem 1.2rem; border-radius:10px; font-weight:600; font-size:0.88rem; }
        .success { background:#e8f5e9; color:#2e7d32; border:1px solid #a5d6a7; }
        .error   { background:#ffebee; color:#c62828; border:1px solid #ef9a9a; }

        /* DIVIDER */
        .divider { border:none; border-top:2px solid #f0f0f8; margin:1.8rem 0; }

        /* GRID TABLE */
        .grid-section { overflow-x:auto; border-radius:12px; box-shadow:0 4px 20px rgba(0,0,0,0.06); }
        .grid-section table { width:100%; border-collapse:collapse; min-width:1000px; }
        .grid-section th { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; padding:1rem 0.8rem; font-size:0.8rem; font-weight:600; text-align:left; white-space:nowrap; }
        .grid-section td { padding:0.85rem 0.8rem; font-size:0.82rem; color:#444; border-bottom:1px solid #f0f0f5; }
        .grid-section tr:last-child td { border-bottom:none; }
        .grid-section tr:hover td { background:#f5f3ff; }
        .grid-section tr:nth-child(even) td { background:#fafafa; }
        .grid-section tr:nth-child(even):hover td { background:#f5f3ff; }
        .grid-section a { color:#667eea; font-weight:600; font-size:0.8rem; }

        @media(max-width:768px) {
            .menu{display:none;flex-direction:column;width:100%;background:#fff;position:absolute;top:100%;left:0;padding:1rem;}
            .menu-icon{display:block;}
            .menu-btn:checked ~ .menu{display:flex;}
            .form-grid{grid-template-columns:1fr;}
            .page-wrapper{padding:1rem;}
            .action-bar{justify-content:center;}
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
            <h1><i class="fas fa-user-check"></i> Student Admission</h1>
            <p>Register, view, update or remove student admissions</p>
        </div>

        <div class="form-card">
            <div class="form-card-header">
                <i class="fas fa-id-card-alt"></i>
                <div>
                    <h2>Admission Form</h2>
                    <p>Fill student details to register admission</p>
                </div>
            </div>
            <div class="form-body">

                <asp:Label ID="lblMessage" runat="server" CssClass="msg-box success"></asp:Label>
                <asp:HiddenField ID="hfEnquiryID" runat="server" />

                <!-- Admission ID Search -->
                <div class="search-bar">
                    <i class="fas fa-search"></i>
                    <asp:TextBox ID="txtAdmissionID" runat="server" CssClass="input-box" placeholder="Enter Admission ID for View / Update / Delete..." />
                </div>

                <div class="form-grid">
                    <div class="form-group">
                        <label><i class="fas fa-user"></i> Full Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="input-box" placeholder="Student full name" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-venus-mars"></i> Gender</label>
                        <asp:TextBox ID="txtGender" runat="server" CssClass="input-box" placeholder="Male / Female" />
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
                        <label><i class="fas fa-school"></i> School / College</label>
                        <asp:TextBox ID="txtSchool" runat="server" CssClass="input-box" placeholder="School name" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-layer-group"></i> Standard / Class</label>
                        <asp:TextBox ID="txtStandard" runat="server" CssClass="input-box" placeholder="e.g. 11th" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-user-tie"></i> Father / Guardian Name</label>
                        <asp:TextBox ID="txtFatherName" runat="server" CssClass="input-box" placeholder="Guardian name" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-mobile-alt"></i> Guardian Mobile</label>
                        <asp:TextBox ID="txtGuardianMobile" runat="server" CssClass="input-box" placeholder="Guardian contact" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-book"></i> Subjects</label>
                        <asp:TextBox ID="txtSubjects" runat="server" CssClass="input-box" placeholder="Physics, Chemistry, Maths..." />
                    </div>
                </div>

                <div class="action-bar">
                    <asp:Button ID="btnAdmit"  runat="server" Text="Admit Student"   CssClass="btn btn-admit"  OnClick="btnAdmit_Click" />
                    <asp:Button ID="btnUpdate" runat="server" Text="Update Student"  CssClass="btn btn-update" OnClick="btnUpdate_Click" />
                    <asp:Button ID="btnDelete" runat="server" Text="Delete Student"  CssClass="btn btn-delete" OnClick="btnDelete_Click" />
                    <asp:Button ID="btnView"   runat="server" Text="View Student"    CssClass="btn btn-view"   OnClick="btnView_Click" />
                </div>

                <hr class="divider" />

                <div class="grid-section">
                    <asp:GridView ID="gvAdmissions" runat="server" CssClass="gv-admission"
                        AutoGenerateColumns="False" DataKeyNames="AdmissionID" GridLines="None"
                        OnSelectedIndexChanged="gvAdmissions_SelectedIndexChanged">
                        <Columns>
                            <asp:BoundField DataField="AdmissionID" HeaderText="ID" />
                            <asp:BoundField DataField="Name" HeaderText="Name" />
                            <asp:BoundField DataField="Gender" HeaderText="Gender" />
                            <asp:BoundField DataField="Contact" HeaderText="Contact" />
                            <asp:BoundField DataField="Email" HeaderText="Email" />
                            <asp:BoundField DataField="DOB" HeaderText="DOB" DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="School" HeaderText="School" />
                            <asp:BoundField DataField="Standard" HeaderText="Standard" />
                            <asp:BoundField DataField="FatherName" HeaderText="Guardian" />
                            <asp:BoundField DataField="GuardianMobile" HeaderText="Mobile" />
                            <asp:BoundField DataField="Subjects" HeaderText="Subjects" />
                            <asp:CommandField ShowSelectButton="True" SelectText="Edit" />
                        </Columns>
                    </asp:GridView>
                </div>

            </div>
        </div>
    </div>
    </form>
</body>
</html>
