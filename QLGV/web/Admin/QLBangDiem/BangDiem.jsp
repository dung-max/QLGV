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
                        <h2>Thêm bảng điểm mới</h2>
                        <form action="/QLGV/BangDiem_servlet" method="POST" role="form">
                        <div class="form-group">
                            <label for="">Chọn lớp</label>
                            <select class="form-control" name="idlop" id="idmon" onchange="chonhs()">
                                <%
                                    ArrayList<Lop_DTO> ds_lop = new Lop_Model().get_all();
                                    for (Lop_DTO items : ds_lop) {
                                %>
                                <option value="<%=items.getLop_ID()%>"><%=items.getTenLop()%></option>
                                <% } %>
                            </select>
                            <label for="">Chọn môn</label>
                            <select class="form-control" name="idmon">
                                <%
                                    ArrayList<MonHoc_DTO> dsmon = new Mon_Model().get_all();
                                    for (MonHoc_DTO items : dsmon) {
                                %>
                                <option value="<%=items.getMon_ID()%>"><%=items.getTenMon()%></option>
                                <% } %>
                            </select>
                            <label for="">Chọn học sinh</label>
                            <select class="form-control" name="idhs">
                                <%ArrayList<HocSinh_DTO> ds_hs = new HocSinh_Model().get_all();
                                    for (HocSinh_DTO items : ds_hs) {
                                %>
                                <option value="<%=items.getID_HS()%>"><%=items.getTenHS()%> Lớp: <%=items.getLop_id()%></option>
                                <% } %>
                            </select>
                        </div>
                            <button type="submit" class="btn btn-primary">Thêm mới</button>
                       </form>
                            <form action="/QLGV/BangDiem_servlet" method="POST" role="form">
                            <legend>Lọc theo lớp</legend>

                            <div class="form-group">
                                <label for="">Chọn lớp</label>
                                <select class="form-control" name="search" id="idmon">
                                <%
                                    
                                    for (Lop_DTO items : ds_lop) {
                                %>
                                <option value="<%=items.getLop_ID()%>"><%=items.getTenLop()%></option>
                                <% } %>
                            </select>
                            </div>
                            <button type="submit" class="btn btn-primary">Lọc</button>
                        </form>
                        </div>
                        <div>
                            <table class="table table-hover">
                                <thead>
                                    <tr>
                                        <th>Tên học sinh</th>
                                        <th>Lớp</th>
                                        <th>Môn học</th>
                                        <th>Điểm</th>
                                        <th>Tùy chọn</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%
                                        ArrayList<BangDiem_DTO> list_bd = new BangDiem_Model().get_all();
                                        for (BangDiem_DTO items : list_bd) {
                                    %>
                                    <tr>
                                        <td><%=items.getHS_id()%></td>
                                        <td><%=items.getLop_id()%></td>
                                        <td><%=items.getMon_id()%></td>
                                        <td><%=items.getDiem()%></td>
                                        <td><a href="/QLGV/Admin/QLBangDiem/Sua.jsp?id_bd=<%=items.getBD_ID()%>">Sửa</a>
                                            <a href="/QLGV/BangDiem_servlet?id_bd=<%=items.getBD_ID()%>">Xóa</a>
                                        </td>
                                    </tr>
                                    <% }%>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
            <%@include file="/Template/footer_admin.jsp" %>
    </body>
</html>

