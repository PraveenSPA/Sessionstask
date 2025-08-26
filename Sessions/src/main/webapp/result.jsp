<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true" %>
<%
  String color = (String) session.getAttribute("color");
  if (color == null) {
    response.sendRedirect("error.jsp");
    return;
  }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Color Session Result</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 40px; }
    .card { max-width: 480px; padding: 24px; border: 1px solid #ddd; border-radius: 12px; }
    .color { font-weight: bold; text-transform: uppercase; }
  </style>
</head>
<body>
  <div class="card">
    <h2>Session Verified ✅</h2>
    <p>You are logged in with <span class="color" style="color:<%=color%>;"><%=color%></span> color.</p>
    <p>
      <a href="<%=request.getContextPath()%>/">Back to form</a> |
      <a href="<%=request.getContextPath()%>/logout">Logout</a>
    </p>
  </div>
</body>
</html>
