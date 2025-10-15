<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Bài 6 - Hình chữ nhật</title></head>
<body>
  <h2>Bài 6: Tính chu vi và diện tích hình chữ nhật</h2>
  <form method="post">
    Chiều dài: <input type="text" name="dai" /> <br/><br/>
    Chiều rộng: <input type="text" name="rong" /> <br/><br/>
    <button type="submit">Tính</button>
  </form>
  <%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
      try {
        double dai = Double.parseDouble(request.getParameter("dai"));
        double rong = Double.parseDouble(request.getParameter("rong"));
        if (dai <= 0 || rong <= 0) {
          out.println("<p style='color:red'>Chiều dài và rộng phải lớn hơn 0.</p>");
        } else {
          double cv = 2 * (dai + rong);
          double dt = dai * rong;
          out.println("<h3>Chu vi: " + cv + "</h3>");
          out.println("<h3>Diện tích: " + dt + "</h3>");
        }
      } catch (Exception e) {
        out.println("<p style='color:red'>Vui lòng nhập số hợp lệ.</p>");
      }
    }
  %>
  <p><a href="index.jsp">Về trang chủ</a></p>
</body>
</html>
