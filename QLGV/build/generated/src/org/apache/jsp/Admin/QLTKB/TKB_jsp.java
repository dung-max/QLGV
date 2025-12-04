package org.apache.jsp.Admin.QLTKB;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.util.ArrayList;
import DTO.*;
import Model.*;

public final class TKB_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  static {
    _jspx_dependants = new java.util.ArrayList<String>(3);
    _jspx_dependants.add("/Template/head_admin.jsp");
    _jspx_dependants.add("/Template/menu_admin.jsp");
    _jspx_dependants.add("/Template/footer_admin.jsp");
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
      response.setContentType("text/html; charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("    ");
      out.write("\n");
      out.write("<head>\n");
      out.write("  <title>Trang quản lý</title>\n");
      out.write("  <meta charset=\"utf-8\">\n");
      out.write("  <meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">\n");
      out.write("  <link rel=\"stylesheet\" href=\"https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css\">\n");
      out.write("  <script src=\"https://ajax.googleapis.com/ajax/libs/jquery/3.1.1/jquery.min.js\"></script>\n");
      out.write("  <script src=\"https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js\"></script>\n");
      out.write("  <style>\n");
      out.write("    /* Set height of the grid so .sidenav can be 100% (adjust as needed) */\n");
      out.write("    .row.content {height: 550px}\n");
      out.write("    \n");
      out.write("    /* Set gray background color and 100% height */\n");
      out.write("    .sidenav {\n");
      out.write("      background-color: #f1f1f1;\n");
      out.write("      height: 100%;\n");
      out.write("    }\n");
      out.write("        \n");
      out.write("    /* On small screens, set height to 'auto' for the grid */\n");
      out.write("    @media screen and (max-width: 767px) {\n");
      out.write("      .row.content {height: auto;} \n");
      out.write("    }\n");
      out.write("  </style>\n");
      out.write("</head>");
      out.write("\n");
      out.write("\n");
      out.write("    <body>\n");
      out.write("        ");
      out.write("\n");
      out.write("\n");
      out.write("\n");
      out.write("<nav class=\"navbar navbar-inverse\">\n");
      out.write("  <div class=\"container-fluid\">\n");
      out.write("    <div class=\"navbar-header\">\n");
      out.write("      <button type=\"button\" class=\"navbar-toggle\" data-toggle=\"collapse\" data-target=\"#myNavbar\">\n");
      out.write("        <span class=\"icon-bar\"></span>\n");
      out.write("        <span class=\"icon-bar\"></span>\n");
      out.write("        <span class=\"icon-bar\"></span>                        \n");
      out.write("      </button>\n");
      out.write("      <a class=\"navbar-brand\" href=\"#\">Trang QLGV</a>\n");
      out.write("    </div>\n");
      out.write("    <div class=\"collapse navbar-collapse\" id=\"myNavbar\">\n");
      out.write("      <ul class=\"nav navbar-nav\">\n");
      out.write("        <li class=\"active\"><a href=\"#\">Trang Chủ</a></li>\n");
      out.write("        <li><a href=\"#\">Giới thiệu</a></li>\n");
      out.write("        <li><a href=\"#\">Tin tức</a></li>\n");
      out.write("        <li><a href=\"#\">Liên hệ</a></li>\n");
      out.write("      </ul>\n");
      out.write("      <ul class=\"nav navbar-nav navbar-right\">\n");
      out.write("        <li><a href=\"#\"><span class=\"glyphicon glyphicon-log-in\"></span> Logout</a></li>\n");
      out.write("      </ul>\n");
      out.write("    </div>\n");
      out.write("  </div>\n");
      out.write("</nav>");
      out.write("\n");
      out.write("        \n");
      out.write("\n");
      out.write("        <nav class=\"navbar navbar-inverse visible-xs\">\n");
      out.write("            <div class=\"container-fluid\">\n");
      out.write("                <div class=\"navbar-header\">\n");
      out.write("                    <button type=\"button\" class=\"navbar-toggle\" data-toggle=\"collapse\" data-target=\"#myNavbar\">\n");
      out.write("                        <span class=\"icon-bar\"></span>\n");
      out.write("                        <span class=\"icon-bar\"></span>\n");
      out.write("                        <span class=\"icon-bar\"></span>                        \n");
      out.write("                    </button>\n");
      out.write("                    <a class=\"navbar-brand\" href=\"#\">Danh Mục Quản lý</a>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"collapse navbar-collapse\" id=\"myNavbar\">\n");
      out.write("                    <ul class=\"nav navbar-nav\">\n");
      out.write("                        <li><a href=\"#section1\">Quản lý giáo viên</a></li>\n");
      out.write("                        <li><a href=\"#section2\">Quản lý lớp</a></li>\n");
      out.write("                        <li><a href=\"#section3\">Quản lý môn</a></li>\n");
      out.write("                        <li><a href=\"#section3\">Quản lý bảng điểm</a></li>\n");
      out.write("                        <li><a href=\"#section3\">Quản lý học sinh</a></li>\n");
      out.write("                        <li><a href=\"#section3\">Sắp thời khóa biểu</a></li>\n");
      out.write("                    </ul>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("        </nav>\n");
      out.write("\n");
      out.write("        <div class=\"container-fluid\">\n");
      out.write("            <div class=\"row content\">\n");
      out.write("                <div class=\"col-sm-3 sidenav hidden-xs\">\n");
      out.write("                    <h2>Danh Mục Quản lý</h2>\n");
      out.write("                    <ul class=\"nav nav-pills nav-stacked\">\n");
      out.write("                        <li><a href=\"#section1\">Quản lý giáo viên</a></li>\n");
      out.write("                        <li><a href=\"#section2\">Quản lý lớp</a></li>\n");
      out.write("                        <li><a href=\"#section3\">Quản lý môn</a></li>\n");
      out.write("                        <li><a href=\"#section3\">Quản lý bảng điểm</a></li>\n");
      out.write("                        <li><a href=\"#section3\">Quản lý học sinh</a></li>\n");
      out.write("                        <li><a href=\"#section3\">Sắp thời khóa biểu</a></li>\n");
      out.write("                    </ul><br>\n");
      out.write("                </div>\n");
      out.write("                <br>\n");
      out.write("                <div class=\"col-sm-9\">\n");
      out.write("                    <div>\n");
      out.write("                        <h2>Sắp lịch dạy cho gv</h2>\n");
      out.write("                        <form action=\"/QLGV/TKB_servlet\" method=\"POST\" role=\"form\">\n");
      out.write("                        <div class=\"form-group\">\n");
      out.write("                            <label for=\"\">Chọn giáo viên</label>\n");
      out.write("                            <select class=\"form-control\" name=\"idgv\" id=\"idmon\" onchange=\"chonhs()\">\n");
      out.write("                                ");

                                    ArrayList<GiaoVien_DTO> ds_lop = new GiaoVien_Model().get_all();
                                    for (GiaoVien_DTO items : ds_lop) {
                                
      out.write("\n");
      out.write("                                <option value=\"");
      out.print(items.getID_GV());
      out.write('"');
      out.write('>');
      out.print(items.getTenGV());
      out.write("</option>\n");
      out.write("                                ");
 } 
      out.write("\n");
      out.write("                            </select>\n");
      out.write("                            <label for=\"\">Chọn môn</label>\n");
      out.write("                            <select class=\"form-control\" name=\"idmon\">\n");
      out.write("                                ");

                                    ArrayList<MonHoc_DTO> dsmon = new Mon_Model().get_all();
                                    for (MonHoc_DTO items : dsmon) {
                                
      out.write("\n");
      out.write("                                <option value=\"");
      out.print(items.getMon_ID());
      out.write('"');
      out.write('>');
      out.print(items.getTenMon());
      out.write("</option>\n");
      out.write("                                ");
 } 
      out.write("\n");
      out.write("                            </select>\n");
      out.write("                            <label for=\"\">Chọn buổi dạy</label>\n");
      out.write("                            <select class=\"form-control\" name=\"buoiday\">\n");
      out.write("                                <option value=\"S\">Sáng</option>\n");
      out.write("                                <option value=\"C\">Chiều</option>\n");
      out.write("                            </select>\n");
      out.write("                            <label for=\"\">Chọn ngày dạy</label>\n");
      out.write("                            <select class=\"form-control\" name=\"ngayday\">\n");
      out.write("                                <option value=\"2\">Thứ 2</option>\n");
      out.write("                                <option value=\"3\">Thứ 3</option>\n");
      out.write("                                <option value=\"4\">Thứ 4</option>\n");
      out.write("                                <option value=\"5\">Thứ 5</option>\n");
      out.write("                                <option value=\"6\">Thứ 6</option>\n");
      out.write("                                <option value=\"7\">Thứ 7</option>\n");
      out.write("                            </select>\n");
      out.write("                        </div>\n");
      out.write("                            <button type=\"submit\" class=\"btn btn-primary\">Thêm mới</button>\n");
      out.write("                       </form>\n");
      out.write("                            <form action=\"/QLGV/TKB_servlet\" method=\"POST\" role=\"form\">\n");
      out.write("                            <legend>Lọc theo giáo viên</legend>\n");
      out.write("\n");
      out.write("                            <div class=\"form-group\">\n");
      out.write("                                <label for=\"\">Chọn giáo viên</label>\n");
      out.write("                                <select class=\"form-control\" name=\"idlop\" id=\"idmon\" onchange=\"chonhs()\">\n");
      out.write("                                ");

                                    
                                    for (GiaoVien_DTO items : ds_lop) {
                                
      out.write("\n");
      out.write("                                <option value=\"");
      out.print(items.getID_GV());
      out.write('"');
      out.write('>');
      out.print(items.getTenGV());
      out.write("</option>\n");
      out.write("                                ");
 } 
      out.write("\n");
      out.write("                            </select>\n");
      out.write("                            </select>\n");
      out.write("                            </div>\n");
      out.write("                            <button type=\"submit\" class=\"btn btn-primary\">Lọc</button>\n");
      out.write("                        </form>\n");
      out.write("                        </div>\n");
      out.write("                        <div>\n");
      out.write("                            <table class=\"table table-hover\">\n");
      out.write("                                <thead>\n");
      out.write("                                    <tr>\n");
      out.write("                                        <th>Ngày dạy</th>\n");
      out.write("                                        <th>Giáo viên dạy</th>                                       \n");
      out.write("                                        <th>Buổi dạy</th>\n");
      out.write("                                        <th>Môn học</th>\n");
      out.write("                                        <th>Tùy chọn</th>\n");
      out.write("                                    </tr>\n");
      out.write("                                </thead>\n");
      out.write("                                <tbody>\n");
      out.write("                                    ");

                                        ArrayList<TKB_DTO> list_bd = new TKB_Model().get_all();
                                        for (TKB_DTO items : list_bd) {
                                    
      out.write("\n");
      out.write("                                    <tr>\n");
      out.write("                                        <td>");
      out.print(items.getNgayDay());
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print(items.getGV_id());
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print(items.getMon_id());
      out.write("</td>\n");
      out.write("                                        <td>");
      out.print(items.getBuoiDay());
      out.write("</td>\n");
      out.write("                                        <td><a href=\"/QLGV/Admin/QLTBK/Sua.jsp?id_tkb=");
      out.print(items.getTKB_ID());
      out.write("\">Sửa</a>\n");
      out.write("                                            <a href=\"/QLGV/TKB_servlet?id_tkb=");
      out.print(items.getTKB_ID());
      out.write("\">Sửa</a>\n");
      out.write("                                        </td>\n");
      out.write("                                    </tr>\n");
      out.write("                                    ");
 }
      out.write("\n");
      out.write("                                </tbody>\n");
      out.write("                            </table>\n");
      out.write("                        </div>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("            ");
      out.write("\n");
      out.write("\n");
      out.write("<footer>\n");
      out.write("<div class=\"footer-main\">\n");
      out.write("<div class=\"container text-center\">\n");
      out.write("    Coppyright: &copy; Dai Hoc An Giang\n");
      out.write("</div>\n");
      out.write("</div>\n");
      out.write("</footer>");
      out.write("\n");
      out.write("    </body>\n");
      out.write("</html>\n");
      out.write("\n");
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
