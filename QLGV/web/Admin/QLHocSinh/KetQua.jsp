<%-- 
    Document   : KetQua
    Created on : Nov 28, 2016, 8:02:49 AM
    Author     : TiT_TM
--%>

<%@page import="java.util.ArrayList"%>
<%@page import="Model.*"%>
<%@page import="DTO.*"%>
<%@page import="DTO.*"%>
<!DOCTYPE html>

<!DOCTYPE html>
<html lang="en">
    <%@include file="/Template/head_admin.jsp" %>
    
<body>
    <%@include file="/Template/menu_admin.jsp"%>
    <%@ page contentType="text/html; charset=UTF-8" %>
<nav class="navbar navbar-inverse visible-xs">
  <div class="container-fluid">
    <div class="navbar-header">
      <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#myNavbar">
        <span class="icon-bar"></span>
        <span class="icon-bar"></span>
        <span class="icon-bar"></span>                        
      </button>
      <a class="navbar-brand" href="#">Danh Mục Quản lý</a>
    </div>
    <div class="collapse navbar-collapse" id="myNavbar">
      <ul class="nav navbar-nav">
        <li><a href="/QLGV/Admin/QLGiaoVien/GiaoVien.jsp"">Quản lý giáo viên</a></li>
        <li><a href="/QLGV/Admin/QLLopHoc/Lop.jsp">Quản lý lớp</a></li>
        <li><a href="/QLGV/Admin/QLMonHoc/Mon.jsp">Quản lý môn</a></li>
        <li><a href="/QLGV/Admin/QLBangDiem/BangDiem.jsp">Quản lý bảng điểm</a></li>
        <li><a href="/QLGV/Admin/QLHocSinh/HocSinh.jsp">Quản lý học sinh</a></li>
        <li><a href="/QLGV/Admin/QLTKB/TKB.jsp">Sắp thời khóa biểu</a></li>
      </ul>
    </div>
  </div>
</nav>

<div class="container-fluid">
  <div class="row content">
    <div class="col-sm-3 sidenav hidden-xs">
      <h2>Danh Mục Quản lý</h2>
      <ul class="nav nav-pills nav-stacked">
        <li><a href="/QLGV/Admin/QLGiaoVien/GiaoVien.jsp"">Quản lý giáo viên</a></li>
        <li><a href="/QLGV/Admin/QLLopHoc/Lop.jsp">Quản lý lớp</a></li>
        <li><a href="/QLGV/Admin/QLMonHoc/Mon.jsp">Quản lý môn</a></li>
        <li><a href="/QLGV/Admin/QLBangDiem/BangDiem.jsp">Quản lý bảng điểm</a></li>
        <li><a href="/QLGV/Admin/QLHocSinh/HocSinh.jsp">Quản lý học sinh</a></li>
        <li><a href="/QLGV/Admin/QLTKB/TKB.jsp">Sắp thời khóa biểu</a></li>
      </ul><br>
    </div>
       <div class="col-sm-9">
           <h2>Kết quả tìm kiếm</h2>
                        <table class="table table-hover">
                            <thead>
                                <tr>
                                   <th>Mã học sinh</th>
                                    <th>Tên học sinh</th>
                                    <th>Địa chỉ</th>
                                    <th>Ngày sinh</th>
                                    <th>Điểm trung bình</th>
                                    <th>Lớp</th>
                                    <th>Tùy chọn</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    ArrayList<HocSinh_DTO> list = (ArrayList<HocSinh_DTO>)session.getAttribute("result");
                                    for(HocSinh_DTO items : list)
                                    {
                                %>
                                <tr>
                                    <td><%=items.getID_HS()%></td>
                                    <td><%=items.getTenHS()%></td>
                                    <td><%=items.getDiaChi()%></td>
                                    <td><%=items.getNgaySinh()%></td>
                                    <td><%=items.getDTB()%></td>
                                    <td><%=items.getLop_id()%></td>

                                    <td><a href="/QLGV/Admin/QLGiaoVien/Sua.jsp?id_hs=<%=items.getID_HS()%>">Sửa</a>
                                     <a href="/QLGV/HocSinh_servlet?id_hs=<%=items.getID_HS()%>">Xóa</a></td>
                        </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
    <br>
    
  </div>
</div>
    <%@include file="/Template/footer_admin.jsp" %>
</body>
</html>


