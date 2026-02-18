<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FollowUp.aspx.cs" Inherits="YourNamespace.FollowUp" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Follow-Up Enquiries</title>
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
        .page-wrapper { padding:2rem; max-width:1300px; margin:0 auto; }
        .page-header { text-align:center; color:#fff; margin-bottom:2rem; }
        .page-header h1 { font-size:2.2rem; font-weight:800; }
        .page-header p { opacity:0.85; margin-top:0.4rem; }

        /* CARD */
        .content-card { background:#fff; border-radius:20px; overflow:hidden; box-shadow:0 20px 60px rgba(0,0,0,0.15); }
        .card-header { background:linear-gradient(135deg,#667eea,#764ba2); padding:1.5rem 2rem; display:flex; align-items:center; gap:1rem; }
        .card-header i { font-size:1.8rem; color:#fff; }
        .card-header h2 { color:#fff; font-size:1.4rem; font-weight:700; }
        .card-header p { color:rgba(255,255,255,0.8); font-size:0.82rem; }
        .card-body { padding:1.5rem; }

        /* MESSAGE */
        .msg-box { padding:0.9rem 1.2rem; border-radius:10px; font-weight:600; font-size:0.88rem; margin-bottom:1rem; background:#fff3cd; color:#856404; border:1px solid #ffd966; }

        /* TABLE */
        .table-wrap { overflow-x:auto; border-radius:12px; box-shadow:0 4px 20px rgba(0,0,0,0.06); }
        .follow-table { width:100%; border-collapse:collapse; min-width:900px; }
        .follow-table th { background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; padding:1rem 1rem; font-size:0.82rem; font-weight:600; text-align:left; white-space:nowrap; }
        .follow-table td { padding:0.9rem 1rem; font-size:0.85rem; color:#444; border-bottom:1px solid #f0f0f5; vertical-align:middle; }
        .follow-table tr:last-child td { border-bottom:none; }
        .follow-table tr:hover td { background:#f5f3ff; }
        .follow-table tr:nth-child(even) td { background:#fafafa; }
        .follow-table tr:nth-child(even):hover td { background:#f5f3ff; }

        /* ACTION BUTTONS IN TABLE */
        .btn-update { padding:0.45rem 1rem; background:linear-gradient(135deg,#f7971e,#ffd200); color:#333; border:none; border-radius:8px; cursor:pointer; font-weight:600; font-size:0.78rem; font-family:'Poppins',sans-serif; transition:all 0.3s; }
        .btn-update:hover { transform:translateY(-1px); box-shadow:0 4px 12px rgba(247,151,30,0.4); }
        .btn-admit  { padding:0.45rem 1rem; background:linear-gradient(135deg,#11998e,#38ef7d); color:#fff; border:none; border-radius:8px; cursor:pointer; font-weight:600; font-size:0.78rem; font-family:'Poppins',sans-serif; transition:all 0.3s; }
        .btn-admit:hover  { transform:translateY(-1px); box-shadow:0 4px 12px rgba(17,153,142,0.4); }
        .btn-delete { padding:0.45rem 1rem; background:linear-gradient(135deg,#eb3349,#f45c43); color:#fff; border:none; border-radius:8px; cursor:pointer; font-weight:600; font-size:0.78rem; font-family:'Poppins',sans-serif; transition:all 0.3s; }
        .btn-delete:hover { transform:translateY(-1px); box-shadow:0 4px 12px rgba(235,51,73,0.4); }
        .btn-edit-grid { padding:0.45rem 1rem; background:linear-gradient(135deg,#667eea,#764ba2); color:#fff; border:none; border-radius:8px; cursor:pointer; font-weight:600; font-size:0.78rem; font-family:'Poppins',sans-serif; transition:all 0.3s; text-decoration:none; }
        .btn-edit-grid:hover { transform:translateY(-1px); box-shadow:0 4px 12px rgba(102,126,234,0.4); }

        /* STATUS BADGE */
        .status-badge { padding:0.3rem 0.8rem; border-radius:50px; font-size:0.75rem; font-weight:600; }
        .status-pending  { background:#fff3e0; color:#e65100; }
        .status-admitted { background:#e8f5e9; color:#2e7d32; }
        .status-default  { background:#ede7f6; color:#4527a0; }

        @media(max-width:768px) {
            .menu{display:none;flex-direction:column;width:100%;background:#fff;position:absolute;top:100%;left:0;padding:1rem;}
            .menu-icon{display:block;}
            .menu-btn:checked ~ .menu{display:flex;}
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
            <h1><i class="fas fa-phone-alt"></i> Follow-Up Enquiries</h1>
            <p>Manage and track all student enquiries — update, admit, or remove records</p>
        </div>

        <div class="content-card">
            <div class="card-header">
                <i class="fas fa-list-alt"></i>
                <div>
                    <h2>Enquiry List</h2>
                    <p>All student enquiries are shown below</p>
                </div>
            </div>
            <div class="card-body">

                <asp:Label ID="lblMessage" runat="server" CssClass="msg-box" Visible="false" />

                <div class="table-wrap">
                    <asp:GridView ID="gvEnquiries" runat="server"
                        AutoGenerateColumns="False"
                        CssClass="follow-table"
                        DataKeyNames="EnquiryID"
                        GridLines="None"
                        OnRowEditing="gvEnquiries_RowEditing"
                        OnRowCancelingEdit="gvEnquiries_RowCancelingEdit"
                        OnRowUpdating="gvEnquiries_RowUpdating"
                        OnRowCommand="gvEnquiries_RowCommand">
                        <Columns>
                            <asp:BoundField DataField="EnquiryID" HeaderText="ID" ReadOnly="True" />
                            <asp:BoundField DataField="Name" HeaderText="Student Name" />
                            <asp:BoundField DataField="Contact" HeaderText="Contact" />
                            <asp:BoundField DataField="Email" HeaderText="Email" />
                            <asp:BoundField DataField="Standard" HeaderText="Course" />
                            <asp:BoundField DataField="Status" HeaderText="Status" />
                            <asp:TemplateField HeaderText="Update">
                                <ItemTemplate>
                                    <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn-update"
                                        CommandName="UpdateEnquiry" CommandArgument="<%# Container.DataItemIndex %>" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Admit">
                                <ItemTemplate>
                                    <asp:Button ID="btnAdmit" runat="server" Text="Admit" CssClass="btn-admit"
                                        CommandName="Admit" CommandArgument="<%# Container.DataItemIndex %>" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Delete">
                                <ItemTemplate>
                                    <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn-delete"
                                        CommandName="DeleteEnquiry" CommandArgument="<%# Container.DataItemIndex %>" />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:CommandField ShowEditButton="True" HeaderText="Quick Edit" ControlStyle-CssClass="btn-edit-grid" />
                        </Columns>
                    </asp:GridView>
                </div>

            </div>
        </div>
    </div>
    </form>
</body>
</html>
