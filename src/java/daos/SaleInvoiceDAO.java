/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package daos;

import dtos.SalesInvoiceDTO;
import dtos.SalesPersonDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtil;

/**
 *
 * @author tdinh
 */
public class SaleInvoiceDAO {

    public List<SalesInvoiceDTO> getInvoiceByCustomerID(String custID) {
        String sql = "SELECT invoiceID, invoiceDate, salesID, carID, custID, invoiceProcess "
                + "FROM SalesInvoice WHERE custID = ?";

        List<SalesInvoiceDTO> list = new ArrayList<>();
        try {
            Connection conn = DBUtil.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, custID.trim());
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                SalesInvoiceDTO invoice = new SalesInvoiceDTO();
                invoice.setInvoiceID(rs.getString("invoiceID"));
                invoice.setInvoiceDate(rs.getString("invoiceDate"));
                invoice.setSalesID(rs.getString("salesID"));
                invoice.setCarID(rs.getString("carID"));
                invoice.setCustID(rs.getString("custID"));
                invoice.setInvoiceProcess(rs.getString("invoiceProcess"));
                list.add(invoice);

            }
            rs.close();
            pstmt.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    
    public List<SalesPersonDTO> getSalesPersonByID(String salesID) {

        List<SalesPersonDTO> list = new ArrayList<>();

        String sql = "SELECT salesID, salesName, birthday, sex, salesAddress "
                + "FROM SalesPerson WHERE salesID = ?";

        try {
            Connection conn = DBUtil.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, salesID);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                SalesPersonDTO salesPerson = new SalesPersonDTO();
                salesPerson.setSalesID(rs.getString("salesID"));
                salesPerson.setSalesName(rs.getString("salesName"));
                salesPerson.setBirthday(rs.getString("birthday"));
                salesPerson.setSex(rs.getString("sex"));
                salesPerson.setSalesAddress(rs.getString("salesAddress"));
                list.add(salesPerson);

              
            }
            rs.close();
            pstmt.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
    
    
    //sale
 
    public boolean insertSalesInvoice(String invoiceID, String invoiceDate, String salesID, String carID, String custID, String invoiceProcess) {
    String sql = "INSERT INTO SalesInvoice (invoiceID, invoiceDate, salesID, carID, custID, invoiceProcess) " +
                 "VALUES (?, ?, ?, ?, ?, ?)";

    try (Connection cnn = DBUtil.getConnection();
         PreparedStatement st = cnn.prepareStatement(sql)) {

        st.setString(1, invoiceID);
        st.setString(2,invoiceDate); 
        st.setString(3, salesID);
        st.setString(4, carID);
        st.setString(5, custID);
        st.setString(6, invoiceProcess);

        return st.executeUpdate() > 0;
    } catch (Exception e) {
        e.printStackTrace();
    }

    return false;
}

    
    public List<SalesInvoiceDTO> getSalesInvoicesList() {
    List<SalesInvoiceDTO> list = new ArrayList<>();
    String sql = "SELECT invoiceID, invoiceDate, salesID, carID, custID, invoiceProcess FROM SalesInvoice";

    try {
        Connection conn = DBUtil.getConnection();
        PreparedStatement stmt = conn.prepareStatement(sql);
        ResultSet rs = stmt.executeQuery();

        while (rs.next()) {
            SalesInvoiceDTO invoice = new SalesInvoiceDTO(
                    rs.getString("invoiceID"),
                    rs.getString("invoiceDate"),
                    rs.getString("salesID"),
                    rs.getString("carID"),
                    rs.getString("custID"),
                    rs.getString("invoiceProcess")
            );
            list.add(invoice);
        }
    } catch (Exception e) {
        System.out.println(e); 
    }
    return list;
}

}
