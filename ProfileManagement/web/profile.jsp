<%@page import="profile.bean.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Registration Successful</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            background: linear-gradient(to right, #51e2f5, #a28089, #ffa8B6);  
            text-align: center; 
        }
        .container { 
            width: 50%; 
            margin: 50px auto; 
            background: #fff; 
            padding: 20px; 
            border-radius: 8px; 
            box-shadow: 0 0 10px rgba(0,0,0,0.1); 
        }
        table { 
            width: 100%; 
            border-collapse: collapse; 
            margin-top: 20px; 
        }
        td, th { 
            border: 1px solid #ddd; 
            padding: 8px; 
            text-align: left; 
        }
        th { 
            background-color: #4CAF50; 
            color: white; 
        }
        a { 
            text-decoration: none; 
            color: white; background: #007bff; 
            padding: 10px 20px; 
            border-radius: 5px; 
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Registration Successful!</h1>
        
        <% 
            ProfileBean profile = (ProfileBean) request.getAttribute("userProfile");
            if (profile != null) {
        %>
        
        <table>
            <tr><td>Name</td> <td><%= profile.getName() %></td></tr> 
            <tr><td>Student ID</td> <td><%= profile.getStudentId() %></td></tr>
            <tr><td>Program</td> <td><%= profile.getProgram() %></td></tr>
            <tr><td>Email</td> <td><%= profile.getEmail() %></td></tr>
            <tr><td>Hobbies</td> <td><%= profile.getHobbies() %></td></tr>
            <tr><td>About Me</td> <td><%= profile.getIntro() %></td></tr>
        </table>

        <% } else { %>
            <p style="color:red">No profile data found.</p>
        <% } %>

        <br><br>
        <a href="viewProfiles.jsp">View All Profiles</a>
    </div>
</body>
</html>