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
                        <form action="/QLGV/BangDiem_servlet" method="POST" role="form">
                        <div class="form-group">
                            <%
                                BangDiem_DTO bd = new BangDiem_Model().select_by_id(request.getParameter("id_bd"));
                                Lop_DTO lop = new Lop_Model().select_by_id(bd.getLop_id());
                                MonHoc_DTO mon = new Mon_Model().select_by_id(bd.getMon_id());
                                HocSinh_DTO hs = new HocSinh_Model().select_by_id(bd.getHS_id());
                            %>
                                <input type="hidden" name="id_bd" class="form-control" value="<%=bd.getBD_ID()%>" id="" placeholder="Thêm tên lớp">
                                <label for="">Tên học sinh</label>
                                <input type="text" name="" class="form-control" value="<%=hs.getTenHS()%>" id="" placeholder="Thêm tên học sinh">
                                <input type="hidden" name="idhs" class="form-control" value="<%=hs.getID_HS()%>" id="" placeholder="Thêm tên lớp">
                                <label for="">Lớp</label>
                                <input type="text" name="" class="form-control" value="<%=lop.getTenLop()%>" id="" placeholder="Thêm tên lớp">
                                <input type="hidden" name="idlop" class="form-control" value="<%=lop.getLop_ID()%>" id="" placeholder="Thêm tên lớp">
                                <label for="">Môn</label>
                                <input type="text" name="" class="form-control" value="<%=mon.getTenMon()%>" id="" placeholder="Thêm tên môn">
                                <input type="hidden" name="idmon" class="form-control" value="<%=mon.getMon_ID()%>" id="" placeholder="Thêm tên lớp">
                                <label for="">Điểm</label>
                                <input type="text" name="diem" class="form-control" value="<%=bd.getDiem()%>" id="" placeholder="Thêm điểm">
                               
                        </div>
                            <button type="submit" class="btn btn-primary">Lưu</button>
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
                                        <td><a href="/QLGV/Admin/QLBangDiem/Sua.jsp?id_bd=<%=items.getDiem()%>">Sửa</a></td>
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

