<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="CSS/TSV.css">
</head>
<body style=" background: url(Img/Login_bg_lg.png) repeat-x;" >
 <div class="login-page">
        <div class="login">
            <div class="login-left">
                <img src="Img/Logo-ko-nen.png" alt="" class="login-left-logo">
                <img src="Img/image1.png" alt="" class="login-left-img">
            </div>
            <div class="login-form-col">
                <!-- action trỏ tới trang xử lý -->
                <form action="XuLyDangNhap.jsp" method="post" class="login-form">
    <img src="Img/logo-small.png" alt="" class="login-form-logo">
    <h2 class="login-form__title">SINH VIÊN</h2>
    
    <div class="input-box">
        <label for="loginID">Mã sinh viên:</label>
        <input type="text" id="loginID" name="msv" class="form-input"
               value="<%= request.getAttribute("msv") == null ? "" : (String)request.getAttribute("msv") %>" 
               required />
    </div>
    <div class="input-box">
        <label for="password">Mật khẩu:</label>
        <input type="password" id="password" name="matkhau" class="form-input" required />
    </div>

    <div class="input-box">
        <% 
            String err = (String)request.getAttribute("err");
            if(err != null){ 
        %>
            <span class="text-danger"><%= err %></span>
        <% } else { %>
            <span style="display:block;height:22px"></span>
        <% } %>
    </div>

    <button class="btn-login" type="submit">Đăng nhập</button>
</form>
            </div>
        </div>

        <footer>
            <div class="footer-text">
                <p><a href="http://husc.edu.vn" target="_blank">Trường Đại học Khoa học, Đại học Huế</a></p>
            </div>
            <div class="footer-text">
                <p><span class="text-home"></span> 77 Nguyễn Huệ, Thành phố Huế, Phường Phú Nhuận, Quận Thuận Hóa, Thành phố Huế</p>
            </div>
            <div class="footer-text">
                <p><span class="text-phone"></span> Điện thoại: (+84) 0234.3823290 – Fax: (+84) 0234.3824901</p>
            </div>
        </footer>

        

    </div>
</body>
</html>