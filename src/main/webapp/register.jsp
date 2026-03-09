<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Register - SkillSwap</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Animate.css -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: url('https://media.istockphoto.com/id/1146945502/vector/quantum-computer-technology-concept-sphere-explosion-background-deep-learning-artificial.jpg?s=612x612&w=0&k=20&c=r00UPr1YfZrBFcIceoi-xCr4BZZqZd1aqJS26T0Eql8=') no-repeat center center fixed;
            background-size: cover;
            position: relative;
        }

        body::before {
            content: "";
            position: absolute;
            inset: 0;
            background-color: rgba(255,255,255,0.35);
            backdrop-filter: blur(4px);
            z-index: 0;
        }

        .glass-card {
            position: relative;
            z-index: 1;
            background: rgba(255, 255, 255, 0.94);
            border: 1px solid #e0caff;
            border-radius: 18px;
            padding: 30px 25px;
            width: 100%;
            max-width: 350px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
            animation: fadeInUp 0.8s ease;
        }

        @keyframes fadeInUp {
            0% { opacity: 0; transform: translateY(30px); }
            100% { opacity: 1; transform: translateY(0); }
        }

        .glass-card h3 {
            color: #5a189a;
            font-weight: 600;
            text-align: center;
            margin-bottom: 24px;
            font-size: 22px;
        }

        .form-control {
            border-radius: 10px;
            font-size: 14px;
            padding: 8px 12px;
        }

        .form-label {
            color: #444;
            font-weight: 500;
            font-size: 14px;
            margin-bottom: 5px;
        }

        .form-control:focus {
            border-color: #b48cf2;
            box-shadow: 0 0 0 0.15rem rgba(180, 140, 242, 0.2);
        }

        .btn-primary {
            background: linear-gradient(to right, #d4a5ff, #fbc2eb);
            border: none;
            font-weight: 600;
            color: #fff;
            border-radius: 10px;
            padding: 10px 0;
            font-size: 15px;
        }

        .btn-primary:hover {
            background: linear-gradient(to right, #c084f9, #f7bad8);
        }

        a {
            color: #7b2cbf;
            text-decoration: underline;
            font-size: 14px;
        }

        a:hover {
            color: #9d4edd;
        }

        .text-danger {
            background-color: #fddede;
            padding: 6px 10px;
            border-radius: 8px;
            color: #b00020;
            font-size: 14px;
        }

        .footer-text {
            font-size: 14px;
            margin-top: 16px;
        }
    </style>
</head>
<body>
    <div class="glass-card animate__animated animate__fadeInDown">
        <h3><i class="bi bi-person-plus-fill"></i> Create Account</h3>
        <form action="RegisterServlet" method="post">
            <div class="mb-3">
                <label class="form-label">Full Name</label>
                <input type="text" name="name" class="form-control" required placeholder="Your full name">
            </div>
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" required placeholder="Your email">
            </div>
            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" required placeholder="Create a password">
            </div>
            <button type="submit" class="btn btn-primary w-100 mt-2">Register</button>
        </form>
        <div class="text-center footer-text">
            <p>Already have an account? 
                <a href="<%= request.getContextPath() %>/login.jsp">Login here</a>
            </p>
            <% if (request.getAttribute("error") != null) { %>
                <div class="text-danger text-center"><%= request.getAttribute("error") %></div>
            <% } %>
        </div>
    </div>
</body>
</html>
