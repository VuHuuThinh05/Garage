/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package daos;

import dtos.ServiceDTO;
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
public class ServiceDAO {

    public List<ServiceDTO> getAllServices() {
        List<ServiceDTO> list = new ArrayList<>();
        try {
            Connection cnn = DBUtil.getConnection();
            String sql = "SELECT [serviceID], [serviceName], [hourlyRate] FROM [dbo].[Service]";
            PreparedStatement st = cnn.prepareStatement(sql);
            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                ServiceDTO service = new ServiceDTO();
                service.setServiceID(rs.getInt("serviceID"));
                service.setServiceName(rs.getString("serviceName"));
                service.setHourlyRate(rs.getString("hourlyRate"));
                list.add(service);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public ServiceDTO getServiceById(int id) {
        ServiceDTO service = null;
        try {
            Connection cnn = DBUtil.getConnection();
            String sql = "SELECT [serviceID], [serviceName], [hourlyRate] FROM [dbo].[Service] WHERE [serviceID] = ?";
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setInt(1, id);
            ResultSet rs = st.executeQuery();

            if (rs.next()) {
                service = new ServiceDTO();
                service.setServiceID(rs.getInt("serviceID"));
                service.setServiceName(rs.getString("serviceName"));
                service.setHourlyRate(rs.getString("hourlyRate"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return service;
    }

    public boolean addService(ServiceDTO service) {
        try {
            Connection cnn = DBUtil.getConnection();
            String sql = "INSERT INTO [dbo].[Service] ([serviceID], [serviceName], [hourlyRate]) VALUES (?, ?, ?)";
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setInt(1, service.getServiceID());
            st.setString(2, service.getServiceName());
            st.setString(3, service.getHourlyRate());

            int result = st.executeUpdate();
            return result > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateService(ServiceDTO service) {
        try {
            Connection cnn = DBUtil.getConnection();
            String sql = "UPDATE [dbo].[Service] SET [serviceName] = ?, [hourlyRate] = ? WHERE [serviceID] = ?";
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, service.getServiceName());
            st.setString(2, service.getHourlyRate());
            st.setInt(3, service.getServiceID());

            int result = st.executeUpdate();
            return result > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteService(String id) {
        try {
            Connection cnn = DBUtil.getConnection();
            String sql = "DELETE FROM [dbo].[Service] WHERE [serviceID] = ?";
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, id);

            int result = st.executeUpdate();
            return result > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public ServiceDTO getServiceByIdToCheck(String serviceID) {
        String sql = "SELECT s.serviceID, s.serviceName, s.hourlyRate "
                + "FROM Service s "
                + "JOIN ServiceMehanic m ON s.serviceID = m.serviceID "
                + "WHERE s.serviceID = ?";

        try {
            Connection cnn = DBUtil.getConnection();
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, serviceID);
            ResultSet rs = st.executeQuery();

            if (rs.next()) {
                ServiceDTO s = new ServiceDTO(
                        rs.getInt("serviceID"),
                        rs.getString("serviceName"),
                        rs.getString("hourlyRate")
                );

                return s;

            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

}
