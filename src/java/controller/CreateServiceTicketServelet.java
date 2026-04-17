/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import daos.CarDAO;
import daos.CustomerDAO;
import daos.ServiceTicketDAO;
import dtos.CarsDTO;
import dtos.CustomerDTO;
import dtos.ServiceTicketDTO;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author tdinh
 */
@WebServlet(name = "CreateServiceTicketServelet", urlPatterns = {"/CreateServiceTicketServelet"})
public class CreateServiceTicketServelet extends HttpServlet {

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
            request.setCharacterEncoding("UTF-8");

            String serviceTicketID = request.getParameter("serviceTicketID");
            String dateReceived = request.getParameter("dateReceived");
            String dateReturned = request.getParameter("dateReturned");
            String custID = request.getParameter("custID");
            String carID = request.getParameter("carID");

            ServiceTicketDAO s = new ServiceTicketDAO();
            ServiceTicketDTO sticket = s.getServiceTicketById(serviceTicketID);

            CustomerDAO cusD = new CustomerDAO();
            CustomerDTO cus = cusD.getCustomerById(custID);

            CarDAO cd = new CarDAO();
            CarsDTO c = cd.getCarById(carID);

            if (sticket != null) {
                request.setAttribute("ticketExist", "ServiceTicketID exist!");
                request.getRequestDispatcher("ServiceTicketServlet").forward(request, response);
                return;
            }

            if (cus == null || c == null) {
                request.setAttribute("errorCreate", "Cust ID or CarId is not EXIST !!!");
                request.getRequestDispatcher("ServiceTicketServlet").forward(request, response);
            }

            if (sticket == null && c != null && cus != null) {
                ServiceTicketDAO s2 = new ServiceTicketDAO();
                ServiceTicketDTO std = new ServiceTicketDTO(serviceTicketID, dateReceived, dateReturned, custID, carID);
                s2.createServiceTicket(std);
                response.sendRedirect("ServiceTicketServlet");

            } else {
                request.setAttribute("wrong", "check again !!");
                request.getRequestDispatcher("ServiceTicketServlet").forward(request, response);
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
