<%-- 
    Document   : EditPass
    Created on : Nov 29, 2016, 8:30:00 PM
    Author     : TiT_TM
--%>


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



<%
    GiaoVien_DTO gv = new GiaoVien_DTO();
    if(session.getAttribute("loged")!=null)
        gv = (GiaoVien_DTO)session.getAttribute("loged");

%>

<div id="hello">
    <% if(session.getAttribute("EditPass")!=null)%>
        <h2>Đổi mật khẩu thành công</h2>
	<form action="/QLGV/GiaoVien_servlet" method="post" name="frmchangepass">
		<br>		 
		<table class=frm>
		<tr> 
			<td align="right"><label for="txtoldpass">Mật khẩu cũ</label> </td>
			<td align="left"><input type="password" name="mkcu" placeholder="Old Password"> </td>
		</tr>
		<tr>
			<td align="right"> <label for="txtnewpass">Mật khẩu mới</label></td>
			 <td align="left"> <input type="password" name="mkmoi" placeholder="New Password"> <br /> </td>
		</tr>
		<tr>
			<td align="right"> <label for="txtconfirmpass">Xác nhận mật khẩu</label></td>
			 <td align="left"> <input type="password" name="mkmoi2" placeholder="Confirm Password"> <br /> </td>
		</tr>		
		<tr>
                <input value="user" name="user" type="hidden"/>
                <input value="<%=gv.getID_GV()%>" name="idgv" type="hidden"/>

		</tr>
		
		<tr>
                    <td></td>
			<td> <button type="submit" name="btnsubmit">Lưu</button>
                        <button type="button" name="btncancel"><a href="index.jsp">Quay lại trang chủ</a></button></td>
		</tr>
		</table>		 
		<br>
	</form>	
</div>
	
</div>
<%@include file="/Template/footer_user.jsp" %>
</body>
</html>
