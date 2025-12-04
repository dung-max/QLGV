package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class index_jsp extends org.apache.jasper.runtime.HttpJspBase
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

      out.write("<html>\r\n");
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
      out.write("        <link rel=\"stylesheet\" type=\"text/css\" href=\"Style/style.css\" />\n");
      out.write("        <link rel=\"shortcut icon\" href=\"favicon.ico\" type=\"image/x-icon\" />\n");
      out.write("        <script type=\"text/javascript\" src=\"JS/jquery.js\"></script>\n");
      out.write("        <script type=\"text/javascript\" src=\"JS/script.js\"></script>\n");
      out.write("        <script type=\"text/javascript\" src=\"JS/jquery-ui-1.10.2.custom.js\"></script>\n");
      out.write("        <link rel=\"stylesheet\" \thref=\"Style/ui-lightness/jquery-ui-1.10.2.custom.css\" />\n");
      out.write("        <!-- \t<link rel=\"stylesheet\" \thref=\"css/jmetro/jquery-ui-1.10.2.custom.css\" /> -->\n");
      out.write("\n");
      out.write("    </head>\n");
      out.write("    \n");
      out.write("\n");
      out.write("\r\n");
      out.write("<body>\r\n");
      out.write("        <div id=\"pageWrapper\">\r\n");
      out.write("            <div id=\"header\">\r\n");
      out.write("                <img id=\"logo\" src=\"logo.png\" alt=\"Truong Su Pham Thuc Hanh  - Đai Học An Giang\" />\r\n");
      out.write("                <h1 id=\"siteTitle\"> Hệ Thống Quản Lý Giao Vien </h1>\r\n");
      out.write("                <img id=\"logo2\" src=\"logo2.png\" />\r\n");
      out.write("            </div> <!-- End of header -->\r\n");
      out.write("\r\n");
      out.write("            ");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<div id=\"nav\">\n");
      out.write("                <div  id=\"menu\" >\n");
      out.write("                    <a href=\"#\">Trang chủ</a> |\n");
      out.write("                    <a href=\"#\">Tìm kiếm</a>\t|\n");
      out.write("                    <a href=\"#\">Giới thiệu</a>\n");
      out.write("                    <a href=\"#\">Đăng nhập</a>\n");
      out.write("                    <a href=\"#\">Đăng ký</a>\n");
      out.write("                    <a href=\"#\">Đăng xuất</a>\n");
      out.write("                </div>\n");
      out.write("                <div  id=\"login\" >\n");
      out.write("                </div>\n");
      out.write("            </div> <!-- End of Navigation menu -->");
      out.write("\r\n");
      out.write("\r\n");
      out.write("            <div id=\"contentWrapper\" >\r\n");
      out.write("\r\n");
      out.write("                <div id=\"leftSide\" >\r\n");
      out.write("                    <div class=\"group-box\" id=\"danhmuc\">\r\n");
      out.write("                        <div class=\"title\">DANH MỤC</div>\r\n");
      out.write("                        <div class=\"group-box-content\">\r\n");
      out.write("                            <ul>\r\n");
      out.write("                                <li> <img id=\"trangchu\" src=\"trangchu.png\" /><a href=\"#\"> </a>Trang chủ </li>\r\n");
      out.write("                                <li> <img id=\"#\" src=\"edit.png\" /><a href=\"giangvien.php\">Quản lý hồ sơ</a> </li>\r\n");
      out.write("                                <li> <img id=\"timkiem\" src=\"timkiem.png\" /><a href=\"sinhvien.php\">Tìmkiếm</a> </li>\r\n");
      out.write("                                <li> <img id=\"baocao\" src=\"baocao.png\" /><a href=\"nganh.php\">Báo Cáo</a> </li>\r\n");
      out.write("                                <li> <img id=\"#\" src=\"edit.png\" /><a href=\"#\">Lịch giảng dạy</a> </li>\r\n");
      out.write("\r\n");
      out.write("                            </ul>\r\n");
      out.write("                        </div>\r\n");
      out.write("                    </div>\r\n");
      out.write("                    <div class=\"group-box\">\r\n");
      out.write("                        <div class=\"title\">Liên kết</div>\r\n");
      out.write("                        <div class=\"group-box-content\">\r\n");
      out.write("                            <ul>\r\n");
      out.write("                                <li> <a href=\"index.php\">Đại Học An Giang</a> </li>\r\n");
      out.write("                                <li> <a href=\"index.php\">Sở Giáo Dục</a> </li>\r\n");
      out.write("                            </ul>\r\n");
      out.write("                        </div>\r\n");
      out.write("                    </div>\r\n");
      out.write("                </div> <!-- End of Left Side -->\r\n");
      out.write("                <div id=\"mainContent\">\r\n");
      out.write("\r\n");
      out.write("\r\n");
      out.write("\r\n");
      out.write("<div class=\"group-box\">\r\n");
      out.write("\t<div align=\"center\">\r\n");
      out.write("\t<div class=\"title\">Thông báo</div>\r\n");
      out.write("\t\r\n");
      out.write("\t <h3>Chào mừng bạn đến với Hệ thống quản lý đào tạo.</h3> \r\n");
      out.write("\t \r\n");
      out.write("\t Các chức năng đang được cập nhật, xin vui lòng quay lại sau. \r\n");
      out.write("\t <p>\r\n");
      out.write("\t </div>\r\n");
      out.write("</div>\r\n");
      out.write("\r\n");
      out.write("<div class=\"group-box\">\r\n");
      out.write("\t<div align=\"center\">\r\n");
      out.write("\t<div class=\"title\">Thông báo</div>\r\n");
      out.write("\t\r\n");
      out.write("\t <h3>Chào mừng bạn đến với Hệ thống quản lý đào tạo.</h3> \r\n");
      out.write("\t \r\n");
      out.write("\t Các chức năng đang được cập nhật, xin vui lòng quay lại sau. \r\n");
      out.write("\t \r\n");
      out.write("\t \r\n");
      out.write("\t <p>\r\n");
      out.write("\t </div>\r\n");
      out.write("</div>\r\n");
      out.write("\r\n");
      out.write("<div id=\"hello\">\r\n");
      out.write("\t<div class=\"group-box\">\r\n");
      out.write("\t<div align=\"center\">\r\n");
      out.write("\t<div class=\"title\">Thông báo </div>\r\n");
      out.write("\t\r\n");
      out.write("\t <h3>Chào mừng bạn đến với Hệ thống quản lý đào tạo.</h3> \r\n");
      out.write("\t \r\n");
      out.write("\t Các chức năng đang được cập nhật, xin vui lòng quay lại sau. \r\n");
      out.write("\t <p>\r\n");
      out.write("\t </div>\r\n");
      out.write("</div>\r\n");
      out.write("\t\r\n");
      out.write("</div>\r\n");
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
      out.write("\r\n");
      out.write("</body>\r\n");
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
