package daos;
import dtos.CarsDTO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import utils.DBUtil;

public class CarDAO {

  public List<CarsDTO> searchCars(String serialNumber, String model, String year) {
    Connection conn = null;
    List<CarsDTO> cars = new ArrayList<>();
    
    try {
        String sql = "SELECT [carID], [serialNumber], [model], [colour], [year], [carPrice] FROM [dbo].[Cars] WHERE 1=1";
        
        if (serialNumber != null && !serialNumber.isEmpty()) {
            sql += " AND [serialNumber] = ?";
        }
        if (model != null && !model.isEmpty()) {
            sql += " AND [model] = ?";
        }
        if (year != null && !year.isEmpty()) {
            sql += " AND [year] = ?";
        }
        
        conn = DBUtil.getConnection();
        PreparedStatement stmt = conn.prepareStatement(sql);
        
        int index = 1;
        if (serialNumber != null && !serialNumber.isEmpty()) {
            stmt.setString(index++, serialNumber.trim());
        }
        if (model != null && !model.isEmpty()) {
            stmt.setString(index++, model.trim());
        }
        if (year != null && !year.isEmpty()) {
            stmt.setString(index++, year.trim());
        }
        
        ResultSet rs = stmt.executeQuery();
        while (rs.next()) {
            CarsDTO car = new CarsDTO();
            car.setCarID(rs.getString("carID"));
            car.setSerialNumber(rs.getString("serialNumber"));
            car.setModel(rs.getString("model"));
            car.setColour(rs.getString("colour"));
            car.setYear(rs.getString("year"));
            car.setCarPrice(rs.getString("carPrice"));
            
            cars.add(car);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    
    return cars;
}


    public boolean createCar(CarsDTO car) {
    String sql = "INSERT INTO Cars (carID, serialNumber, model, colour, year, carPrice) VALUES (?, ?, ?, ?, ?, ?)";
    
    try {
        Connection conn = DBUtil.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, car.getCarID());
        pstmt.setString(2, car.getSerialNumber());
        pstmt.setString(3, car.getModel());
        pstmt.setString(4, car.getColour());
        pstmt.setString(5, car.getYear());
        pstmt.setString(6, car.getCarPrice());
        
        int affectedRows = pstmt.executeUpdate();
        return affectedRows > 0;
    } catch (Exception e) {
        System.out.println(e);
        return false;
    }
}

public CarsDTO getCarById(String carID) {
     
    String sql = "SELECT carID, serialNumber, model, colour, year, carPrice FROM Cars WHERE carID = ?";
    
    try {
        Connection conn = DBUtil.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, carID);
        ResultSet rs = pstmt.executeQuery();
        if (rs.next()) {
           CarsDTO car = new CarsDTO();
            car.setCarID(rs.getString("carID"));
            car.setSerialNumber(rs.getString("serialNumber"));
            car.setModel(rs.getString("model"));
            car.setColour(rs.getString("colour"));
            car.setYear(rs.getString("year"));
            car.setCarPrice(rs.getString("carPrice"));
            return car;
        }
    } catch (Exception e) {
        System.out.println(e);
    }
    return null;
}

public List<CarsDTO> getCarByIdList(String carID) {
    List<CarsDTO> list = new ArrayList<>();
    
    String sql = "SELECT carID, serialNumber, model, colour, year, carPrice FROM Cars WHERE carID = ?";
    
    try {
        Connection conn = DBUtil.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, carID);
        ResultSet rs = pstmt.executeQuery();
        while (rs.next()) {
           CarsDTO car = new CarsDTO();
            car.setCarID(rs.getString("carID"));
            car.setSerialNumber(rs.getString("serialNumber"));
            car.setModel(rs.getString("model"));
            car.setColour(rs.getString("colour"));
            car.setYear(rs.getString("year"));
            car.setCarPrice(rs.getString("carPrice"));
            list.add(car);
        }
    } catch (Exception e) {
        System.out.println(e);
    }
    return list;
}


public List<CarsDTO> searchCarsBySerialNumber(String serialNumber) {
    List<CarsDTO> cars = new ArrayList<>();
    String sql = "SELECT carID, serialNumber, model, colour, year, carPrice FROM Cars WHERE serialNumber LIKE ?";
    
    try {
        Connection conn = DBUtil.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, "%" + serialNumber + "%");
        ResultSet rs = pstmt.executeQuery();
        while (rs.next()) {
            CarsDTO car = new CarsDTO();
            car.setCarID(rs.getString("carID"));
            car.setSerialNumber(rs.getString("serialNumber"));
            car.setModel(rs.getString("model"));
            car.setColour(rs.getString("colour"));
            car.setYear(rs.getString("year"));
            car.setCarPrice(rs.getString("carPrice"));
            cars.add(car);
        }
    } catch (Exception e) {
        System.out.println(e);
    }
    return cars;
}

public boolean updateCar(CarsDTO car) {
    String sql = "UPDATE Cars SET serialNumber = ?, model = ?, colour = ?, year = ?, carPrice = ? WHERE carID = ?";
    
    try {
        Connection conn = DBUtil.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, car.getSerialNumber());
        pstmt.setString(2, car.getModel());
        pstmt.setString(3, car.getColour());
        pstmt.setString(4, car.getYear());
        pstmt.setString(5, car.getCarPrice());
        pstmt.setString(6, car.getCarID());
        
        int affectedRows = pstmt.executeUpdate();
        return affectedRows > 0;
    } catch (Exception e) {
        System.out.println(e);
        return false;
    }
}

public boolean deleteCar(String carID) {
    String sql = "DELETE FROM Cars WHERE carID = ?";
    
    try {
        Connection conn = DBUtil.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, carID);
        
        int affectedRows = pstmt.executeUpdate();
        return affectedRows > 0;
    } catch (Exception e) {
        System.out.println(e);
        return false;
    }
}

public CarsDTO checkCarIDInAnotherTable(String carID) {
 
    String sql = "SELECT c.carID, c.serialNumber, c.model, c.colour, c.year, c.carPrice " +
                 "FROM Cars c JOIN ServiceTicket s ON c.carID = s.carID " +
                 "WHERE c.carID = ?";

    try {
        Connection conn = DBUtil.getConnection();
        PreparedStatement pstmt = conn.prepareStatement(sql);
        pstmt.setString(1, carID);
        ResultSet rs = pstmt.executeQuery();
        if (rs.next()) {
           CarsDTO  car = new CarsDTO();
            car.setCarID(rs.getString("carID"));
            car.setSerialNumber(rs.getString("serialNumber"));
            car.setModel(rs.getString("model"));
            car.setColour(rs.getString("colour"));
            car.setYear(rs.getString("year"));
            car.setCarPrice(rs.getString("carPrice"));
            
             return car;
        }
        rs.close();
        pstmt.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
   return null;
}

public boolean addCar(CarsDTO d) {
    int r = 0;
    Connection cn = null;
    PreparedStatement ps = null;
    
    try {
        cn = DBUtil.getConnection();
        if (cn != null) {
            String sql = "INSERT INTO [dbo].[Cars] " +
                         "([carID], [serialNumber], [model], [colour], [year], [carPrice]) " +
                         "VALUES (?, ?, ?, ?, ?, ?)";

            ps = cn.prepareStatement(sql);
            ps.setString(1, d.getCarID());
            ps.setString(2, d.getSerialNumber());
            ps.setString(3, d.getModel());
            ps.setString(4, d.getColour());
            ps.setString(5, d.getYear());
            ps.setString(6, d.getCarPrice());
            
            r = ps.executeUpdate(); 
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try {
            if (ps != null) ps.close();
            if (cn != null) cn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    return r > 0; 
}



}
