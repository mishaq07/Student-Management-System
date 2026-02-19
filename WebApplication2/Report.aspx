<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Report.aspx.cs" Inherits="WebApplication2.Report" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Reports - School Management</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        /* Navbar */
        .navbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 2rem;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            border-radius: 15px;
            margin-bottom: 30px;
        }

        .logo {
            color: #667eea;
            font-size: 1.8rem;
            font-weight: 700;
            text-decoration: none;
        }

        .menu {
            display: flex;
            list-style: none;
            gap: 1rem;
        }

        .menu a {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .menu a:hover {
            background: #667eea;
            color: white;
        }

        /* Container */
        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        /* Page Header */
        .page-header {
            background: white;
            padding: 30px;
            border-radius: 15px;
            margin-bottom: 30px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
        }

        .page-header h1 {
            color: #333;
            font-size: 2.5rem;
            margin-bottom: 10px;
        }

        .page-header p {
            color: #666;
            font-size: 1.1rem;
        }

        /* Report Categories */
        .report-categories {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }

        .category-card {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .category-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.15);
        }

        .category-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 20px;
        }

        .category-icon i {
            font-size: 2rem;
            color: white;
        }

        .category-card h3 {
            color: #333;
            font-size: 1.5rem;
            margin-bottom: 10px;
        }

        .category-card p {
            color: #666;
            margin-bottom: 20px;
            line-height: 1.6;
        }

        .report-options {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }

        .report-btn {
            background: #f0f4f8;
            color: #667eea;
            padding: 8px 16px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 600;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
        }

        .report-btn:hover {
            background: #667eea;
            color: white;
        }

        /* Filters Section */
        .filters-section {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
        }

        .filters-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .filter-group label {
            display: block;
            color: #333;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .filter-input, .filter-select {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .filter-input:focus, .filter-select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 25px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 30px;
            border: none;
            border-radius: 10px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
        }

        .btn-secondary {
            background: white;
            color: #667eea;
            border: 2px solid #667eea;
        }

        .btn-secondary:hover {
            background: #667eea;
            color: white;
        }

        .btn-success {
            background: #22c55e;
            color: white;
            box-shadow: 0 4px 15px rgba(34, 197, 94, 0.3);
        }

        .btn-success:hover {
            background: #16a34a;
        }

        /* Report Display Area */
        .report-display {
            background: white;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
            margin-top: 30px;
        }

        .report-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #f0f0f0;
        }

        .report-title {
            color: #333;
            font-size: 1.8rem;
            font-weight: 700;
        }

        /* Summary Cards */
        .summary-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .summary-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.2);
        }

        .summary-card.green {
            background: linear-gradient(135deg, #22c55e 0%, #16a34a 100%);
        }

        .summary-card.orange {
            background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
        }

        .summary-card.red {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
        }

        .summary-label {
            font-size: 0.9rem;
            opacity: 0.9;
            margin-bottom: 8px;
        }

        .summary-value {
            font-size: 2rem;
            font-weight: 700;
        }

        /* GridView Styling */
        .report-grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .report-grid th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 600;
        }

        .report-grid td {
            padding: 12px 15px;
            border-bottom: 1px solid #f0f0f0;
        }

        .report-grid tr:hover {
            background: #f8f9fa;
        }

        .report-grid tr:nth-child(even) {
            background: #f8f9fa;
        }

        /* Chart Container */
        .chart-container {
            background: white;
            border-radius: 15px;
            padding: 30px;
            margin-top: 30px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
        }

        .chart-title {
            color: #333;
            font-size: 1.5rem;
            margin-bottom: 20px;
            font-weight: 600;
        }

        /* No Data Message */
        .no-data {
            text-align: center;
            padding: 60px 20px;
            color: #999;
        }

        .no-data i {
            font-size: 4rem;
            margin-bottom: 20px;
            opacity: 0.5;
        }

        .no-data p {
            font-size: 1.2rem;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 2rem;
            }

            .report-categories {
                grid-template-columns: 1fr;
            }

            .filters-grid {
                grid-template-columns: 1fr;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Navbar -->
        <nav class="navbar">
            <a href="Home.aspx" class="logo">
                <i class="fas fa-graduation-cap"></i> School Reports
            </a>
            <ul class="menu">
                <li><a href="Home.aspx"><i class="fas fa-home"></i> Home</a></li>
                <li><a href="Admission.aspx"><i class="fas fa-user-plus"></i> Admissions</a></li>
                <li><a href="Payment.aspx"><i class="fas fa-credit-card"></i> Payments</a></li>
                <li><a href="StudentDashboard.aspx"><i class="fas fa-users"></i> Students</a></li>
            </ul>
        </nav>

        <div class="container">
            <!-- Page Header -->
            <div class="page-header">
                <h1><i class="fas fa-chart-bar"></i> Reports & Analytics</h1>
                <p>Generate comprehensive reports to track student enrollment, fee collection, and system performance</p>
            </div>

            <!-- Report Categories -->
            <div class="report-categories">
                <!-- Student Reports -->
                <div class="category-card">
                    <div class="category-icon">
                        <i class="fas fa-user-graduate"></i>
                    </div>
                    <h3>Student Reports</h3>
                    <p>View student strength, admissions, and demographic analytics</p>
                    <div class="report-options">
                        <asp:Button ID="btnStudentStrength" runat="server" 
                            Text="Student Strength" 
                            CssClass="report-btn"
                            OnClick="btnStudentStrength_Click" />
                        <asp:Button ID="btnAdmissionReport" runat="server" 
                            Text="Admissions" 
                            CssClass="report-btn"
                            OnClick="btnAdmissionReport_Click" />
                        <asp:Button ID="btnStandardWise" runat="server" 
                            Text="Standard-wise" 
                            CssClass="report-btn"
                            OnClick="btnStandardWise_Click" />
                    </div>
                </div>

                <!-- Fee Reports -->
                <div class="category-card">
                    <div class="category-icon">
                        <i class="fas fa-dollar-sign"></i>
                    </div>
                    <h3>Fee Reports</h3>
                    <p>Track fee collection, pending payments, and revenue analysis</p>
                    <div class="report-options">
                        <asp:Button ID="btnFeeCollection" runat="server" 
                            Text="Collection" 
                            CssClass="report-btn"
                            OnClick="btnFeeCollection_Click" />
                        <asp:Button ID="btnPendingFees" runat="server" 
                            Text="Pending" 
                            CssClass="report-btn"
                            OnClick="btnPendingFees_Click" />
                        <asp:Button ID="btnDueInstallments" runat="server" 
                            Text="Due Dates" 
                            CssClass="report-btn"
                            OnClick="btnDueInstallments_Click" />
                    </div>
                </div>

                <!-- Enquiry Reports -->
                <div class="category-card">
                    <div class="category-icon">
                        <i class="fas fa-clipboard-list"></i>
                    </div>
                    <h3>Enquiry Reports</h3>
                    <p>Monitor enquiries, conversions, and follow-up status</p>
                    <div class="report-options">
                        <asp:Button ID="btnEnquiryReport" runat="server" 
                            Text="All Enquiries" 
                            CssClass="report-btn"
                            OnClick="btnEnquiryReport_Click" />
                        <asp:Button ID="btnConversionRate" runat="server" 
                            Text="Conversion" 
                            CssClass="report-btn"
                            OnClick="btnConversionRate_Click" />
                    </div>
                </div>
            </div>

            <!-- Filters Section -->
            <asp:Panel ID="pnlFilters" runat="server" CssClass="filters-section" Visible="false">
                <h3><i class="fas fa-filter"></i> Filters</h3>
                <div class="filters-grid">
                    <div class="filter-group">
                        <label>Start Date</label>
                        <asp:TextBox ID="txtStartDate" runat="server" 
                            TextMode="Date" 
                            CssClass="filter-input" />
                    </div>
                    <div class="filter-group">
                        <label>End Date</label>
                        <asp:TextBox ID="txtEndDate" runat="server" 
                            TextMode="Date" 
                            CssClass="filter-input" />
                    </div>
                    <div class="filter-group">
                        <label>Standard</label>
                        <asp:DropDownList ID="ddlStandard" runat="server" CssClass="filter-select">
                            <asp:ListItem Text="All Standards" Value="" />
                            <asp:ListItem Text="10th" Value="10th" />
                            <asp:ListItem Text="11th" Value="11th" />
                            <asp:ListItem Text="12th" Value="12th" />
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label>Payment Status</label>
                        <asp:DropDownList ID="ddlPaymentStatus" runat="server" CssClass="filter-select">
                            <asp:ListItem Text="All Status" Value="" />
                            <asp:ListItem Text="Fully Paid" Value="Paid" />
                            <asp:ListItem Text="Pending" Value="Pending" />
                            <asp:ListItem Text="Overdue" Value="Overdue" />
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="action-buttons">
                    <asp:Button ID="btnApplyFilters" runat="server" 
                        Text="Apply Filters" 
                        CssClass="btn btn-primary"
                        OnClick="btnApplyFilters_Click">
                        <i class="fas fa-check"></i>
                    </asp:Button>
                    <asp:Button ID="btnResetFilters" runat="server" 
                        Text="Reset" 
                        CssClass="btn btn-secondary"
                        OnClick="btnResetFilters_Click" />
                </div>
            </asp:Panel>

            <!-- Report Display -->
            <asp:Panel ID="pnlReport" runat="server" Visible="false">
                
                <!-- Summary Cards -->
                <asp:Panel ID="pnlSummary" runat="server" CssClass="summary-cards">
                    <div class="summary-card">
                        <div class="summary-label">Total Students</div>
                        <div class="summary-value">
                            <asp:Label ID="lblTotalStudents" runat="server" Text="0" />
                        </div>
                    </div>
                    <div class="summary-card green">
                        <div class="summary-label">Total Collected</div>
                        <div class="summary-value">
                            <asp:Label ID="lblTotalCollected" runat="server" Text="₹ 0" />
                        </div>
                    </div>
                    <div class="summary-card orange">
                        <div class="summary-label">Pending Amount</div>
                        <div class="summary-value">
                            <asp:Label ID="lblPendingAmount" runat="server" Text="₹ 0" />
                        </div>
                    </div>
                    <div class="summary-card red">
                        <div class="summary-label">Overdue</div>
                        <div class="summary-value">
                            <asp:Label ID="lblOverdue" runat="server" Text="0" />
                        </div>
                    </div>
                </asp:Panel>

                <!-- Report Data Grid -->
                <div class="report-display">
                    <div class="report-header">
                        <h2 class="report-title">
                            <asp:Label ID="lblReportTitle" runat="server" Text="Report Data" />
                        </h2>
                        <div class="action-buttons">
                            <asp:Button ID="btnExportPDF" runat="server" >
                                Text="Export PDF" 
                                CssClass="btn btn-primary"
                                OnClick="btnExportPDF_Click">
                                <i class="fas fa-file-pdf"></i>
                            </asp:Button>
                            <asp:Button ID="btnExportExcel" runat="server" />
                                Text="Export Excel" 
                                CssClass="btn btn-success"
                                OnClick="btnExportExcel_Click">
                                <i class="fas fa-file-excel"></i>
                            </asp:Button>
                        </div>
                    </div>

                    <asp:GridView ID="gvReport" runat="server" 
                        CssClass="report-grid"
                        AutoGenerateColumns="true"
                        EmptyDataText="No data available for the selected report">
                    </asp:GridView>
                </div>
            </asp:Panel>

            <!-- No Data Panel -->
            <asp:Panel ID="pnlNoData" runat="server" CssClass="report-display" Visible="true">
                <div class="no-data">
                    <i class="fas fa-chart-line"></i>
                    <p>Select a report type from the categories above to begin</p>
                </div>
            </asp:Panel>

        </div>
    </form>
</body>
</html>
