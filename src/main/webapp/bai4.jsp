<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Bài 4 - Đăng nhập đơn giản</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 40px; }
    h2 { color: #333; }
    form { margin-top: 20px; }
    input { padding: 6px; margin: 5px 0; width: 200px; }
    button { padding: 6px 14px; }
    .success { color: green; }
    .error { color: red; }
    a { text-decoration: none; color: #009900; }
    a:hover { text-decoration: underline; }
  </style>
</head>
<body>
  <h2>Bài 4: Đăng nhập đơn giản</h2>
  
  <form method="post">
    <label>Tên đăng nhập:<br>
      <input type="text" name="username" required>
    </label><br><br>
    
    <label>Mật khẩu:<br>
      <input type="password" name="password" required>
    </label><br><br>
    
    <button type="submit">Đăng nhập</button>
  </form>

  <%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
      String u = request.getParameter("username").trim();
      String p = request.getParameter("password").trim();

      if ("admin".equals(u) && "123".equals(p)) {
        out.println("<h3 class='success'>Đăng nhập thành công!</h3>");
      } else {
        out.println("<h3 class='error'>Tên đăng nhập hoặc mật khẩu không đúng.</h3>");
      }
    }
  %>

  <p><a href="index.jsp">⬅ Về trang chủ</a></p>
</body>
</html>
