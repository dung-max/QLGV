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
                        <li><a href="#section1">Quản lý giáo viên</a></li>
                        <li><a href="#section2">Quản lý lớp</a></li>
                        <li><a href="#section3">Quản lý môn</a></li>
                        <li><a href="#section3">Quản lý bảng điểm</a></li>
                        <li><a href="#section3">Quản lý học sinh</a></li>
                        <li><a href="#section3">Sắp thời khóa biểu</a></li>
                    </ul><br>
                </div>
                <br>
                <div class="col-sm-9">
                    <div>
                        <h2>Sửa lịch dạy cho gv</h2>
                        <form action="/QLGV/TKB_servlet" method="POST" role="form">
                        <div class="form-group">
                            <label for="">Chọn giáo viên</label>
                            
                            <%
                                TKB_DTO tkb = new TKB_Model().select_by_id(request.getParameter("id_tkb"));
                            
                            %>
                            
                            <select class="form-control" name="idgv" id="idmon" onchange="chonhs()">
                                <%
                                    GiaoVien_DTO gv = new GiaoVien_Model().select_by_id(tkb.getGV_id());%>
                                    <option selected value="<%=gv.getID_GV()%>"> <%=gv.getTenGV()%> </option>
                                    <%
                                    ArrayList<GiaoVien_DTO> ds_lop = new GiaoVien_Model().get_all();
                                    for (GiaoVien_DTO items : ds_lop) {
                                %>
                                <option value="<%=items.getID_GV()%>"><%=items.getTenGV()%></option>
                                <% } %>
                            </select>
                            <label for="">Chọn môn</label>
                            <select class="form-control" name="idmon">
                                <%
                                    MonHoc_DTO mh = new Mon_Model().select_by_id(tkb.getMon_id());
                                    %>
                                    <option selected value="<%=mh.getMon_ID()%>"><%=mh.getTenMon()%></option>
                                <%
                                    ArrayList<MonHoc_DTO> dsmon = new Mon_Model().get_all();
                                    for (MonHoc_DTO items : dsmon) {
                                %>
                                <option value="<%=items.getMon_ID()%>" ><%=items.getTenMon()%></option>
                                <% } %>
                            </select>
                            <label for="">Chọn buổi dạy</label>
                            <select class="form-control" name="buoiday">
                                <option value="<%=tkb.getBuoiDay()%>" selected><%=tkb.getBuoiDay()%></option>
                                <option value="S">Sáng</option>
                                <option value="C">Chiều</option>
                            </select>
                            <label for="">Chọn ngày dạy</label>
                            <select class="form-control" name="ngayday">
                                <option value="<%=tkb.getNgayDay()%>" selected><%=tkb.getNgayDay()%></option>
                                <option value="2">Thứ 2</option>
                                <option value="3">Thứ 3</option>
                                <option value="4">Thứ 4</option>
                                <option value="5">Thứ 5</option>
                                <option value="6">Thứ 6</option>
                                <option value="7">Thứ 7</option>
                            </select>
                                <input type="hidden" value="<%=tkb.getTKB_ID()%>" name="id_tkb"/>
                        </div>
                            <button type="submit" class="btn btn-primary">Lưu</button>
                       </form>
                           
                       
                    </div>
                </div>
            </div>
            <%@include file="/Template/footer_admin.jsp" %>
    </body>
</html>

