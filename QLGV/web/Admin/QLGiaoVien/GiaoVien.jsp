<%@page import="java.util.ArrayList"%>
<%@page import="DTO.*"%>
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
                        <h2>Thêm mới giáo viên</h2>
                        <form action="/QLGV/GiaoVien_servlet" method="POST" role="form">
                            <legend></legend>

                            <div class="form-group">
                                <label for="">Tên giáo viên</label>
                                <input type="text" name="tengv" class="form-control" id="" placeholder="Thêm tên giáo viên">
                                <label for="">Số điện thoại</label>
                                <input type="text" name="sdt" class="form-control" id="" placeholder="Thêm sdt">
                                <label for="">Địa chỉ</label>
                                <input type="text" name="diachi" class="form-control" id="" placeholder="Thêm địa chỉ">
                                <label for="">Tài khoản</label>
                                <input type="text" name="taikhoan" class="form-control" id="" placeholder="Thêm tài khoản">
                                <label for="">Mật khẩu</label>
                                <input type="password" name="matkhau" class="form-control" id="" placeholder="Thêm mật khẩu">
                                <label for="">Cấp độ</label>
                                <select class="form-control" name="capdo">
                                    <option value="1">Admin</option>
                                    <option value="2">User</option>
                                </select>
                            </div>



                            <button type="submit" class="btn btn-primary">Thêm mới</button>
                        </form>
                        <form action="/QLGV/GiaoVien_servlet" method="POST" role="form">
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
                                    <th>Mã giáo viên</th>
                                    <th>Tên giáo viên</th>
                                    <th>Số điện thoạt</th>
                                    <th>Địa chỉ</th>
                                    <th>Tài khoản</th>
                                    <th>Mật Khẩu</th>
                                    <th>Cấp độ</th>
                                    <th>Tùy chọn</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    ArrayList<GiaoVien_DTO> list = new GiaoVien_Model().get_all();
                                    for(GiaoVien_DTO items : list)
                                    {
                                %>
                                <tr>
                                    <td><%=items.getID_GV()%></td>
                                    <td><%=items.getTenGV()%></td>
                                    <td><%=items.getSDT()%></td>
                                    <td><%=items.getDiaChi()%></td>
                                    <td><%=items.getTaiKhoan()%></td>
                                    <td><%=items.getMatKhau()%></td>
                                    <td><%=items.getCapDo()%></td>
                                    <td><a href="/QLGV/Admin/QLGiaoVien/Sua.jsp?id_gv=<%=items.getID_GV()%>">Sửa</a>
                                     <a href="/QLGV/GiaoVien_servlet?id_gv=<%=items.getID_GV()%>">Xóa</a></td>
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

