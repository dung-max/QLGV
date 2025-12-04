<%@page import="DTO.HocSinh_DTO"%>
<%@page import="DTO.HocSinh_DTO"%>
<%@page import="DTO.BangDiem_DTO"%>
<%@page import="java.util.ArrayList"%>
<html>
    <%@page import="DTO.GiaoVien_DTO"%>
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

                                    <td><a href="/QLGV/User/QLLopHoc/SuaHS.jsp?id_hs=<%=items.getID_HS()%>">Sửa</a>
                        </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
    <br>
    
</div>
	
</div>
<%@include file="/Template/footer_user.jsp" %>
</body>
</html>