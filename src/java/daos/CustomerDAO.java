package daos;
import dtos.CustomerDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtil;

public class CustomerDAO {

    public boolean createCustomer(CustomerDTO customer) {
        String sql = "INSERT INTO Customer (custID, custName, phone, sex, cusAddress) VALUES (?, ?, ?, ?, ?)";

        try {
            Connection cnn = DBUtil.getConnection();
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, customer.getCustID());
            st.setString(2, customer.getCustName());
            st.setString(3, customer.getPhone());
            st.setString(4, customer.getSex());
            st.setString(5, customer.getCusAddress());

            int value = st.executeUpdate();
            return value > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public List<CustomerDTO> getAllCustomers(String custName) {
    List<CustomerDTO> customers = new ArrayList<>();
    String sql = "SELECT [custID], [custName], [phone], [sex], [cusAddress] FROM [dbo].[Customer] WHERE 1=1";
    
    if (custName != null && !custName.isEmpty()) {
        sql += " AND custName = ?";
    }
    
    try {
        Connection cnn = DBUtil.getConnection();
        PreparedStatement st = cnn.prepareStatement(sql);
        
        if (custName != null && !custName.isEmpty()) {
            st.setString(1, custName.trim());
        }
        
        ResultSet rs = st.executeQuery();
        while (rs.next()) {
            CustomerDTO customer = new CustomerDTO();
            customer.setCustID(rs.getString("custID"));
            customer.setCustName(rs.getString("custName"));
            customer.setPhone(rs.getString("phone"));
            customer.setSex(rs.getString("sex"));
            customer.setCusAddress(rs.getString("cusAddress"));
            customers.add(customer);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    
    return customers;
}


    public CustomerDTO getCustomerById(String custID) {
        String sql = "SELECT [custID]\n"
                + "      ,[custName]\n"
                + "      ,[phone]\n"
                + "      ,[sex]\n"
                + "      ,[cusAddress]\n"
                + "  FROM [dbo].[Customer]\n"
                + "  WHERE custID = ?";

        try {
            Connection cnn = DBUtil.getConnection();
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, custID);
            ResultSet rs = st.executeQuery();

            if (rs.next()) {
                CustomerDTO customer = new CustomerDTO();
                customer.setCustID(rs.getString("custID"));
                customer.setCustName(rs.getString("custName"));
                customer.setPhone(rs.getString("phone"));
                customer.setSex(rs.getString("sex"));
                customer.setCusAddress(rs.getString("cusAddress"));
                return customer;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }
    
    public List<CustomerDTO> getCustomerByIdList(String custID) {
        
        List<CustomerDTO> list = new ArrayList<>();
        String sql = "SELECT [custID]\n"
                + "      ,[custName]\n"
                + "      ,[phone]\n"
                + "      ,[sex]\n"
                + "      ,[cusAddress]\n"
                + "  FROM [dbo].[Customer]\n"
                + "  WHERE custID = ?";

        try {
            Connection cnn = DBUtil.getConnection();
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, custID);
            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                CustomerDTO customer = new CustomerDTO();
                customer.setCustID(rs.getString("custID"));
                customer.setCustName(rs.getString("custName"));
                customer.setPhone(rs.getString("phone"));
                customer.setSex(rs.getString("sex"));
                customer.setCusAddress(rs.getString("cusAddress"));
                list.add(customer);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // Search customers by name
    public List<CustomerDTO> searchCustomersByName(String name) {
        List<CustomerDTO> customers = new ArrayList<>();
        String sql = "SELECT [custID]\n"
                + "      ,[custName]\n"
                + "      ,[phone]\n"
                + "      ,[sex]\n"
                + "      ,[cusAddress]\n"
                + "  FROM [dbo].[Customer]\n"
                + "  WHERE [custName] LIKE ?";

        try {
            Connection cnn = DBUtil.getConnection();
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, "%" + name + "%");
            ResultSet rs = st.executeQuery();

            while (rs.next()) {
                CustomerDTO customer = new CustomerDTO();
                customer.setCustID(rs.getString("custID"));
                customer.setCustName(rs.getString("custName"));
                customer.setPhone(rs.getString("phone"));
                customer.setSex(rs.getString("sex"));
                customer.setCusAddress(rs.getString("cusAddress"));
                customers.add(customer);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return customers;
    }

  
    public boolean updateCustomer(CustomerDTO customer) {
        String sql = "UPDATE Customer SET custName = ?, phone = ?, sex = ?, cusAddress = ? WHERE custID = ?";

        try {
            Connection cnn = DBUtil.getConnection();
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, customer.getCustName());
            st.setString(2, customer.getPhone());
            st.setString(3, customer.getSex().trim());
            st.setString(4, customer.getCusAddress());
            st.setString(5, customer.getCustID());

            int affectedRows = st.executeUpdate();
            return affectedRows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

 
    public boolean deleteCustomer(String custID) {
        String sql = "DELETE FROM Customer WHERE custID = ?";

        try {
            Connection cnn = DBUtil.getConnection();
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, custID);

            int affectedRows = st.executeUpdate();
            return affectedRows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    
    public CustomerDTO checkCustomerExistWithInvoice(String custId) {
    String sql = "SELECT c.[custID], c.[custName], c.[phone], c.[sex], c.[cusAddress] " +
                 "FROM [dbo].[Customer] c " +
                 "JOIN [dbo].[SalesInvoice] s ON c.custID = s.custID " +
                 "WHERE c.custID = ?";

    try {
       Connection cnn = DBUtil.getConnection();
         PreparedStatement st = cnn.prepareStatement(sql);
        st.setString(1, custId.trim());
        ResultSet rs = st.executeQuery();

        if (rs.next()) {
           CustomerDTO c = new CustomerDTO(
                rs.getString("custID"),
                rs.getString("custName"),
                rs.getString("phone"),
                rs.getString("sex"),
                rs.getString("cusAddress"));
                   
                   return c;
            
        }

    } catch (Exception e) {
        e.printStackTrace();
    }
    return null;
}

    public CustomerDTO getNextCustomerId(String custId) {
        String sql = "SELECT [custID]\n"
                + "      ,[custName]\n"
                + "      ,[phone]\n"
                + "      ,[sex]\n"
                + "      ,[cusAddress]\n"
                + "  FROM [dbo].[Customer]\n"
                + "  WHERE custID = ?";

        try {
            Connection cnn = DBUtil.getConnection();
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, custId.trim());
            ResultSet rs = st.executeQuery();

            if (rs.next()) {
                CustomerDTO cust = new CustomerDTO();
                cust.setCustID(rs.getString("custID"));
                cust.setCustName(rs.getString("custName"));
                cust.setPhone("phone");
                cust.setSex("sex");
                cust.setCusAddress("cusAddress");
                return cust;
            }

        } catch (Exception e) {
        }

        return null;
    }
}
