<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Login - SkillSwap</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: url('https://media.istockphoto.com/id/625397610/photo/virtual-human-hand-3dillustration-on-technology-background.jpg?s=612x612&w=0&k=20&c=J08Mo79FP-n8LGfN0p_Z9adPOntidUMYPdIqr6oBL3I=') no-repeat center center fixed;
            background-size: cover;
            position: relative;
        }
        body::before {
            content: "";
            position: absolute;
            inset: 0;
            background-color: rgba(255,255,255,0.5);
            backdrop-filter: blur(5px);
            z-index: 0;
        }
        .glass-card {
            position: relative;
            z-index: 1;
            background: rgba(255,255,255,0.95);
            border: 1px solid #e0caff;
            border-radius: 20px;
            padding: 40px 30px;
            max-width: 400px;
            width: 90%;
            box-shadow: 0 8px 24px rgba(0,0,0,0.15);
            animation: fadeInUp 0.8s ease;
        }
        @keyframes fadeInUp {
            0% { opacity: 0; transform: translateY(30px); }
            100% { opacity: 1; transform: translateY(0); }
        }
        .form-control {
            border-radius: 12px;
            border: 1px solid #ccc;
        }
        .form-control:focus {
            border-color: #7b2cbf;
            box-shadow: 0 0 0 0.2rem rgba(123,44,191,0.25);
        }
        .btn-primary {
            background: linear-gradient(to right, #957DAD, #D291BC);
            border: none;
            font-weight: 600;
            color: white;
        }
        .btn-primary:hover {
            background: linear-gradient(to right, #7b5c95, #b87ea4);
        }
        .glass-card h3 {
            font-weight: 600;
            text-align: center;
            color: #4b0082;
        }
        .text-danger {
            background-color: #fddede;
            padding: 6px 10px;
            border-radius: 8px;
            color: #b00020;
        }
        .form-label, a {
            font-weight: 500;
        }
        a {
            text-decoration: underline;
            color: #7b2cbf;
        }
        a:hover {
            color: #9d4edd;
        }
    </style>
</head>
<body>
    <div class="glass-card animate__animated animate__fadeInDown">
        <h3 class="mb-4"><i class="bi bi-person-check-fill"></i> Login</h3>
        <form action="AuthServlet" method="post">
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" name="email" class="form-control" required placeholder="Enter your email">
            </div>
            <div class="mb-3">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" required placeholder="Enter your password">
            </div>
            <button type="submit" class="btn btn-primary w-100 mt-3">Login</button>
        </form>
        <div class="text-center mt-4">
            <p>Don’t have an account? 
                <a href="<%= request.getContextPath() %>/register.jsp">Register here</a>
            </p>
            <% if (request.getAttribute("error") != null) { %>
                <div class="text-danger mt-2"><%= request.getAttribute("error") %></div>
            <% } %>
        </div>
    </div>
</body>
</html>
