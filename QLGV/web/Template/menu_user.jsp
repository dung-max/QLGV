<%-- 
    Document   : menu_user
    Created on : Nov 29, 2016, 2:40:50 PM
    Author     : TiT_TM
--%>

<%@page import="DTO.GiaoVien_DTO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<div id="nav">
                <div  id="menu" >
                    <a href="/QLGV/User/index.jsp">Trang chủ</a> |
                    <a href="/QLGV/User/QLLopHoc/TimKiemHS.jsp">Tìm kiếm</a>	|
                    <a href="/QLGV/User/GioiThieu.jsp">Giới thiệu</a>	|
                    <%
                        
                       if (session.getAttribute("loged") != null) {
                                        
                    %>
                    <a href="/QLGV/GiaoVien_servlet?logout=true">Đăng xuất</a>	|
                    <% } else { %>
                    <a href="/QLGV/index.jsp">Đăng nhập</a>	|
                    <a href="#">Đăng ký</a>	|
                    <% response.sendRedirect("/QLGV/index.jsp");  }%>
                </div>
                <div  id="login" >
                    
                </div>
            </div> <!-- End of Navigation menu -->