/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Controller;

import DTO.GiaoVien_DTO;
import DTO.HocSinh_DTO;
import Model.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author TiT_TM
 */
public class HocSinh_servlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet HocSinh_servlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet HocSinh_servlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //processRequest(request, response);
        HttpSession session = request.getSession();
        String delete = request.getParameter("id_hs");
        HocSinh_Model hs_model = new HocSinh_Model();
        hs_model.Delete(delete);
        session.setAttribute("Thongbao", "Xóa thành công");
        response.sendRedirect("Admin/QLHocSinh/HocSinh.jsp");
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        //processRequest(request, response);
         
        try{
            String result = request.getParameter("search");
            HttpSession session = request.getSession();
            HocSinh_Model hs_model = new HocSinh_Model();
            ArrayList<HocSinh_DTO> list = new ArrayList<HocSinh_DTO>();
            if(result!=null)
            {
                list = hs_model.get_by_id(result);
                session.setAttribute("result", list);
                if(request.getParameter("user")!=null)
                   {
                       response.sendRedirect("/QLGV/User/QLLopHoc/KetQuaHS.jsp");
                       return;
                   }
                response.sendRedirect("/QLGV/Admin/QLHocSinh/KetQua.jsp");   
                return;
            }
        //thêm vào csdl
                HocSinh_DTO hs = new HocSinh_DTO();
                
                hs.setTenHS(request.getParameter("tenhs"));
                hs.setDiaChi(request.getParameter("diachi"));
                hs.setNgaySinh(Date.valueOf(request.getParameter("ngaysinh")));
                hs.setDTB(Float.parseFloat(request.getParameter("dtb")));
                hs.setLop_id(request.getParameter("idlop"));
                if(request.getParameter("id")!=null){
                hs.setID_HS(Integer.parseInt(request.getParameter("id")));
               if(hs_model.Update(hs))
               {
                   session.setAttribute("Thongbao", "Sửa thành công");
                   if(request.getParameter("user")!=null)
                   {
                       response.sendRedirect("/QLGV/User/HocSinh.jsp");
                       return;
                   }
                   response.sendRedirect("/QLGV/Admin/QLHocSinh/HocSinh.jsp");
                   return;
               }
               else
               {
                   session.setAttribute("Thongbao", null);
                   response.sendRedirect("/QLGV/Admin/QLHocSinh/HocSinh.jsp");
               }}
               if(hs_model.insert(hs))
               {
                   session.setAttribute("Thongbao", "Thêm thành công");
                   response.sendRedirect("/QLGV/Admin/QLHocSinh/HocSinh.jsp");   
                   return;
               }else
               {
                   session.setAttribute("Thongbao", null);
                   response.sendRedirect("/QLGV/Admin/QLHocSinh/HocSinh.jsp");
               }
        }catch(Exception e)
        {
            response.sendRedirect("/QLGV/Admin/QLHocSinh/HocSinh.jsp");
        } 
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
