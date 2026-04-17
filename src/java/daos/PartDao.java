/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package daos;

import dtos.PartDTO;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.http.Part;
import utils.DBUtil;

/**
 *
 * @author Admin
 */
public class PartDao {

    private static String GET_PART_BY_NAME = "SELECT * FROM PARTS WHERE PartName like ?";
    private static String GET_ALL_PARTS = "SELECT * FROM PARTS";
    private static String POST_PART_ITEM = "INSERT INTO PARTS VALUES(?,?,?,?)";

    private static String DELETE_PART_BY_ID = "DELETE FROM PARTS WHERE PARTID = ?";
    private static String UPDATE_PART_BY_ID = "UPDATE PARTS SET PARTNAME = ?, PURCHASEPRICE = ?, RETAILPRICE = ? WHERE PARTID = ?";

    public List<PartDTO> GetListParts() throws SQLException {
        Connection cnn = null;
        PreparedStatement preStm = null;
        ResultSet rs = null;
        List<PartDTO> listPart = new ArrayList<>();
        try {
            cnn = DBUtil.getConnection();
            preStm = cnn.prepareStatement(GET_ALL_PARTS);
            rs = preStm.executeQuery();
            while (rs.next()) {
                listPart.add(new PartDTO(rs.getBigDecimal(1).intValue(), rs.getString(2), rs.getDouble(3), rs.getDouble(4)));
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            if (cnn != null) {
                cnn.close();
            }

            if (rs != null) {
                rs.close();
            }

            if (preStm != null) {
                preStm.close();
            }
        }
        return listPart;
    }

    public List<PartDTO> GetListPartsByName(String name) throws SQLException {
        Connection cnn = null;
        PreparedStatement preStm = null;
        ResultSet rs = null;
        List<PartDTO> listPart = new ArrayList<>();
        try {
            cnn = DBUtil.getConnection();
            preStm = cnn.prepareStatement(GET_PART_BY_NAME);
            preStm.setString(1, "%" + name.trim() + "%");
            rs = preStm.executeQuery();
            while (rs.next()) {
                listPart.add(new PartDTO(rs.getBigDecimal(1).intValue(), rs.getString(2), rs.getDouble(3), rs.getDouble(4)));
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            if (cnn != null) {
                cnn.close();
            }

            if (preStm != null) {
                preStm.close();
            }

            if (rs != null) {
                rs.close();
            }
        }
        return listPart;
    }

    public boolean InsertPart(PartDTO item) throws SQLException {
        Connection cnn = null;
        PreparedStatement preStm = null;
        boolean check = false;
        try {
            cnn = DBUtil.getConnection();
            preStm = cnn.prepareStatement(POST_PART_ITEM);
            preStm.setBigDecimal(1, new BigDecimal(item.getPartID()));
            preStm.setString(2, item.getPartName());
            preStm.setDouble(3, item.getPurchasePrice());
            preStm.setDouble(4, item.getRetailPrice());
            check = preStm.executeUpdate() > 0 ? true : false;
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            if (cnn != null) {
                cnn.close();
            }

            if (preStm != null) {
                preStm.close();
            }
        }
        return check;
    }

    public PartDTO GetPartById(int partId) throws SQLException {
        String sql = "SELECT [partID], [partName], [purchasePrice], [retailPrice] FROM [dbo].[Parts] WHERE partID = ?";
        Connection cnn = null;
        PreparedStatement preStm = null;
        ResultSet rs = null;

        try {
            cnn = DBUtil.getConnection();
            preStm = cnn.prepareStatement(sql);
            preStm.setInt(1, partId);
            rs = preStm.executeQuery();

            if (rs.next()) {
                PartDTO part = new PartDTO();
                part.setPartID(rs.getInt("partID"));
                part.setPartName(rs.getString("partName"));
                part.setPurchasePrice(rs.getDouble("purchasePrice"));
                part.setRetailPrice(rs.getDouble("retailPrice"));
                return part;
            } else {
                throw new SQLException("No part found with ID: " + partId);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            throw new SQLException("Error fetching part by ID: " + partId, ex);
        } finally {
            if (rs != null) {
                try {
                    rs.close();
                } catch (SQLException ignored) {
                }
            }
            if (preStm != null) {
                try {
                    preStm.close();
                } catch (SQLException ignored) {
                }
            }
            if (cnn != null) {
                try {
                    cnn.close();
                } catch (SQLException ignored) {
                }
            }
        }
    }

    public boolean DeletePartByID(String partId) throws SQLException {
        Connection cnn = null;
        PreparedStatement preStm = null;
        boolean check = false;
        try {
            cnn = DBUtil.getConnection();
            preStm = cnn.prepareStatement(DELETE_PART_BY_ID);
            preStm.setString(1, partId);
            check = preStm.executeUpdate() > 0 ? true : false;
            
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            if (cnn != null) {
                cnn.close();
            }

            if (preStm != null) {
                preStm.close();
            }
        }
        return check;
    }

    public boolean UpdatPartByID(PartDTO item) throws SQLException {
        Connection cnn = null;
        PreparedStatement preStm = null;
        boolean check = false;
        try {
            cnn = DBUtil.getConnection();
            preStm = cnn.prepareStatement(UPDATE_PART_BY_ID);
            preStm.setString(1, item.getPartName());
            preStm.setDouble(2, item.getPurchasePrice());
            preStm.setDouble(3, item.getRetailPrice());
            preStm.setBigDecimal(4, new BigDecimal(item.getPartID()));
            check = preStm.executeUpdate() > 0 ? true : false;
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            if (cnn != null) {
                cnn.close();
            }
            if (preStm != null) {
                preStm.close();
            }
        }
        return check;
    }

    public PartDTO getPartByIdToCheck(String partID) {
        String sql = "SELECT p.partID, p.partName, p.purchasePrice, p.retailPrice "
                + "FROM Parts p "
                + "JOIN PartsUsed pu ON p.partID = pu.partID "
                + "WHERE p.partID = ?";

        try {
            Connection cnn = DBUtil.getConnection();
            PreparedStatement st = cnn.prepareStatement(sql);
            st.setString(1, partID.trim());

            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                PartDTO p = new PartDTO(
                        rs.getInt("partID"),
                        rs.getString("partName"),
                        rs.getDouble("purchasePrice"),
                        rs.getDouble("retailPrice")
                );

                return p;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

}
