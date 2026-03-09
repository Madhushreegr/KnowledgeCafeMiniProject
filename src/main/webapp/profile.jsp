<%@ page import="com.skillswap.models.User" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Profile - SkillSwap</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap + Icons + Animate -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

    <style>
    body {
        margin: 0;
        padding: 0;
        min-height: 100vh;
        background: linear-gradient(135deg, #fdfcfb, #e2d1c3);
        background-image: url('https://media.istockphoto.com/id/1070877168/photo/abstract-blurred-of-silver-color-with-bokeh-and-glitter-snow-fall-background-for-design.jpg?s=612x612&w=0&k=20&c=xBUjvaO4xz0wfWTyNfwb1cS6rSERFRcwhWD8afT3cZk=');
        background-size: cover;
        background-position: center;
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: 'Poppins', sans-serif;
    }

    .glass-card {
    background: rgba(255, 228, 237, 0.7);  /* Light pink tint */
    backdrop-filter: blur(14px);
    border: 1px solid rgba(255, 192, 203, 0.3);
    border-radius: 18px;
    padding: 24px;
    max-width: 400px;
    width: 100%;
    height: 420px;               /* Fixed height */
    overflow-y: auto;            /* Scroll only if needed */
    box-shadow: 0 8px 24px rgba(255, 182, 193, 0.25);
    animation: fadeInUp 0.8s ease-out;
}


    h3 {
        font-size: 20px;
        font-weight: 600;
        color: #4a4a4a;
        margin-bottom: 20px;
    }

    .form-label {
        font-weight: 500;
        font-size: 13px;
        margin-bottom: 4px;
    }

    .form-control {
        font-size: 13px;
        padding: 6px 10px;
        height: 34px;
    }

    .mb-3 {
        margin-bottom: 14px !important; /* tighter spacing between fields */
    }

    .btn-primary {
        background-color: #7f5af0;
        border-color: #7f5af0;
        font-size: 14px;
        padding: 8px 12px;
    }

    .btn-primary:hover {
        background-color: #6841db;
    }

    .btn-link {
        color: #6c63ff;
        font-size: 13px;
        text-decoration: none;
    }

    .btn-link:hover {
        text-decoration: underline;
    }

    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(40px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    @media (max-width: 420px) {
        .glass-card {
            margin: 0 15px;
        }
    }
</style>

</head>
<body>

<div class="glass-card">
    <h3 class="text-center mb-4"><i class="bi bi-pencil-square"></i> Edit Profile</h3>
    <form action="ProfileServlet" method="post" enctype="multipart/form-data">
        <div class="mb-3">
            <label class="form-label">Full Name</label>
            <input type="text" name="name" class="form-control" required value="<%= user.getName() %>">
        </div>
        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" class="form-control" required value="<%= user.getEmail() %>">
        </div>
        <div class="mb-3">
            <label class="form-label">New Password</label>
            <input type="password" name="password" class="form-control" placeholder="Leave blank to keep current">
        </div>
        <div class="mb-3">
            <label class="form-label">Profile Picture</label>
            <input type="file" name="profilePic" class="form-control" accept="image/*">
        </div>
        <button type="submit" class="btn btn-primary w-100"><i class="bi bi-save2"></i> Update Profile</button>
        <div class="text-center mt-3">
            <a class="btn btn-link" href="dashboard.jsp"><i class="bi bi-arrow-left-circle-fill"></i> Back to Dashboard</a>
        </div>
    </form>
</div>

</body>
</html> 