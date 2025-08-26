<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Color Session Login</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 40px; }
    .card { max-width: 480px; padding: 24px; border: 1px solid #ddd; border-radius: 12px; }
    input[type=text] { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 8px; }
    button { padding: 10px 16px; border: 0; border-radius: 8px; cursor: pointer; }
    .btn { background: #222; color: #fff; }
    .hint { color: #555; font-size: 14px; margin-top: 6px; }
    .links a { margin-right: 12px; }
  </style>
</head>
<body>
  <div class="card">
    <h2>Login with a Color</h2>
    <p>Enter <strong>red</strong> or <strong>blue</strong>. Any other color will not create a session.</p>
    <form method="post" action="<%=request.getContextPath()%>/login">
      <label for="color">Color</label><br/>
      <input id="color" name="color" type="text" placeholder="red or blue" required />
      <div class="hint">Only <em>red</em> or <em>blue</em> are allowed.</div>
      <br/>
      <button class="btn" type="submit">Submit</button>
    </form>
    <p class="links" style="margin-top:16px;">
      <a href="<%=request.getContextPath()%>/result.jsp">Check current session</a>
      <a href="<%=request.getContextPath()%>/logout">Logout</a>
    </p>
  </div>
</body>
</html>
