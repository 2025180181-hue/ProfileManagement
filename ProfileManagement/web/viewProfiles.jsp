<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%! 
    String dbURL = "jdbc:derby://localhost:1527/studentProfiles";
    String dbUser = "app";
    String dbPass = "app";
    String driver = "org.apache.derby.jdbc.ClientDriver";
%>

<!DOCTYPE html>
<html>
<head>
    <title>All Profiles</title>
    <style>
        body { 
            font-family: Arial; 
            background: linear-gradient(to right, #51e2f5, #a28089, #ffa8B6); 
        }
        .container { 
            max-width: 900px; 
            margin: 30px auto; 
            background: white; 
            padding: 20px; 
            border-radius: 10px; 
        }
        table { 
            width: 100%; 
            border-collapse: collapse; 
            margin-top: 20px; 
        }
        th, td { 
            border: 1px solid #ddd; 
            padding: 10px; 
            text-align: left; 
        }
        th { 
            background-color: #333; 
            color: white; 
        }
        tr:nth-child(even) { 
            background-color: #f2f2f2; 
        }
        .search-box { 
            margin-bottom: 20px; 
            padding: 15px; 
            background: #eee; 
            border-radius: 5px; 
        }
        input[type="text"] { 
            padding: 8px; 
            width: 200px; 
        }
        input[type="submit"] { 
            padding: 8px 15px; 
            background: #28a745; 
            color: white; 
            border: none; 
            cursor: pointer; 
        }
        .home-btn { 
            float: right; 
            background: #007bff; 
            color: white; 
            padding: 8px 15px; 
            text-decoration: none; 
            border-radius: 4px; 
        }
    </style>
</head>
<body>

<div class="container">
    <a href="index.html" class="home-btn">Register New</a>
    <h1>Student Profiles List</h1>

    <div class="search-box">
        <form method="GET" action="viewProfiles.jsp">
            <label><b>Search by Student ID:</b></label>
            <input type="text" name="searchId" placeholder="Enter Student ID...">
            <input type="submit" value="Search">
            <a href="viewProfiles.jsp" style="margin-left:10px;">Reset</a>
        </form>
    </div>

    <table>
        <tr>
            <th>Name</th>
            <th>ID</th>
            <th>Program</th>
            <th>Email</th>
            <th>Hobbies</th>
            <th>Intro</th>
        </tr>

        <% 
            Connection conn = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            String searchId = request.getParameter("searchId");

            try {
                Class.forName(driver);
                conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
                
                String sql = "SELECT * FROM profile";
                
                if(searchId != null && !searchId.trim().isEmpty()){
                    sql += " WHERE studentId = ?";
                    ps = conn.prepareStatement(sql);
                    ps.setString(1, searchId);
                } else {
                    ps = conn.prepareStatement(sql);
                }

                rs = ps.executeQuery();

                while(rs.next()) {
        %>
            <tr>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("studentId") %></td>
                <td><%= rs.getString("program") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("hobbies") %></td>
                <td><%= rs.getString("intro") %></td>                
            </tr>
        <% 
                } 
            } catch(Exception e) {
                out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
            } finally {
                if(conn != null) conn.close();
            }
        %>
    </table>
</div>

</body>
</html>