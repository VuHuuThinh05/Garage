/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import daos.PartDao;
import dtos.PartDTO;
import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Admin
 */
@WebServlet(name = "UpdatePartServlet", urlPatterns = {"/UpdatePartServlet"})
public class UpdatePartServlet extends HttpServlet {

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
            out.println("<title>Servlet UpdateCustomerServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet UpdateCustomerServlet at " + request.getContextPath() + "</h1>");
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
                 HttpSession session = request.getSession(false);
            if (session == null || session.getAttribute("saleLogin") == null) {
                response.sendRedirect("login/loginPage.jsp?timeOut=You Must Login First !!!");
                return;
            }
        
        String partId_raw = request.getParameter("partId");
        PartDao dao = new PartDao();

        try {
            int partId = Integer.parseInt(partId_raw);
            PartDTO item = dao.GetPartById(partId);
            request.setAttribute("updatePart", item);
            request.getRequestDispatcher("sale/updatePart.jsp").forward(request, response);
        } catch (Exception ex) {
            ex.getMessage();
        }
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
        request.setCharacterEncoding("UTF-8");
        String partId = request.getParameter("partId");
        String partName = request.getParameter("partName");
        String purchasePrice = request.getParameter("purchasePrice");
        String retailPrice = request.getParameter("retailPrice");
        try {
            PartDao dao = new PartDao();

            PartDTO item = new PartDTO(Integer.parseInt(partId), partName, Double.parseDouble(purchasePrice), Double.parseDouble(retailPrice));
            boolean updateSucess = dao.UpdatPartByID(item);

            if (updateSucess) {
                response.sendRedirect("ShowListPartServlet");

            } else {
                request.setAttribute("updateFail", "Update Fail !!!!");
                request.getRequestDispatcher("ShowListPartServlet").forward(request, response);
            }

        } catch (Exception e) {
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
