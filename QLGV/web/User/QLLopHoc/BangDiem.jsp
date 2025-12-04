<%@page import="Model.*"%>
<%@page import="DTO.*"%>
<%@page import="java.util.ArrayList"%>
<html>
    <%@page import="DTO.*"%>
    <%@include file="/Template/head_user.jsp" %>
<body>
        <div id="pageWrapper">
            <div id="header">
                <img id="logo" src="/QLGV/images/logo.png" alt="Truong Su Pham Thuc Hanh  - Đai Học An Giang" />
                <h1 id="siteTitle"> Hệ Thống Quản Lý Giao Vien </h1>
                <img id="logo2" src="/QLGV/images/logo2.png" />
            </div> <!-- End of header -->

            <%@include file="/Template/menu_user.jsp" %>

            <div id="contentWrapper" >

                <div id="leftSide" >
                    <div class="group-box" id="danhmuc">
                        <div class="title">DANH MỤC</div>
                        <div class="group-box-content">
                            <ul>
                                <li> <img id="" src="/QLGV/images/edit.png" /><a href="/QLGV/User/index.jsp"> </a>Trang chủ </li>
                                <li> <img id="#" src="/QLGV/images/edit.png" /><a href="/QLGV/User/QLLopHoc/HocSinh.jsp">Quản lý lớp</a> </li>
                                <li> <img id="#" src="/QLGV/images/edit.png" /><a href="/QLGV/User/QLLopHoc/BangDiem.jsp">Quản bảng điểm</a> </li>
                                <li> <img id="" src="/QLGV/images/edit.png" /><a href="/QLGV/User/QLLopHoc/TimKiemHS.jsp">Tìmkiếm</a> </li>
                                <li> <img id="#" src="/QLGV/images/edit.png" /><a href="/QLGV/User/XemTKB/TKB.jsp">Lịch giảng dạy</a> </li>
                                <li> <img id="#" src="/QLGV/images/edit.png" /><a href="/QLGV/User/EditPass.jsp">Đổi mật khẩu</a> </li>
                            </ul>
                        </div>
                    </div>
                    <div class="group-box">
                        <div class="title">Liên kết</div>
                        <div class="group-box-content">
                            <ul>
                                <li> <a href="#">Đại Học An Giang</a> </li>
                                <li> <a href="#">Sở Giáo Dục</a> </li>
                            </ul>
                        </div>
                    </div>
                </div> <!-- End of Left Side -->
                <div id="mainContent">


<%@page contentType="text/html" pageEncoding="UTF-8"%>





<div id="hello">
	<div class="group-box">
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
                                <input type="hidden" name="user" values ="user"/>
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
                                            
                                        </td>
                                    </tr>
                                    <% }%>
                                </tbody>
                            </table>
                        </div>
</div>
	
</div>
<%@include file="/Template/footer_user.jsp" %>
</body>
</html>