/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import daos.CarDAO;
import daos.CustomerDAO;
import daos.SaleInvoiceDAO;
import dtos.CarsDTO;
import dtos.CustomerDTO;
import dtos.SalesInvoiceDTO;
import java.io.IOException;
import java.io.PrintWriter;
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
@WebServlet(name = "CreateInvoiceServlet", urlPatterns = {"/CreateInvoiceServlet"})
public class CreateInvoiceServlet extends HttpServlet {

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
            HttpSession session = request.getSession(false);

            if (session == null || session.getAttribute("saleLogin") == null) {
                response.sendRedirect("login/loginPage.jsp?timeOut=You Must Login First !!!");
                return;
            }
            
            request.setCharacterEncoding("UTF-8");
            /* TODO output your page here. You may use following sample code. */
            String invoiceId = request.getParameter("invoiceID"); 
            String invoiceDate = request.getParameter("invoiceDate");
            String saleId = request.getParameter("saleID"); //not null
            String carId = request.getParameter("carID"); //  not null
            String custId = request.getParameter("custID"); // not null
            String process = request.getParameter("process");
          
           
            CarDAO carDao = new CarDAO();
            CarsDTO c = carDao.getCarById(carId);
            
            CustomerDAO cusDAO = new CustomerDAO();
            CustomerDTO cust = cusDAO.getNextCustomerId(custId);
            
        
            SaleInvoiceDAO saleDao= new SaleInvoiceDAO();
            
            try {
                if(c  != null && cust != null){
                       saleDao.insertSalesInvoice(invoiceId, invoiceDate, saleId, carId, custId, process);
                       request.setAttribute("success", "Create Invoice Successfully");
                       request.getRequestDispatcher("InvoiceListServlet").forward(request, response);
                }else{
                      request.setAttribute("error", "Create Invoice Falied");
                      request.getRequestDispatcher("sale/CreateInvoice.jsp").forward(request, response);
                }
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
