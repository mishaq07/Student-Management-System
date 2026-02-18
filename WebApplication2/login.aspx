<%@ Page Language="C#" AutoEventWireup="true" Inherits="WebApplication2.AddLecture" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Lecture</title>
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
        .page-wrapper { padding:2rem; max-width:750px; margin:0 auto; }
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

        /* FORM */
        .form-group { margin-bottom:1.3rem; }
        .form-group label { font-weight:600; font-size:0.82rem; color:#444; display:flex; align-items:center; gap:0.4rem; margin-bottom:0.5rem; }
        .form-group label i { color:#667eea; }

        .input-box, .form-control {
            width:100%; padding:0.8rem 1rem;
            border:2px solid #e8e8f0; border-radius:10px;
            font-size:0.9rem; font-family:'Poppins',sans-serif;
            transition:all 0.3s; background:#fafafa; color:#333;
        }
        .input-box:focus, .form-control:focus { outline:none; border-color:#667eea; background:#fff; box-shadow:0 0 0 4px rgba(102,126,234,0.1); }
        .readonly, .form-control[readonly] { background:#f0f0f5; color:#888; cursor:not-allowed; }

        /* TWO COL */
        .form-grid-2 { display:grid; grid-template-columns:1fr 1fr; gap:1rem; }

        /* BUTTONS */
        .action-bar { display:flex; flex-wrap:wrap; gap:0.8rem; margin-top:1.8rem; justify-content:center; }
        .btn { display:inline-flex; align-items:center; gap:0.5rem; padding:0.75rem 1.5rem; border:none; border-radius:10px; font-weight:600; font-size:0.88rem; cursor:pointer; font-family:'Poppins',sans-serif; transition:all 0.3s; box-shadow:0 4px 15px rgba(0,0,0,0.1); }
        .btn:hover { transform:translateY(-2px); }
        .btn-insert  { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; }
        .btn-insert:hover  { box-shadow:0 8px 25px rgba(102,126,234,0.4); }
        .btn-view    { background:linear-gradient(135deg,#11998e,#38ef7d); color:#fff; }
        .btn-view:hover    { box-shadow:0 8px 25px rgba(17,153,142,0.4); }
        .btn-delete  { background:linear-gradient(135deg,#eb3349,#f45c43); color:#fff; }
        .btn-delete:hover  { box-shadow:0 8px 25px rgba(235,51,73,0.4); }
        .btn-update  { background:linear-gradient(135deg,#f7971e,#ffd200); color:#333; }
        .btn-update:hover  { box-shadow:0 8px 25px rgba(247,151,30,0.4); }

        /* MESSAGE */
        .msg-box { display:block; margin-top:1.2rem; padding:1rem 1.2rem; border-radius:10px; font-weight:600; font-size:0.88rem; text-align:center; }

        /* DIVIDER */
        .divider { border:none; border-top:2px solid #f0f0f8; margin:1.8rem 0; }

        /* RECORDS TABLE */
        .table-section { max-width:1300px; margin:2rem auto; padding:0 2rem; }
        .table-title { color:#fff; font-size:1.4rem; font-weight:700; margin-bottom:1rem; display:flex; align-items:center; gap:0.5rem; }
        .table-wrap { background:#fff; border-radius:16px; overflow-x:auto; box-shadow:0 8px 30px rgba(0,0,0,0.12); }
        .table-wrap table { width:100%; border-collapse:collapse; min-width:700px; }
        .table-wrap th { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; padding:1rem; font-size:0.82rem; font-weight:600; text-align:left; white-space:nowrap; }
        .table-wrap td { padding:0.9rem 1rem; font-size:0.85rem; color:#444; border-bottom:1px solid #f0f0f5; }
        .table-wrap tr:last-child td { border-bottom:none; }
        .table-wrap tr:hover td { background:#f5f3ff; }
        .table-wrap tr:nth-child(even) td { background:#fafafa; }
        .table-wrap tr:nth-child(even):hover td { background:#f5f3ff; }

        @media(max-width:768px) {
            .menu{display:none;flex-direction:column;width:100%;background:#fff;position:absolute;top:100%;left:0;padding:1rem;}
            .menu-icon{display:block;}
            .menu-btn:checked ~ .menu{display:flex;}
            .form-grid-2{grid-template-columns:1fr;}
            .page-wrapper{padding:1rem;}
            .table-section{padding:0 1rem;}
        }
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
            <li><a href="login.aspx"><i class="fas fa-chalkboard"></i> Add Lecture</a></li>
            <li><a href="Enquiry.aspx"><i class="fas fa-envelope"></i> Enquiry</a></li>
            <li><a href="FollowUp.aspx"><i class="fas fa-phone"></i> Follow Up</a></li>
            <li><a href="Admission.aspx"><i class="fas fa-user-check"></i> Admission</a></li>
        </ul>
    </nav>

    <div class="page-wrapper">
        <div class="page-header">
            <h1><i class="fas fa-chalkboard-teacher"></i> Add Lecture</h1>
            <p>Schedule and manage lecture sessions</p>
        </div>

        <div class="form-card">
            <div class="form-card-header">
                <i class="fas fa-book-open"></i>
                <div>
                    <h2>Lecture Details</h2>
                    <p>Enter all lecture information below</p>
                </div>
            </div>
            <div class="form-body">

                <div class="form-group">
                    <label><i class="fas fa-users"></i> Select Batch</label>
                    <asp:DropDownList ID="ddlBatch" runat="server" CssClass="form-control">
                        <asp:ListItem Text="-- Select Batch --" Value="" />
                        <asp:ListItem Text="Batch A" Value="A" />
                        <asp:ListItem Text="Batch B" Value="B" />
                    </asp:DropDownList>
                </div>

                <div class="form-grid-2">
                    <div class="form-group">
                        <label><i class="fas fa-hashtag"></i> Lecture ID</label>
                        <asp:TextBox ID="txtId" runat="server" CssClass="form-control" placeholder="Unique lecture ID" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-calendar-alt"></i> Date</label>
                        <asp:TextBox ID="txtDate" runat="server" CssClass="form-control readonly" ReadOnly="true" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-sign-in-alt"></i> In Time</label>
                        <asp:TextBox ID="txtInTime" runat="server" CssClass="form-control" TextMode="Time" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-sign-out-alt"></i> Out Time</label>
                        <asp:TextBox ID="txtOutTime" runat="server" CssClass="form-control" TextMode="Time" />
                    </div>
                </div>

                <div class="form-group">
                    <label><i class="fas fa-user-graduate"></i> Faculty Name</label>
                    <asp:TextBox ID="txtFaculty" runat="server" CssClass="form-control" placeholder="Lecturer / Faculty name" />
                </div>
                <div class="form-grid-2">
                    <div class="form-group">
                        <label><i class="fas fa-book"></i> Subject</label>
                        <asp:TextBox ID="txtSubject" runat="server" CssClass="form-control" placeholder="Subject name" />
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-lightbulb"></i> Topic</label>
                        <asp:TextBox ID="txtTopic" runat="server" CssClass="form-control" placeholder="Today's topic" />
                    </div>
                </div>

                <div class="action-bar">
                    <asp:Button ID="Button1" runat="server" Text="Insert"    CssClass="btn btn-insert" OnClick="Button1_Click" />
                    <asp:Button ID="Button2" runat="server" Text="View Data" CssClass="btn btn-view"   OnClick="Button2_Click" />
                    <asp:Button ID="Button3" runat="server" Text="Delete"    CssClass="btn btn-delete" OnClick="Button3_Click" />
                    <asp:Button ID="Button4" runat="server" Text="Update"    CssClass="btn btn-update" OnClick="Button4_Click" />
                </div>

                <asp:Label ID="lblMessage" runat="server" CssClass="msg-box" />

            </div>
        </div>
    </div>

    <div class="table-section">
        <div class="table-title"><i class="fas fa-table"></i> Recent Lecture Records</div>
        <div class="table-wrap">
            <asp:GridView ID="GridView1" runat="server" GridLines="None" AutoGenerateColumns="true" />
        </div>
    </div>

</form>
</body>
</html>
