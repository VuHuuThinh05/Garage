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


/**  
 *
 * @author tdinh
 */
@WebServlet(name = "SeachServiceTicketServlet", urlPatterns = {"/searchService"})
public class SearchServiceTicketServlet extends HttpServlet {
    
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

      
        String mechanicID = request.getParameter("mechanicId");
        String custID_raw = request.getParameter("custID");
        String carID_raw = request.getParameter("carID");
        String dateReceived = request.getParameter("dateReceived");
         
       String custId = null;
       String carID = null;
      String date = null;
        try {
           
            if(mechanicID == null || mechanicID.isEmpty()){
                request.setAttribute("test", "Mechanic ROng");       //finish this
                request.getRequestDispatcher("test.jsp").forward(request, response);
            }
            
            if (custID_raw != null && !custID_raw.trim().isEmpty()) {
               custId = custID_raw;
            }

            if (carID_raw != null && !carID_raw.trim().isEmpty()) {
                 carID = carID_raw;
            }
            
            if(dateReceived != null && !dateReceived.trim().isEmpty()){
                date = dateReceived;
            }

            
            ServiceTicketDAO st = new ServiceTicketDAO();
            List<ServiceTicketDTO> list = st.getServiceTicketsByCustomerId2(custId);

         
            if (list != null && !list.isEmpty()) {
                request.setAttribute("searchST", list);
               
               
            } else {
                request.setAttribute("error", "No service tickets found for the given criteria.");
            }
         
            request.getRequestDispatcher("seachServiceTicket.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            
            request.setAttribute("error", "Invalid customer ID or car ID. Please enter valid numeric values.");
            request.getRequestDispatcher("seachServiceTicket.jsp").forward(request, response);
        } catch (Exception e) {
           
            e.printStackTrace(); // Replace with a logging framework in production
            request.setAttribute("error", "An unexpected error occurred. Please try again.");
            request.getRequestDispatcher("seachServiceTicket.jsp").forward(request, response);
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
