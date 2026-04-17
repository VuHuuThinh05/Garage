/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package daos;

import dtos.ServiceMechanicDTO;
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
public class ServiceMechanicDAO {

    public List<ServiceMechanicDTO> getServiceMechanicsByTicketId(String serviceTicketID) {
        List<ServiceMechanicDTO> list = new ArrayList<>();
        try {

            Connection cnn = DBUtil.getConnection();

            String sql = "SELECT [serviceTicketID], [serviceID], [mechanicID], [hours], [comment], [rate] "
                    + "FROM [dbo].[ServiceMehanic] WHERE [serviceTicketID] = ?";

            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, serviceTicketID);
            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                ServiceMechanicDTO sm = new ServiceMechanicDTO();
                sm.setServiceTicketID(rs.getInt("serviceTicketID"));
                sm.setServiceID(rs.getInt("serviceID"));
                sm.setMechanicID(rs.getString("mechanicID"));
                sm.setHours(rs.getInt("hours"));
                sm.setComment(rs.getString("comment"));
                sm.setRate(rs.getString("rate"));

                list.add(sm);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // MECHANIC ROLE
    public List<ServiceMechanicDTO> getServiceMechanicsToView(String mechanicID) {
        List<ServiceMechanicDTO> list = new ArrayList<>();
        String sql = "SELECT m.serviceTicketID, m.serviceID, m.mechanicID, m.hours, m.comment, m.rate "
                + "FROM [dbo].[ServiceMehanic] m "
                + "JOIN ServiceTicket s ON m.serviceTicketID = s.serviceTicketID "
                + "WHERE m.mechanicID = ?";

        try {
            Connection conn = DBUtil.getConnection();
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, mechanicID.trim());
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                ServiceMechanicDTO service = new ServiceMechanicDTO(
                        rs.getInt("serviceTicketID"),
                        rs.getInt("serviceID"),
                        rs.getString("mechanicID"),
                        rs.getInt("hours"),
                        rs.getString("comment"),
                        rs.getString("rate")
                );
                list.add(service);
            }
        } catch (Exception e) {
            System.out.println(e);
        }
        return list;
    }

    
    
    public boolean updateServiceMechanic(String hours, String comment, String rate,
            String ServiceTicketID, String ServiceID) {
        String sql = "UPDATE [dbo].[ServiceMehanic] "
                + "SET [hours] = ?, "
                + "[comment] = ?, "
                + "[rate] = ? "
                + "WHERE serviceTicketID = ? AND serviceID = ?";

        try {
            Connection conn = DBUtil.getConnection();
            PreparedStatement stmt = conn.prepareStatement(sql);

          
            stmt.setString(1, hours);
            stmt.setString(2, comment);
            stmt.setString(3, rate);

           
            stmt.setString(4, ServiceTicketID);
            stmt.setString(5, ServiceID);

            int result = stmt.executeUpdate();
            return result > 0;
        } catch (Exception e) {
            System.out.println(e);
            return false;
        }
    }
}
