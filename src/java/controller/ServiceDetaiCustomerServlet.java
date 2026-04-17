/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import daos.CarDAO;
import daos.CustomerDAO;
import daos.ServiceMechanicDAO;
import dtos.CarsDTO;
import dtos.CustomerDTO;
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
@WebServlet(name = "ServiceDetaiCustomerServlet", urlPatterns = {"/ServiceDetaiCustomerServlet"})
public class ServiceDetaiCustomerServlet extends HttpServlet {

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

            if (session == null || session.getAttribute("customerLogin") == null) {
                response.sendRedirect("login/loginPage.jsp?customerTimeOut=You Must Login First !!!");
                return;
            }
            String serviceTicketID = request.getParameter("serviceTicketID").trim();
            String cusId = request.getParameter("custID");
            String carId = request.getParameter("carID");

            try {
                ServiceMechanicDAO smd = new ServiceMechanicDAO();
                List<ServiceMechanicDTO> smdt = smd.getServiceMechanicsByTicketId(serviceTicketID);

                CustomerDAO cusDao = new CustomerDAO();
                List<CustomerDTO> cus = cusDao.getCustomerByIdList(cusId);

                CarDAO car = new CarDAO();
                List<CarsDTO> carList = car.getCarByIdList(carId);

                request.setAttribute("serviceMechanicDetail", smdt);
                request.setAttribute("customerDetail", cus);
                request.setAttribute("carDetail", carList);

                request.getRequestDispatcher("customer/DetailsTicket.jsp").forward(request, response);
            } catch (Exception e) {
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
