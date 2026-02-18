<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="WebApplication2.Home" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Student Management System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet" />
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Poppins', 'Segoe UI', sans-serif;
            background: #f0f2f5;
            color: #333;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* ── NAVBAR ── */
        .navbar {
            background: rgba(255,255,255,0.97);
            backdrop-filter: blur(12px);
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0.9rem 2.5rem;
            box-shadow: 0 2px 20px rgba(102,126,234,0.12);
            position: sticky;
            top: 0;
            z-index: 100;
        }
        .logo {
            color: #667eea;
            font-size: 1.6rem;
            font-weight: 800;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        .logo i { background: linear-gradient(135deg,#667eea,#764ba2); -webkit-background-clip:text; -webkit-text-fill-color:transparent; }
        .menu { display: flex; list-style: none; gap: 0.3rem; }
        .menu a {
            color: #555;
            text-decoration: none;
            font-weight: 500;
            font-size: 0.9rem;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.4rem;
        }
        .menu a:hover { background: linear-gradient(135deg,#667eea,#764ba2); color: #fff; transform: translateY(-1px); }
        .menu-btn { display: none; }
        .menu-icon { display: none; font-size: 1.6rem; color: #667eea; cursor: pointer; }

        /* ── HERO ── */
        .hero {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 5rem 2rem 4rem;
            text-align: center;
            color: #fff;
            position: relative;
            overflow: hidden;
        }
        .hero::before {
            content: '';
            position: absolute;
            top: -50%; left: -50%;
            width: 200%; height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.05) 0%, transparent 60%);
            animation: pulse 6s ease-in-out infinite;
        }
        @keyframes pulse { 0%,100%{transform:scale(1);} 50%{transform:scale(1.05);} }
        .hero-badge {
            display: inline-block;
            background: rgba(255,255,255,0.2);
            border: 1px solid rgba(255,255,255,0.3);
            color: #fff;
            padding: 0.4rem 1.2rem;
            border-radius: 50px;
            font-size: 0.85rem;
            font-weight: 600;
            margin-bottom: 1.5rem;
            letter-spacing: 1px;
        }
        .hero h1 {
            font-size: 3.5rem;
            font-weight: 800;
            margin-bottom: 1rem;
            animation: fadeInDown 0.8s ease;
            line-height: 1.2;
        }
        .hero p {
            font-size: 1.15rem;
            max-width: 600px;
            margin: 0 auto 2rem;
            opacity: 0.9;
            line-height: 1.8;
            animation: fadeInUp 1s ease;
        }
        .hero-btn {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            background: #fff;
            color: #667eea;
            font-weight: 700;
            padding: 0.85rem 2rem;
            border-radius: 50px;
            text-decoration: none;
            transition: all 0.3s ease;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            font-size: 1rem;
        }
        .hero-btn:hover { background: #f0f0ff; transform: translateY(-3px); box-shadow: 0 12px 30px rgba(0,0,0,0.25); }

        /* ── STATS BAR ── */
        .stats-bar {
            background: #fff;
            padding: 1.5rem 2rem;
            display: flex;
            justify-content: center;
            gap: 4rem;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
        }
        .stat-item { text-align: center; }
        .stat-num { font-size: 2rem; font-weight: 800; color: #667eea; line-height: 1; }
        .stat-label { font-size: 0.8rem; color: #888; font-weight: 500; margin-top: 0.2rem; }

        /* ── MODULES GRID ── */
        .modules { padding: 5rem 2rem; background: #f0f2f5; flex-grow: 1; }
        .modules-title {
            text-align: center;
            margin-bottom: 0.8rem;
        }
        .modules-title h2 { font-size: 2.2rem; font-weight: 800; color: #1a1a2e; }
        .modules-title p { color: #888; font-size: 1rem; margin-top: 0.4rem; }
        .section-line {
            width: 60px; height: 4px;
            background: linear-gradient(135deg,#667eea,#764ba2);
            border-radius: 2px;
            margin: 1rem auto 3rem;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(3,1fr);
            gap: 1.8rem;
            max-width: 1100px;
            margin: 0 auto;
        }

        .card {
            background: #fff;
            padding: 2.5rem 2rem;
            border-radius: 18px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.06);
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid rgba(102,126,234,0.08);
            position: relative;
            overflow: hidden;
        }
        .card::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 4px;
            background: linear-gradient(135deg,#667eea,#764ba2);
            transform: scaleX(0);
            transition: transform 0.3s ease;
        }
        .card:hover::before { transform: scaleX(1); }
        .card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 50px rgba(102,126,234,0.15);
        }
        .card-icon {
            width: 70px; height: 70px;
            background: linear-gradient(135deg,rgba(102,126,234,0.12),rgba(118,75,162,0.12));
            border-radius: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1.5rem;
            transition: all 0.3s ease;
        }
        .card:hover .card-icon { background: linear-gradient(135deg,#667eea,#764ba2); }
        .card-icon i { font-size: 1.8rem; color: #667eea; transition: color 0.3s; }
        .card:hover .card-icon i { color: #fff; }
        .card h3 { font-size: 1.2rem; font-weight: 700; color: #1a1a2e; margin-bottom: 0.8rem; }
        .card p { font-size: 0.88rem; color: #777; line-height: 1.7; margin-bottom: 1.5rem; }
        .btn-card {
            display: inline-flex;
            align-items: center;
            gap: 0.4rem;
            padding: 0.6rem 1.5rem;
            background: linear-gradient(135deg,#667eea,#764ba2);
            color: #fff;
            text-decoration: none;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.88rem;
            transition: all 0.3s ease;
        }
        .btn-card:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(102,126,234,0.4); }

        /* ── FOOTER ── */
        footer {
            background: linear-gradient(135deg,#1a1a2e,#2d2d5e);
            color: rgba(255,255,255,0.8);
            text-align: center;
            padding: 2.5rem 0;
        }
        footer p { font-size: 0.9rem; }
        footer .footer-sub { font-size: 0.78rem; margin-top: 0.5rem; opacity: 0.6; }

        /* ── ANIMATIONS ── */
        @keyframes fadeInDown { from{opacity:0;transform:translateY(-25px);} to{opacity:1;transform:translateY(0);} }
        @keyframes fadeInUp   { from{opacity:0;transform:translateY(25px);} to{opacity:1;transform:translateY(0);} }

        /* ── RESPONSIVE ── */
        @media(max-width:1024px) { .grid{grid-template-columns:repeat(2,1fr);} }
        @media(max-width:768px) {
            .menu { display:none; flex-direction:column; width:100%; background:#fff; position:absolute; top:100%; left:0; box-shadow:0 8px 20px rgba(0,0,0,0.1); padding:1rem; }
            .menu-icon { display:block; }
            .menu-btn:checked ~ .menu { display:flex; }
            .grid { grid-template-columns:1fr; }
            .hero h1 { font-size:2.2rem; }
            .stats-bar { gap:1.5rem; flex-wrap:wrap; }
            .navbar { padding:0.9rem 1.2rem; }
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="Home.aspx" class="logo"><i class="fas fa-graduation-cap"></i> EduManage</a>
        <input type="checkbox" id="menu-btn" class="menu-btn" style="display:none;" />
        <label for="menu-btn" class="menu-icon"><i class="fas fa-bars"></i></label>
        <ul class="menu">
            <li><a href="login.aspx"><i class="fas fa-chalkboard"></i> Add Lecture</a></li>
            <li><a href="Enquiry.aspx"><i class="fas fa-envelope"></i> Enquiry</a></li>
            <li><a href="FollowUp.aspx"><i class="fas fa-phone"></i> Follow Up</a></li>
            <li><a href="Admission.aspx"><i class="fas fa-user-check"></i> Admission</a></li>
            <li><a href="StudentDashboard.aspx"><i class="fas fa-tachometer-alt"></i> Dashboard</a></li>
        </ul>
    </nav>

    <section class="hero">
        <div class="hero-badge"><i class="fas fa-star"></i> &nbsp; Student Management System</div>
        <h1>Welcome to<br/>EduManage Portal</h1>
        <p>The complete solution for managing student lifecycles — from enquiry to admission, payment, and beyond.</p>
        <a href="Enquiry.aspx" class="hero-btn"><i class="fas fa-paper-plane"></i> Start New Enquiry</a>
    </section>

    <div class="stats-bar">
        <div class="stat-item"><div class="stat-num">500+</div><div class="stat-label">Students Enrolled</div></div>
        <div class="stat-item"><div class="stat-num">6</div><div class="stat-label">System Modules</div></div>
        <div class="stat-item"><div class="stat-num">100%</div><div class="stat-label">Digital Records</div></div>
        <div class="stat-item"><div class="stat-num">24/7</div><div class="stat-label">Always Available</div></div>
    </div>

    <section class="modules">
        <div class="modules-title">
            <h2>Explore System Modules</h2>
            <p>Everything you need to manage your institution in one place</p>
        </div>
        <div class="section-line"></div>

        <div class="grid">
            <div class="card">
                <div class="card-icon"><i class="fas fa-chalkboard-teacher"></i></div>
                <h3>Lectures</h3>
                <p>Schedule and manage new lectures. Assign teachers and classrooms efficiently.</p>
                <a href="login.aspx" class="btn-card"><i class="fas fa-plus"></i> Add Lecture</a>
            </div>
            <div class="card">
                <div class="card-icon"><i class="fas fa-user-plus"></i></div>
                <h3>Student Enquiry</h3>
                <p>Register new student queries and capture their interests and contact information.</p>
                <a href="Enquiry.aspx" class="btn-card"><i class="fas fa-plus"></i> New Enquiry</a>
            </div>
            <div class="card">
                <div class="card-icon"><i class="fas fa-phone-alt"></i></div>
                <h3>Follow Up</h3>
                <p>Track student interests and manage communication logs to improve conversion.</p>
                <a href="FollowUp.aspx" class="btn-card"><i class="fas fa-list"></i> View List</a>
            </div>
            <div class="card">
                <div class="card-icon"><i class="fas fa-id-card"></i></div>
                <h3>Admission</h3>
                <p>Process final admissions, manage documentation, and assign student IDs.</p>
                <a href="Admission.aspx" class="btn-card"><i class="fas fa-check"></i> Confirm Seat</a>
            </div>
            <div class="card">
                <div class="card-icon"><i class="fas fa-tachometer-alt"></i></div>
                <h3>Student Dashboard</h3>
                <p>View complete student profiles, payment status and installment schedules.</p>
                <a href="StudentDashboard.aspx" class="btn-card"><i class="fas fa-eye"></i> View Dashboard</a>
            </div>
            <div class="card">
                <div class="card-icon"><i class="fas fa-file-invoice-dollar"></i></div>
                <h3>Reports</h3>
                <p>Generate detailed reports on student strength, fees, and system performance.</p>
                <a href="Report.aspx" class="btn-card"><i class="fas fa-chart-bar"></i> View Reports</a>
            </div>
        </div>
    </section>

    <footer>
        <p>&copy; 2026 EduManage &mdash; Student Management System</p>
        <p class="footer-sub">Designed for Efficiency &nbsp;|&nbsp; Privacy Policy &nbsp;|&nbsp; Terms of Service</p>
    </footer>
</body>
</html>
