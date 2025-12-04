

<%@page import="java.util.ArrayList"%>
<%@page import="Model.*"%>
<%@page import="DTO.*"%>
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
                        <%
                            HocSinh_DTO hs = new HocSinh_Model().select_by_id(request.getParameter("id_hs"));
                        %>
                        <h2>Thêm mới học sinh</h2>
                        <form action="/QLGV/HocSinh_servlet" method="POST" role="form">
                            <legend></legend>

                            <div class="form-group">
                                <label for="">Tên học sinh</label>
                                <input type="text" name="tenhs" value="<%=hs.getTenHS()%>" class="form-control" id="" placeholder="Thêm tên học sinh">
                                <label for="">Ngày sinh</label>
                                <input type="date" name="ngaysinh" value="<%=hs.getNgaySinh()%>" class="form-control" id="" placeholder="Ngày sinh">
                                <label for="">Địa chỉ</label>
                                <input type="text" name="diachi" value="<%=hs.getDiaChi()%>" class="form-control" id="" placeholder="Thêm địa chỉ">
                                <label for="">Điểm trung bình</label>
                                <input type="number" name="dtb" value="<%=hs.getDTB()%>" class="form-control" id="" placeholder="Thêm tài khoản">
                                <label for="">Chọn lớp</label>
                                <select class="form-control" name="idlop" selected="<%=hs.getLop_id()%>">
                                    <%
                                    ArrayList<Lop_DTO> ds_lop = new Lop_Model().get_all();
                                    for(Lop_DTO items : ds_lop)
                                    {
                                %>
                                <option value="<%=items.getLop_ID()%>"><%=items.getTenLop()%></option>
                                <% } %>
                                </select>
                                
                            </div>



                            <button type="submit" class="btn btn-primary">Thêm mới</button>
                        </form>
                        <form action="/QLGV/HocSinh_servlet" method="POST" role="form">
                            <legend>Tìm kiếm</legend>

                            <div class="form-group">
                                <label for="">Nhập thông tin cần tìm</label>
                                <input type="text" name="search" class="form-control" id="" placeholder="Nhập tên lớp hoặc sỉ số">
                            </div>
                            <button type="submit" class="btn btn-primary">Tìm</button>
                        </form>
                    </div>
                </div>
            </div>
            <%@include file="/Template/footer_admin.jsp" %>
    </body>
</html>

