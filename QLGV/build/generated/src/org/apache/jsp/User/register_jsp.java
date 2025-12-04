package org.apache.jsp.User;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import DTO.GiaoVien_DTO;
import DTO.GiaoVien_DTO;

public final class register_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  static {
    _jspx_dependants = new java.util.ArrayList<String>(3);
    _jspx_dependants.add("/Template/head_user.jsp");
    _jspx_dependants.add("/Template/menu_user.jsp");
    _jspx_dependants.add("/Template/footer_user.jsp");
  }

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("<html>\n");
      out.write("    \n");
      out.write("    ");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<!doctype html>\n");
      out.write("\n");
      out.write("    <head>\n");
      out.write("\n");
      out.write("        <title>Cổng thông tin giáo viên</title>\n");
      out.write("        <meta charset=\"utf-8\">\n");
      out.write("        <meta name=\"keywords\" content=\"\" />\n");
      out.write("        <meta name=\"description\" content=\"\" />\n");
      out.write("        <link rel=\"stylesheet\" type=\"text/css\" href=\"/QLGV/Style/style.css\" />\n");
      out.write("        <link rel=\"shortcut icon\" href=\"favicon.ico\" type=\"image/x-icon\" />\n");
      out.write("        <script type=\"text/javascript\" src=\"/QLGV/JS/jquery.js\"></script>\n");
      out.write("        <script type=\"text/javascript\" src=\"/QLGV/JS/script.js\"></script>\n");
      out.write("        <script type=\"text/javascript\" src=\"/QLGV/JS/jquery-ui-1.10.2.custom.js\"></script>\n");
      out.write("        <link rel=\"stylesheet\" \thref=\"/QLGV/Style/ui-lightness/jquery-ui-1.10.2.custom.css\" />\n");
      out.write("        <!-- \t<link rel=\"stylesheet\" \thref=\"css/jmetro/jquery-ui-1.10.2.custom.css\" /> -->\n");
      out.write("\n");
      out.write("    </head>\n");
      out.write("    \n");
      out.write("\n");
      out.write("\n");
      out.write("    \n");
      out.write("    <body>\n");
      out.write("        <div id=\"pageWrapper\">\n");
      out.write("            <div id=\"header\">\n");
      out.write("                <img id=\"logo\" src=\"images/logo.png\" alt=\"Truong Su Pham Thuc Hanh  - Đai Học An Giang\" />\n");
      out.write("                <h1 id=\"siteTitle\"> Hệ Thống Quản Lý Giao Vien </h1>\n");
      out.write("                <img id=\"logo2\" src=\"images/logo2.png\" />\n");
      out.write("            </div> <!-- End of header -->\n");
      out.write("\n");
      out.write("            ");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<div id=\"nav\">\n");
      out.write("                <div  id=\"menu\" >\n");
      out.write("                    <a href=\"#\">Trang chủ</a> |\n");
      out.write("                    <a href=\"#\">Tìm kiếm</a>\t|\n");
      out.write("                    <a href=\"#\">Giới thiệu</a>\t|\n");
      out.write("                    ");

                        if(session.getAttribute("loged")!=null){
                            
                        
                    
      out.write("\n");
      out.write("                    <a href=\"/QLGV/GiaoVien_servlet?logout=true\">Đăng xuất</a>\t|\n");
      out.write("                    ");
 } else { 
      out.write("\n");
      out.write("                    <a href=\"/QLGV/index.jsp\">Đăng nhập</a>\t|\n");
      out.write("                    <a href=\"#\">Đăng ký</a>\t|\n");
      out.write("                    ");
 }
      out.write("\n");
      out.write("                </div>\n");
      out.write("                <div  id=\"login\" >\n");
      out.write("                    \n");
      out.write("                </div>\n");
      out.write("            </div> <!-- End of Navigation menu -->");
      out.write("\n");
      out.write("\n");
      out.write("            <div class = \"group-box\">\n");
      out.write("                <div class=\"title\">Đăng ký mới</div>\n");
      out.write("                <div align=\"center\">\n");
      out.write("                   <form action=\"/QLGV/GiaoVien_servlet\" method=\"POST\" role=\"form\">\n");
      out.write("                            <legend></legend>\n");
      out.write("\n");
      out.write("                            <div class=\"form-group\">\n");
      out.write("                                <label for=\"\">Tên giáo viên</label>\n");
      out.write("                                <input type=\"text\" name=\"tengv\" class=\"form-control\" id=\"\" placeholder=\"Thêm tên giáo viên\">\n");
      out.write("                                <label for=\"\">Số điện thoại</label>\n");
      out.write("                                <input type=\"text\" name=\"sdt\" class=\"form-control\" id=\"\" placeholder=\"Thêm sdt\">\n");
      out.write("                                <label for=\"\">Địa chỉ</label>\n");
      out.write("                                <input type=\"text\" name=\"diachi\" class=\"form-control\" id=\"\" placeholder=\"Thêm địa chỉ\">\n");
      out.write("                                <label for=\"\">Tài khoản</label>\n");
      out.write("                                <input type=\"text\" name=\"taikhoan\" class=\"form-control\" id=\"\" placeholder=\"Thêm tài khoản\">\n");
      out.write("                                <label for=\"\">Mật khẩu</label>\n");
      out.write("                                <input type=\"password\" name=\"matkhau\" class=\"form-control\" id=\"\" placeholder=\"Thêm mật khẩu\">\n");
      out.write("                                <label for=\"\">Xác nhận mật khẩu</label>\n");
      out.write("                                <input type=\"password\" name=\"matkhau\" class=\"form-control\" id=\"\" placeholder=\"Thêm mật khẩu\">\n");
      out.write("                                <input type=\"hidden\" name=\"capdo\" value=\"2\"/>\n");
      out.write("                            </div>\n");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("                            <button type=\"submit\" class=\"btn btn-primary\">Đăng ký</button>\n");
      out.write("                            <button class=\"btn btn-primary\"><a href=\"/QLGV/index.jsp\">Đăng nhập</a></button>\n");
      out.write("                        </form>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("        </div>\n");
      out.write("        ");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("\t\t\t</div>\t<!-- End of Main Content -->\n");
      out.write("\t\t</div> <!-- End of Content Wrapper -->\n");
      out.write("\t<div id=\"footer\"> \n");
      out.write("\tNhóm &copy; 7\n");
      out.write("\t</div>\t\n");
      out.write("\t</div> <!-- End of pageWrapper -->\n");
      out.write("\n");
      out.write("    </body>\n");
      out.write("</html>");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
