<%@page import="java.util.ArrayList"%>
<%@page import="DTO.Lop_DTO"%>
<%@page import="Model.*"%>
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
                <br>
                <div class="col-sm-9">
                    <div>
                        <h2>Thêm mới lớp học</h2>
                        <form action="/QLGV/Lop_servlet" method="POST" role="form">
                            <legend></legend>

                            <div class="form-group">
                                <label for="">Tên lớp</label>
                                <input type="text" name="tenlop" class="form-control" id="" placeholder="Thêm tên lớp">
                                <label for="">Sỉ số</label>
                                <input type="text" name="siso" class="form-control" id="" placeholder="Thêm tên lớp">
                            </div>



                            <button type="submit" class="btn btn-primary">Thêm mới</button>
                        </form>
                        <form action="/QLGV/Lop_servlet" method="POST" role="form">
                            <legend>Tìm kiếm</legend>

                            <div class="form-group">
                                <label for="">Nhập thông tin cần tìm</label>
                                <input type="text" name="search" class="form-control" id="" placeholder="Nhập tên lớp hoặc sỉ số">
                            </div>
                            <button type="submit" class="btn btn-primary">Tìm</button>
                        </form>
                    </div>
                    <div>
                        <table class="table table-hover">
                            <thead>
                                <tr>
                                    <th>Mã lớp</th>
                                    <th>Tên Lớp</th>
                                    <th>Sỉ số</th>
                                    <th>Tùy chọn</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    ArrayList<Lop_DTO> list = new Lop_Model().get_all();
                                    for(Lop_DTO items : list)
                                    {
                                %>
                                <tr>
                                    <td><%=items.getLop_ID()%></td>
                                    <td><%=items.getTenLop()%></td>
                                    <td><%=items.getSiSo()%></td>
                                    <td><a href="/QLGV/Admin/QLLopHoc/Sua.jsp?id_lop=<%=items.getLop_ID()%>">Sửa</a>
                                     <a href="/QLGV/Lop_servlet?id_lop=<%=items.getLop_ID()%>">Xóa</a></td>
                        </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <%@include file="/Template/footer_admin.jsp" %>
    </body>
</html>

