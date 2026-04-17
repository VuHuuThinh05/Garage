package daos;
import dtos.ServiceTicketDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtil;

public class ServiceTicketDAO {

    
    public List<ServiceTicketDTO> getServiceTicketsByCustomerId2(String custID) {
    List<ServiceTicketDTO> list = new ArrayList<>();
    
    try {
        Connection cnn = DBUtil.getConnection();
        
        String sql = "SELECT s.[serviceTicketID], s.[dateReceived], s.[dateReturned], s.[custID], s.[carID] " +
                     "FROM [dbo].[ServiceTicket] s " +
                     "JOIN Customer c ON s.custID = c.custID " +
                     "WHERE c.custID = ?";

        PreparedStatement st = cnn.prepareStatement(sql);
        st.setString(1, custID);
        ResultSet rs = st.executeQuery();

        while (rs.next()) {
            ServiceTicketDTO s = new ServiceTicketDTO();
            s.setServiceTicketID(rs.getString("serviceTicketID"));
            s.setDateReceived(rs.getString("dateReceived"));
            s.setDateReturned(rs.getString("dateReturned"));
            s.setCustID(rs.getString("custID"));
            s.setCarID(rs.getString("carID"));

            list.add(s);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    
    return list;
}
    
   
    public boolean createServiceTicket(ServiceTicketDTO ticket) {
        String sql = "INSERT INTO ServiceTicket (serviceTicketID, dateReceived, dateReturned, custID, carID) VALUES (?, ?, ?, ?, ?)";
        try {
            Connection conn = DBUtil.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, ticket.getServiceTicketID());
            ps.setString(2, ticket.getDateReceived());
            ps.setString(3, ticket.getDateReturned());
            ps.setString(4, ticket.getCustID());
            ps.setString(5, ticket.getCarID());
            int affectedRows = ps.executeUpdate();
            return affectedRows > 0;
        } catch (Exception e) {
            System.out.println(e);
        }
        return false;
    }

   
    public List<ServiceTicketDTO> getAllServiceTickets() {
        List<ServiceTicketDTO> tickets = new ArrayList<>();
        String sql = "SELECT serviceTicketID, dateReceived, dateReturned, custID, carID FROM ServiceTicket";
        try {
            Connection conn = DBUtil.getConnection();
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                ServiceTicketDTO ticket = new ServiceTicketDTO();
                ticket.setServiceTicketID(rs.getString("serviceTicketID"));
                ticket.setDateReceived(rs.getString("dateReceived"));
                ticket.setDateReturned(rs.getString("dateReturned"));
                ticket.setCustID(rs.getString("custID"));
                ticket.setCarID(rs.getString("carID"));
                tickets.add(ticket);
            }
        } catch (Exception e) {
            System.out.println(e);
        }
        return tickets;
    }

   
    public List<ServiceTicketDTO> getServiceTicketsByCustomer(String custID) {
        List<ServiceTicketDTO> tickets = new ArrayList<>();
        String sql = "SELECT serviceTicketID, dateReceived, dateReturned, custID, carID FROM ServiceTicket WHERE custID = ?";
        try {
            Connection conn = DBUtil.getConnection();
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, custID);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                ServiceTicketDTO ticket = new ServiceTicketDTO();
                ticket.setServiceTicketID(rs.getString("serviceTicketID"));
                ticket.setDateReceived(rs.getString("dateReceived"));
                ticket.setDateReturned(rs.getString("dateReturned"));
                ticket.setCustID(rs.getString("custID"));
                ticket.setCarID(rs.getString("carID"));
                tickets.add(ticket);
            }
        } catch (Exception e) {
            System.out.println(e);
        }
        return tickets;
    }

   
    public ServiceTicketDTO getServiceTicketById(String serviceTicketID) {
    String sql = "SELECT serviceTicketID, dateReceived, dateReturned, custID, carID FROM ServiceTicket WHERE serviceTicketID = ?";
    try {
        Connection conn = DBUtil.getConnection();
        PreparedStatement stmt = conn.prepareStatement(sql);
        stmt.setString(1, serviceTicketID); // Gán tham số serviceTicketID
        ResultSet rs = stmt.executeQuery();
        if (rs.next()) {
            ServiceTicketDTO st = new ServiceTicketDTO(
                rs.getString("serviceTicketID"),
                rs.getString("dateReceived"),
                rs.getString("dateReturned"),
                rs.getString("custID"),
                rs.getString("carID")
                    
            );
            return st;
        }
    } catch (Exception e) {
        System.out.println(e);
    }
    return null; 
}
    
    
    // mechanic



     
     public List<ServiceTicketDTO> searchServiceTicketsMechanic(String custID, String carID, String dateReceived) {
        List<ServiceTicketDTO> list = new ArrayList<>();
        String sql = "SELECT serviceTicketID, dateReceived, dateReturned, custID, carID " +
                    "FROM ServiceTicket WHERE 1=1" ;
                   
          if (custID != null && !custID.isEmpty()) {
                sql += " and custID = ?";
            }

            if (carID != null && !carID.isEmpty()) {
                sql += " and carID = ?";
            }

            if (dateReceived != null && !dateReceived.isEmpty()) {
                sql += " and dateReceived = ?";
            }
        
        
        try {
            Connection conn = DBUtil.getConnection();
            PreparedStatement stmt = conn.prepareStatement(sql);
            
            int paramIndex = 1;
            if (custID != null && !custID.isEmpty()) {
                stmt.setString(paramIndex++, custID);
            }
            if (carID != null && !carID.isEmpty()) {
                stmt.setString(paramIndex++, carID);
            }
            if (dateReceived != null && !dateReceived.isEmpty()) {
                stmt.setString(paramIndex, dateReceived);
            }
            
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                ServiceTicketDTO ticket = new ServiceTicketDTO(
                    rs.getString("serviceTicketID"),
                    rs.getString("dateReceived"),
                    rs.getString("dateReturned"),
                    rs.getString("custID"),
                    rs.getString("carID")
                );
                list.add(ticket);
            }
        } catch (Exception e) {
            System.out.println(e);
        }
        return list;
    }
}
    
    
