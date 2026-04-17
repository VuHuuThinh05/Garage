/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package daos;
import dtos.StatisticsDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.ArrayList;

import utils.DBUtil;

/**
 *
 * @author tdinh
 */
public class StatisticDAO {

    Connection cn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    public ArrayList<StatisticsDTO> getStatistics() {
        ArrayList<StatisticsDTO> list = new ArrayList<>();
        String sql = "SELECT YEAR(invoiceDate) AS SaleYear, COUNT(carID) AS CarsSold "
                + "FROM SalesInvoice "
                + "WHERE invoiceProcess = 'processed' "
                + "GROUP BY YEAR(invoiceDate) "
                + "ORDER BY SaleYear";
        try {
            cn = DBUtil.getConnection();
            ps = cn.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new StatisticsDTO(rs.getInt("SaleYear"), rs.getInt("CarsSold")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            closeResources();
        }
        return list;
    }

    public ArrayList<StatisticsDTO> getCarSalesRevenueByYear() {
        ArrayList<StatisticsDTO> list = new ArrayList<>();
        String sql = "SELECT YEAR(SI.invoiceDate) AS SaleYear, "
                + "SUM(C.carPrice) AS TotalRevenue "
                + "FROM SalesInvoice SI "
                + "JOIN Cars C ON SI.carID = C.carID "
                + "WHERE SI.invoiceProcess = 'processed' "
                + "GROUP BY YEAR(SI.invoiceDate) "
                + "ORDER BY SaleYear";
        try {
            cn = DBUtil.getConnection();
            ps = cn.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new StatisticsDTO(rs.getInt("SaleYear"), rs.getDouble("TotalRevenue")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            closeResources();
        }
        return list;
    }

    public ArrayList<StatisticsDTO> getBestSellingCarModels() {
        ArrayList<StatisticsDTO> list = new ArrayList<>();
        String sql = "SELECT C.model AS CarModel, COUNT(SI.carID) AS CarsSold "
                + "FROM SalesInvoice SI "
                + "JOIN Cars C ON SI.carID = C.carID "
                + "WHERE SI.invoiceProcess = 'processed' "
                + "GROUP BY C.model "
                + "ORDER BY CarsSold DESC, C.model";
        try {
            cn = DBUtil.getConnection();
            ps = cn.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new StatisticsDTO(rs.getString("CarModel"), rs.getInt("CarsSold")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            closeResources();
        }
        return list;
    }

    public ArrayList<StatisticsDTO> getBestUsedParts() {
        ArrayList<StatisticsDTO> list = new ArrayList<>();
        String sql = "SELECT P.partID, P.partName, SUM(PU.numberUsed) AS TotalUsed "
                + "FROM Parts P "
                + "JOIN PartsUsed PU ON P.partID = PU.partID "
                + "GROUP BY P.partID, P.partName "
                + "ORDER BY TotalUsed DESC, P.partName";
        try {
            cn = DBUtil.getConnection();
            ps = cn.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new StatisticsDTO(rs.getString("partID"), rs.getString("partName"), rs.getInt("TotalUsed")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            closeResources();
        }
        return list;
    }

    public ArrayList<StatisticsDTO> getTopMechanics() {
        ArrayList<StatisticsDTO> list = new ArrayList<>();
        String sql = "SELECT TOP 3 M.mechanicID, M.mechanicName, COUNT(SM.serviceTicketID) AS RepairCount "
                + "FROM ServiceMehanic SM "
                + "JOIN Mechanic M ON SM.mechanicID = M.mechanicID "
                + "GROUP BY M.mechanicID, M.mechanicName "
                + "ORDER BY RepairCount DESC, M.mechanicName";
        try {
            cn = DBUtil.getConnection();
            ps = cn.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new StatisticsDTO(rs.getString("mechanicID"), rs.getString("mechanicName"), rs.getString("RepairCount")));
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            closeResources();
        }
        return list;
    }

    private void closeResources() {
        try {
            if (rs != null) {
                rs.close();
            }
            if (ps != null) {
                ps.close();
            }
            if (cn != null) {
                cn.close();
            }
        } catch (Exception e) {
            System.out.println("Error closing resources: " + e.getMessage());
        }
    }
}
