<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Bài 2 - Chẵn / Lẻ</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 40px; }
    input { width: 100px; padding: 4px; }
    button { margin-left: 10px; padding: 5px 10px; }
    h2 { color: #333; }
  </style>
</head>
<body>
  <h2>Bài 2: Kiểm tra số chẵn hay lẻ</h2>
  
  <form method="post">
    <label>Nhập số nguyên: 
      <input type="text" name="n" required>
    </label>
    <button type="submit">Kiểm tra</button>
  </form>

  <%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
      String nStr = request.getParameter("n");
      try {
        int n = Integer.parseInt(nStr.trim());
        String msg = (n % 2 == 0) ? "Đây là số chẵn" : "🔹 Đây là số lẻ";
        out.println("<h3>" + msg + "</h3>");
      } catch (NumberFormatException e) {
        out.println("<p style='color:red'>Vui lòng nhập số nguyên hợp lệ.</p>");
      }
    }
  %>

  <p><a href="index.jsp">⬅ Về trang chủ</a></p>
</body>
</html>
