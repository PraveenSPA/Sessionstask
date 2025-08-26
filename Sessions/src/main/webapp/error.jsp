<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Session Not Created</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 40px; }
    .card { max-width: 480px; padding: 24px; border: 1px solid #f1c0c0; background: #fff6f6; border-radius: 12px; }
    .warn { color: #a33; }
  </style>
</head>
<body>
  <div class="card">
    <h2 class="warn">Session Not Created ❌</h2>
    <p>Only <strong>red</strong> or <strong>blue</strong> are allowed. Try again.</p>
    <p><a href="<%=request.getContextPath()%>/">Back to form</a></p>
  </div>
</body>
</html>
