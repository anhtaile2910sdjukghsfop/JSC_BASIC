<%@ page import="java.time.LocalDateTime,java.time.format.DateTimeFormatter" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Bài 3 - Ngày giờ hiện tại</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 40px; text-align: center; }
    h2 { color: #333; }
    h3 { color: #0066cc; margin-top: 20px; }
    p { margin-top: 15px; }
    a { text-decoration: none; color: #009900; }
    a:hover { text-decoration: underline; }
  </style>
</head>
<body>
  <h2>Bài 3: Hiển thị ngày giờ hiện tại</h2>
  <%
    LocalDateTime now = LocalDateTime.now();
    String ts = now.format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss"));
  %>
  <h3>⏰ <%= ts %></h3>
  <p>Nhấn <strong>F5</strong> hoặc <strong>Reload</strong> để cập nhật thời gian mới.</p>
  <p><a href="index.jsp">⬅ Về trang chủ</a></p>
</body>
</html>
