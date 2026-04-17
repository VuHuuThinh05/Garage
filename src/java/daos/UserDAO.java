package daos;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import utils.DBUtil;
import dtos.CustomerDTO;
import dtos.MechanicDTO;


import dtos.SalesPersonDTO;
import java.sql.SQLException;
import javax.naming.NamingException;

public class UserDAO {

  public CustomerDTO loginCustomer(String custName, String phone) throws Exception {
        CustomerDTO customer = null;
        Connection conn = null;
        try {
            conn = DBUtil.getConnection();
            if (conn != null) {

                String sql = "SELECT [custID]\n"
                        + "      ,[custName]\n"
                        + "      ,[phone]\n"
                        + "      ,[sex]\n"
                        + "      ,[cusAddress]\n"
                        + "  FROM [dbo].[Customer]\n"
                        + "  WHERE custName = ? and phone = ? ";
                PreparedStatement st = conn.prepareStatement(sql);
                st.setString(1, custName.trim());
                st.setString(2, phone.trim());
                ResultSet rs = st.executeQuery();
                if (rs.next()) {
                    customer = new CustomerDTO(rs.getString("custID"),rs.getString("custName") ,rs.getString("phone"), rs.getString("sex"), rs.getString("cusAddress"));
                    return customer;
                }
            }
        } catch (ClassNotFoundException | SQLException | NamingException e) {
            e.printStackTrace();
        } finally {
            try {
                if (conn != null) {
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return customer;
    }




    public SalesPersonDTO checkLogin(String name) {

        Connection cnn = null;

        try {

            cnn = DBUtil.getConnection();

            String sql = "SELECT [salesID]\n"
                    + "      ,[salesName]\n"
                    + "      ,[birthday]\n"
                    + "      ,[sex]\n"
                    + "      ,[salesAddress]\n"
                    + "  FROM [dbo].[SalesPerson]\n"
                    + " WHERE [salesName] = ? ";

            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, name);

            ResultSet rs = st.executeQuery();

            if (rs.next()) {

                SalesPersonDTO s = new SalesPersonDTO();
                s.setSalesID(rs.getString("salesID"));
                s.setSalesName(rs.getString("salesName"));
                s.setBirthday(rs.getString("birthday"));
                s.setSex(rs.getString("sex"));
                s.setSalesAddress(rs.getString("salesAddress"));

                return s;

            }

        } catch (Exception e) {
        }

        return null;
    }

     public MechanicDTO loginMechanic(String mechanicName) throws SQLException {
        MechanicDTO mechanic = null;
        Connection conn = null;
        try {
            conn = DBUtil.getConnection();
            if (conn != null) {
                String sql = "SELECT mechanicID FROM Mechanic WHERE mechanicName=?";
                PreparedStatement st = conn.prepareStatement(sql);
                st.setString(1, mechanicName);
                ResultSet rs = st.executeQuery();
                if (rs.next()) {
                    mechanic = new MechanicDTO(rs.getString("mechanicID"), mechanicName);
                }
            }
        } catch (ClassNotFoundException | SQLException | NamingException e) {
            e.printStackTrace();
        } finally {
            try {
                if (conn != null) {
                    conn.close();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return mechanic;
    }
    
    public void updateProfile(CustomerDTO c) {
        Connection conn = null;
        try {
            conn = DBUtil.getConnection();
            if (conn != null) {
                String sql = "  UPDATE Customer\n"
                        + "  SET [custName] = ?,[phone] = ?,[sex] = ?,[cusAddress] = ?\n"
                        + "  WHERE custID = ?";
                PreparedStatement st = conn.prepareStatement(sql);
                st.setString(1, c.getCustName());
                st.setString(2, c.getPhone());
                st.setString(3, c.getSex());
                st.setString(4, c.getCusAddress());
                st.setString(5, c.getCustID());
                st.executeUpdate();
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (conn != null) {
                    conn.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
