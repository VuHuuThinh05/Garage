/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import daos.ServiceMechanicDAO;
import dtos.ServiceMechanicDTO;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author tdinh
 */
@WebServlet(name = "UpdateServiceTicketServlet", urlPatterns = {"/UpdateServiceTicketServlet"})
public class UpdateServiceTicketServlet extends HttpServlet {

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
            
                HttpSession session = request.getSession(false);

            if (session == null || session.getAttribute("mechanicLogin") == null) {
                response.sendRedirect("login/loginPage.jsp?timeOut=You Must Login First !!!");
                return;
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

            if (session == null || session.getAttribute("mechanicLogin") == null) {
                response.sendRedirect("login/loginPage.jsp?timeOut=You Must Login First !!!");
                return;
            }
        request.setCharacterEncoding("UTF-8");
        String mechanicId = request.getParameter("mechanicId");

        try {
            String message = (String) request.getSession().getAttribute("sucess");
            request.getSession().removeAttribute("sucess"); // Xóa để tránh hiển thị lại
            request.setAttribute("message", message);

            ServiceMechanicDAO smd = new ServiceMechanicDAO();

            List<ServiceMechanicDTO> sm = smd.getServiceMechanicsToView(mechanicId);

            request.setAttribute("listMechanicTicket", sm);

            request.getRequestDispatcher("mechanic/updateMechanicServiceTicket.jsp").forward(request, response);

        } catch (Exception e) {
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
        String hours = request.getParameter("hours");
        String comment = request.getParameter("comment");
        String rate = request.getParameter("rate");
        String serviceTicketID = request.getParameter("ServiceTicketID");
        String ServiceID = request.getParameter("ServiceID");

        String mechanicID = request.getParameter("mechanicID");

        try {
            ServiceMechanicDAO smd = new ServiceMechanicDAO();
            boolean updated = smd.updateServiceMechanic(hours, comment, rate, serviceTicketID, ServiceID);
            HttpSession session = request.getSession();
            if (updated) {
                session.setAttribute("sucess", "Update Success");
                response.sendRedirect("UpdateServiceTicketServlet?mechanicId=" + mechanicID);

            } else {
                request.setAttribute("error", "Update failed. Please try again.");
                request.getRequestDispatcher("mechanic/updateMechanicServiceTicket.jsp").forward(request, response);
            }
        } catch (Exception e) {
            System.out.println(e);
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
