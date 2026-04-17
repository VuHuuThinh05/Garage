/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;


import daos.ServiceDAO;
import dtos.ServiceDTO;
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
@WebServlet(name = "addServiceServlet", urlPatterns = {"/addServiceServlet"})
public class AddServiceServlet extends HttpServlet {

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
          

            String serviceID = request.getParameter("serviceID");
            String serviceName = request.getParameter("serviceName");
            String hourlyRate = request.getParameter("hourlyRate");

        
         
            
            
            try {
              
                int serviceID2 = Integer.parseInt(serviceID);
             ServiceDTO sd = new ServiceDTO(serviceID2, serviceName, hourlyRate);
                ServiceDTO se = new ServiceDTO();
                ServiceDAO ser = new ServiceDAO();
               
                se = ser.getServiceById(serviceID2);
                if(se == null){
                   boolean success =  ser.addService(sd);
                   
                   if(success){
                         request.getRequestDispatcher("ServiceServlet").forward(request, response);
                   }else{
                       request.setAttribute("error", "Some thing wrong with add new service ticket !!!");
                       request.getRequestDispatcher("mechanic/addService.jsp").forward(request, response);
                   }
                   
                }else{
                    
                    request.setAttribute("error", "Id is duplicate !!!");
                    request.getRequestDispatcher("mechanic/addService.jsp").forward(request, response);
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
