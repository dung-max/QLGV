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
	<div align="center">
	<div class="title">Giới thiệu </div>
	
	 <h3>Cổng thông tin điện tử THPT TH Sư phạm.</h3> 
	 
	 <p>
	 </div>
         <div>Trường Phổ thông Thực hành Sư phạm thuộc hệ thống giáo dục quốc dân vừa làm chức năng của một trường học phổ thông vừa được chọn làm cơ sở thực hành của một trường Sư phạm. Vì vậy, trường Phổ thông Thực hành Sư phạm có 3 nhiệm vụ trọng tâm:

             <br>+ Một là: Trường Phổ thông Thực hành Sư phạm thuộc hệ thống giáo dục quốc dân vừa làm chức năng của một trường học và giáo dục theo kế hoạch, mục tiêu, chương trình giáo dục phổ thông quy định, vừa đảm nhận chức năng thực hành sư phạm cho trường Đại học An Giang.

<br>+ Hai là: Tổ chức các hoạt động kiến tập, thực tập theo yêu cầu về đào tạo giáo viên phổ thông về đổi mới phương pháp dạy học.

<br>+ Ba là: Tổ chức các hoạt động chuyển giao và nghiên cứu khoa học giáo dục.

<br>Để thực hiện tốt 3 nhiệm vụ trọng tâm đó, trường cần phải hội đủ các điều kiện:

<br>- Là một trường trọng điểm của địa phương có đội ngũ cán bộ quản lí năng động, sáng tạo, có đội ngũ giáo viên đồng bộ và có kinh nghiệm sư phạm, có cơ sở vật chất, trang thiết bị hiện đại, tiên tiến đảm bảo cho quá trình dạy và học, giáo dục và hoạt động thực hành sư phạm của sinh viên đạt được.

<br>- Là một cơ sở giáo dục áp dụng thành công các quy luật tâm lý chung và đặc thù của con người nói chung và đặc biệt là đối với lứa tuổi học đường nói riêng, cùng với những kinh nghiệm giáo dục và quy luật giáo dục để hình thành một không gian văn hóa trong giảng dạy, học tập, trong giao tiếp và ứng xử, trong quan hệ giữa con người với môi trường của tất cả các thành viên trong nhà trường.

<br>- Quyết định thành lập trường Phổ thông Thực hành Sư phạm của Ủy ban Nhân dân Tỉnh là một trường có nhiều cấp học từ Tiểu học đến trung học Phổ thông, là một hệ thống giáo dục phổ thông hoàn chỉnh nhằm hướng tới mục tiêu:

<br>+ Một là: Phát triển hài hòa giữa trí lực – nhân cách – văn hóa – tài năng và sức khỏe.

<br>+ Hai là: Học lực bền vững, tự tin và giàu cá tính.

<br>+ Ba là: Cá thể hóa trong giáo dục và tập thể hóa trong hoạt động.

<br>+ Bốn là: Có khả năng tự phát triển.

<br>- Để đạt được các mục tiêu trong năm học 2008-2009, trường Phổ thông Thực hành Sư phạm còn rất nhiều việc phải làm và phải làm một cách quyết liệt, đó là:

<br>* Xây dựng cơ sở vật chất kỹ thuật đáp ứng được yêu cầu.

<br>* Xây dựng và bồi dưỡng đội ngũ, trước hết là năng lực giáo dục, phương pháp giáo dục thông qua các dự án như: TRIG, các kỳ đào tạo ngắn hạn, tham quan học tập ở các trường tiên tiến…

<br>* Xây dựng hành lang pháp lý trong hoạt động dạy và học giáo dục và thực hành sư phạm để ngay từ năm học đầu trường đã đi vào nề nếp.

<br>- Để làm được điều đó trước hết nhà trường mong muốn:

<br>* Nhận được sự ủng hộ, đồng tình của Tỉnh ủy, Ủy ban Nhân dân các cấp, Sở Giáo dục Đào tạo, trường Đại học An Giang, các trưởng ban và đặc biệt là nhân dân tỉnh nhà.

<br>* Nhận được sự đầu tư thích đáng về con người và tài chính đảm bảo đáp ứng được các tiêu chí của một trường thực hành nhiều cấp học và đúng với tiến độ thời gian.

<br>* Thay cho lời kết luận: Với chức năng, mục tiêu và nhiệm vụ hết sức nặng nề, trường phổ thông Thực hành Sư phạm là loại hình trường chuyên biệt, xứng đáng hứa hẹn đào tạo nên những lớp thanh niên tài năng.

 

<br>(Trường PT Thực hành Sư phạm)

</div>
</div>
	
</div>
<%@include file="/Template/footer_user.jsp" %>
</body>
</html>