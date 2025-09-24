<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Lấy dữ liệu từ form
    String msv = request.getParameter("msv");
    String matkhau = request.getParameter("matkhau");

    // Tài khoản mẫu (bạn thay bằng tài khoản của bạn nếu muốn test)
    String msvDung = "21T1020529";
    String mkDung = "Tn002103@@@";

    if(msv != null && matkhau != null 
        && msv.equals(msvDung) && matkhau.equals(mkDung)) {
        // Nếu đúng thì chuyển sang trang tín chỉ thật
        response.sendRedirect("https://student.husc.edu.vn/News");
    } else {
        // Nếu sai thì quay về trang TSV.jsp kèm lỗi
        request.setAttribute("err", "Thông tin đăng nhập không đúng!");
        request.setAttribute("msv", msv); // Giữ lại msv để người dùng không phải nhập lại
        request.getRequestDispatcher("TSV.jsp").forward(request, response);
    }
%>
