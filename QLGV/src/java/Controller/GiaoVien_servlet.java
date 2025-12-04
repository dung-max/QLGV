/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Controller;

import DTO.*;
import Model.*;
import java.io.IOException;
import java.io.PrintWriter;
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
public class GiaoVien_servlet extends HttpServlet {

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
            out.println("<title>Servlet GiaoVien_servlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet GiaoVien_servlet at " + request.getContextPath() + "</h1>");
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
        String delete = request.getParameter("id_gv");
        GiaoVien_Model gv_model = new GiaoVien_Model();
        if(request.getParameter("logout")!=null)
            {
                session.invalidate();
                response.sendRedirect("/QLGV/index.jsp");   
                return;
            }
        gv_model.Delete(delete);
        session.setAttribute("Thongbao", "Xóa thành công");
        response.sendRedirect("Admin/QLGiaoVien/GiaoVien.jsp");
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
            GiaoVien_Model gv_model = new GiaoVien_Model();
            ArrayList<GiaoVien_DTO> list = new ArrayList<GiaoVien_DTO>();
            
           
            if (request.getParameter("login") != null) {
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                if (gv_model.login(username, password) != null) {
                    session.setAttribute("loged", gv_model.login(username, password));
                    if(gv_model.login(username, password).getCapDo()==2)
                    {
                        response.sendRedirect("/QLGV/User/index.jsp");
                        return;
                    }
                    response.sendRedirect("/QLGV/Admin/index.jsp");
                    return;
                }
                else
                {
                    session.invalidate();
                    response.sendRedirect("/QLGV/index.jsp");
                    return;
                }
            }
            
            if(result!=null)
            {
                list = gv_model.get_by_id(result);
                session.setAttribute("result", list);
                response.sendRedirect("/QLGV/Admin/QLGiaoVien/KetQua.jsp");   
                return;
            }
             GiaoVien_DTO gv = new GiaoVien_DTO();
            
            if(request.getParameter("user")!=null)
            {
                if(request.getParameter("mkmoi2")!=null&&request.getParameter("mkmoi").equals(request.getParameter("mkmoi2")))
                {
                    gv.setMatKhau(request.getParameter("mkmoi"));
                    gv.setID_GV(Integer.parseInt(request.getParameter("idgv")));
                    gv_model.EditPass(gv);
                    session.setAttribute("editpass", "success");
                    response.sendRedirect("/QLGV/User/EditPass.jsp");
                    return;
                }
            }
            
        //thêm vào csdl
              
                
                gv.setTenGV(request.getParameter("tengv"));
                gv.setSDT(request.getParameter("sdt"));
                gv.setDiaChi(request.getParameter("diachi"));
                gv.setTaiKhoan(request.getParameter("taikhoan"));
                gv.setMatKhau(request.getParameter("matkhau"));
                gv.setCapDo(Integer.parseInt(request.getParameter("capdo")));
                if(request.getParameter("matkhau2")!=null)
                {
                    if(request.getParameter("matkhau").equals(request.getParameter("matkhau2")))
                    {
                        session.setAttribute("register", "success");
                        gv_model.insert(gv);
                        response.sendRedirect("/QLGV/User/register.jsp");  
                        return;
                    }else
                    {
                        session.setAttribute("register", "faild");
                        response.sendRedirect("/QLGV/User/register.jsp");
                        return;
                    }
                    
                }
                if(request.getParameter("id")!=null){
                gv.setID_GV(Integer.parseInt(request.getParameter("id")));
               if(gv_model.Update(gv))
               {
                   session.setAttribute("Thongbao", "Sửa thành công");
                   response.sendRedirect("/QLGV/Admin/QLGiaoVien/GiaoVien.jsp");
                   return;
               }
               else
               {
                   session.setAttribute("Thongbao", null);
                   response.sendRedirect("/QLGV/Admin/QLGiaoVien/GiaoVien.jsp");
               }}
               if(gv_model.insert(gv))
               {
                   session.setAttribute("Thongbao", "Thêm thành công");
                   response.sendRedirect("/QLGV/Admin/QLGiaoVien/GiaoVien.jsp");   
                   return;
               }else
               {
                   session.setAttribute("Thongbao", null);
                   response.sendRedirect("/QLGV/Admin/QLGiaoVien/GiaoVien.jsp");
               }
        }catch(Exception e)
        {
            response.sendRedirect("/QLGV/Admin/QLGiaoVien/GiaoVien.jsp");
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
