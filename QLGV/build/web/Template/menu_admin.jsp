<%-- 
    Document   : menu_admin.jsp
    Created on : Nov 28, 2016, 7:55:21 AM
    Author     : TiT_TM
--%>

<%@page import="DTO.GiaoVien_DTO"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<nav class="navbar navbar-inverse">
    <div class="container-fluid">
        <div class="navbar-header">
            <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#myNavbar">
                <span class="icon-bar"></span>
                <span class="icon-bar"></span>
                <span class="icon-bar"></span>                        
            </button>
            <a class="navbar-brand" href="index.jsp">Trang QLGV</a>
        </div>
        <div class="collapse navbar-collapse" id="myNavbar">
            <ul class="nav navbar-nav">
                <li class="active"><a href="index.jsp">Trang Chủ</a></li>
                <li><a href="#">Giới thiệu</a></li>
                <li><a href="#">Tin tức</a></li>
                <li><a href="#">Liên hệ</a></li>
            </ul>
            <ul class="nav navbar-nav navbar-right">
                <%
                  
                    GiaoVien_DTO gv = new GiaoVien_DTO();
                    if (session.getAttribute("loged") != null) {
                        gv = (GiaoVien_DTO) session.getAttribute("loged");
                        if (gv.getCapDo() == 2) {
                            response.sendRedirect("/QLGV/User/index.jsp");
                            return;
                        }}
                %>
                <li><a href="/QLGV/GiaoVien_servlet?logout=true"><span class="glyphicon glyphicon-log-in"></span> Logout</a></li>
            </ul>
        </div>
    </div>
</nav>