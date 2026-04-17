/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dtos;

import java.io.Serializable;

/**
 *
 * @author tdinh
 */
public class StatisticsDTO implements Serializable{

    private int saleYear;
    private int carsSold;
    private double totalRevenue;
    private String carModel;
    private String partID;
    private String partName;
    private int totalUsed;
    private String mechanicID;
    private String mechanicName;
    private String repairCount;

    public StatisticsDTO(int saleYear, int carsSold) {
        this.saleYear = saleYear;
        this.carsSold = carsSold;
    }

    public StatisticsDTO(String carModel, int carsSold) {
        this.carModel = carModel;
        this.carsSold = carsSold;
    }

    public StatisticsDTO(String mechanicID, String mechanicName, String repairCount) {
        this.mechanicID = mechanicID;
        this.mechanicName = mechanicName;
        this.repairCount = repairCount;
    }

    public StatisticsDTO(String partID, String partName, int totalUsed) {
        this.partID = partID;
        this.partName = partName;
        this.totalUsed = totalUsed;
    }

    public StatisticsDTO(int saleYear, double totalRevenue) {
        this.saleYear = saleYear;
        this.totalRevenue = totalRevenue;
    }

    public String getMechanicID() {
        return mechanicID;
    }

    public void setMechanicID(String mechanicID) {
        this.mechanicID = mechanicID;
    }

    public String getMechanicName() {
        return mechanicName;
    }

    public void setMechanicName(String mechanicName) {
        this.mechanicName = mechanicName;
    }

    public String getRepairCount() {
        return repairCount;
    }

    public void setRepairCount(String repairCount) {
        this.repairCount = repairCount;
    }

    public String getPartID() {
        return partID;
    }

    public void setPartID(String partID) {
        this.partID = partID;
    }

    public String getPartName() {
        return partName;
    }

    public void setPartName(String partName) {
        this.partName = partName;
    }

    public int getTotalUsed() {
        return totalUsed;
    }

    public void setTotalUsed(int totalUsed) {
        this.totalUsed = totalUsed;
    }

    public String getCarModel() {
        return carModel;
    }

    public void setCarModel(String carModel) {
        this.carModel = carModel;
    }

    public int getCarsSold() {
        return carsSold;
    }

    public void setCarsSold(int carsSold) {
        this.carsSold = carsSold;
    }

    public int getSaleYear() {
        return saleYear;
    }

    public void setSaleYear(int saleYear) {
        this.saleYear = saleYear;
    }

    public double getTotalRevenue() {
        return totalRevenue;
    }

    public void setTotalRevenue(double totalRevenue) {
        this.totalRevenue = totalRevenue;
    }

    @Override
    public String toString() {
        return "StatisticsDTO{" + "saleYear=" + saleYear + ", carsSold=" + carsSold + ", totalRevenue=" + totalRevenue + ", carModel=" + carModel + ", partID=" + partID + ", partName=" + partName + ", totalUsed=" + totalUsed + ", mechanicID=" + mechanicID + ", mechanicName=" + mechanicName + ", repairCount=" + repairCount + '}';
    }
    
    

}
