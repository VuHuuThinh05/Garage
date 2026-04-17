/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;


import daos.CustomerDAO;
import dtos.CustomerDTO;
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
 * @author tdinh
 */
@WebServlet(name = "ChangeProfileServlet", urlPatterns = {"/ChangeProfileServlet"})
public class ChangeProfileServlet extends HttpServlet {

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
            
            String id = request.getParameter("custID");
         
            
            try {
                 
                   CustomerDAO cd = new CustomerDAO();
            
                  CustomerDTO c = cd.checkCustomerExistWithInvoice(id);
                      
                    request.setAttribute("customer", c);
                    request.getRequestDispatcher("customer/changeProfile.jsp").forward(request, response);
                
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
        request.setCharacterEncoding("UTF-8");
        String custID = request.getParameter("custID");
        String custName = request.getParameter("custName");
        String phone= request.getParameter("phone");
        String sex = request.getParameter("sex");
        String cusAddress = request.getParameter("custAddress");

      

        try {
      
            CustomerDTO cc = new CustomerDTO(custID, custName, phone, sex, cusAddress);

            CustomerDAO cdd = new CustomerDAO();
            cdd.updateCustomer(cc);
         
           response.sendRedirect("customer/customerDasboard.jsp");
   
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
