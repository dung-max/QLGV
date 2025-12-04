<html>
    <%@include file="Template/head_user.jsp" %>
<body>
        <div id="pageWrapper">
            <div id="header">
                <img id="logo" src="images/logo.png" alt="Truong Su Pham Thuc Hanh  - Đai Học An Giang" />
                <h1 id="siteTitle"> Hệ Thống Quản Lý Giao Vien </h1>
                <img id="logo2" src="images/logo2.png" />
            </div> <!-- End of header -->

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div class="group-box">
	<form action="/QLGV/GiaoVien_servlet" method="post" name="frmLogin">
		<br>		 
		<table class=frm>
		<tr> 
			<td align="right"><label for="txtTenDangNhap"> Tên Đăng nhập: </label> </td>
			<td align="left"><input type="text" name="username" placeholder="Tên đăng nhập"> </td>
		</tr>
		<tr>
			<td align="right"> <label for="txtMatKhau"> Mật khẩu: </label></td>
			 <td align="left"> <input type="password" name="password" placeholder="Mật khẩu"> <br /> </td>
		</tr>		
		<tr>
                <input type="hidden" name="login" value="login"/>
		</tr>
		
		<tr>
			<td> &nbsp; </td> 
			<td> <button type="submit" name="btnDangNhap" class="btn" >Đăng nhập</button>
                        <button  name="btnDangNhap" class="btn" ><a href="/QLGV/User/register.jsp">Đăng ký</a></button></td>
		</tr>

		</table>		 
		<br>
	</form>	
</div>



	
</div>
<%@include file="Template/footer_user.jsp" %>
</body>
</html>