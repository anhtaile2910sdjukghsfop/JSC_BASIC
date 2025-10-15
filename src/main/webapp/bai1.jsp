<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Bài 1 - Tính tổng</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 40px; }
    input { width: 100px; padding: 4px; }
    button { margin-top: 10px; padding: 5px 12px; }
    h2 { color: #333; }
  </style>
</head>
<body>
  <h2>Bài 1: Tính tổng hai số</h2>
  
  <form method="post">
    <label>Số a: <input type="text" name="a" required></label><br><br>
    <label>Số b: <input type="text" name="b" required></label><br><br>
    <button type="submit">Tính tổng</button>
  </form>

  <%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
      String aStr = request.getParameter("a");
      String bStr = request.getParameter("b");
      try {
        int a = Integer.parseInt(aStr.trim());
        int b = Integer.parseInt(bStr.trim());
        int sum = a + b;
        out.println("<h3>Kết quả: " + a + " + " + b + " = " + sum + "</h3>");
      } catch (NumberFormatException e) {
        out.println("<p style='color:red'>Vui lòng nhập số nguyên hợp lệ.</p>");
      }
    }
  %>

  <p><a href="index.jsp">⬅ Về trang chủ</a></p>
</body>
</html>
