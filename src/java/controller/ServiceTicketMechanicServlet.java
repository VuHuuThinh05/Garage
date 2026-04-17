/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import daos.ServiceTicketDAO;
import dtos.ServiceTicketDTO;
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
@WebServlet(name = "ServiceTicketMechanicServlet", urlPatterns = {"/ServiceTicketMechanicServlet"})
public class ServiceTicketMechanicServlet extends HttpServlet {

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
            HttpSession session = request.getSession(false);

            if (session == null || session.getAttribute("mechanicLogin") == null) {
                response.sendRedirect("login/loginPage.jsp?timeOut=You Must Login First !!!");
                return;
            }
            
            String custID_raw = request.getParameter("custID");
            String carID_raw = request.getParameter("carID");
            String dateReceived = request.getParameter("dateReceived");

            String custId2 = null;
            String carID2 = null;
            String date2 = null;
            try {


                if (custID_raw != null ) {
                    custId2 = custID_raw;
                }

                if (carID_raw != null ) {
                    carID2 = carID_raw;
                }

                if (dateReceived != null ) {
                    date2 = dateReceived;
                }

                ServiceTicketDAO st = new ServiceTicketDAO();
                List<ServiceTicketDTO> list = st.searchServiceTicketsMechanic(custId2, carID2, date2);

                if (list != null && !list.isEmpty()) {
                    request.setAttribute("ticketMechanic", list);

                } else {
                    request.setAttribute("error", "No data contains.");
                }

                request.getRequestDispatcher("mechanic/seachServiceTicket.jsp").forward(request, response);

            } catch (NumberFormatException e) {

                System.out.println(e);
            } catch (Exception e) {

                System.out.println(e);
            }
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
        processRequest(request, response);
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
        processRequest(request, response);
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
