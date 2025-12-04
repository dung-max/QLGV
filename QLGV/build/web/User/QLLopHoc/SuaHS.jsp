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
                        <%
                            HocSinh_DTO hs = new HocSinh_Model().select_by_id(request.getParameter("id_hs"));
                        %>
                        <h2>Sửa thông tin học sinh</h2>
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

                                <input type="hidden" name="user" value="user"/>

                            <button type="submit" class="btn btn-primary">Lưu</button>
                        </form>
</div>
	
</div>
<%@include file="/Template/footer_user.jsp" %>
</body>
</html>