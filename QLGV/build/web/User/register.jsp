<html>
    <%@page import="DTO.GiaoVien_DTO"%>
    <%@include file="/Template/head_user.jsp" %>
    <%@page contentType="text/html" pageEncoding="UTF-8"%>
    <body>
        <div id="pageWrapper">
            <div id="header">
                <img id="logo" src="/QLGV/images/logo.png" alt="Truong Su Pham Thuc Hanh  - Đai Học An Giang" />
                <h1 id="siteTitle"> Hệ Thống Quản Lý Giao Vien </h1>
                <img id="logo2" src="/QLGV/images/logo2.png" />
            </div> <!-- End of header -->


            <div class = "group-box">
                <div class="title">Đăng ký mới</div>
                <%
                    if(session.getAttribute("register")!=null)
                    {
                        if(session.getAttribute("register")=="success")
                        {
                %><h2>Đăng ký thành công</h2><%
                        }
                         else
                        {%><h2>Đăng ký không thành công</h2><%}
                    }
                %>
                <div align="center">
                   <form action="/QLGV/GiaoVien_servlet" method="POST" role="form">
                            <legend></legend>

                            <div class="form-group">
                                <table>
                                    <tr>
                                        <td><label for="">Tên giáo viên</label></td>
                                    <td><input type="text" name="tengv" class="form-control" id="" placeholder="Thêm tên giáo viên"></td></tr>
                                    <tr>
                                    <td><label for="">Số điện thoại</label></td>
                                    <td><input type="text" name="sdt" class="form-control" id="" placeholder="Thêm sdt"></td></tr>
                                    <tr>
                                    <td><label for="">Địa chỉ</label></td>
                                    <td><input type="text" name="diachi" class="form-control" id="" placeholder="Thêm địa chỉ"></td></tr>
                                    <tr>
                                    <td><label for="">Tài khoản</label></td>
                                    <td><input type="text" name="taikhoan" class="form-control" id="" placeholder="Thêm tài khoản"></td></tr>
                                    <tr>
                                    <td><label for="">Mật khẩu</label></td>
                                    <td><input type="password" name="matkhau" class="form-control" id="" placeholder="Thêm mật khẩu"></td></tr>
                                    <tr>
                                    <td><label for="">Xác nhận mật khẩu</label></td>
                                    <td><input type="password" name="matkhau2" class="form-control" id="" placeholder="xác nhận mật khẩu"></td></tr>
                                    <input type="hidden" name="capdo" value="2"/>
                                </table>
                            </div>



                            <button type="submit" class="btn btn-primary">Đăng ký</button>
                            <button class="btn btn-primary"><a href="/QLGV/index.jsp">Đăng nhập</a></button>
                        </form>
                </div>
            </div>
        </div>
        <%@include file="/Template/footer_user.jsp" %>
    </body>
</html>