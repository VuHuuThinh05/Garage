/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dtos;


/**
 *
 * @author Admin
 */
public class PartDTO {
    private int PartID;
    private String PartName;
    private double PurchasePrice;
    private double RetailPrice;

    public PartDTO() {
    }

    public PartDTO(int PartID, String PartName, double PurchasePrice, double RetailPrice) {
        this.PartID = PartID;
        this.PartName = PartName;
        this.PurchasePrice = PurchasePrice;
        this.RetailPrice = RetailPrice;
    }

    public int getPartID() {
        return PartID;
    }

    public void setPartID(int PartID) {
        this.PartID = PartID;
    }

    public String getPartName() {
        return PartName;
    }

    public void setPartName(String PartName) {
        this.PartName = PartName;
    }

    public double getPurchasePrice() {
        return PurchasePrice;
    }

    public void setPurchasePrice(double PurchasePrice) {
        this.PurchasePrice = PurchasePrice;
    }

    public double getRetailPrice() {
        return RetailPrice;
    }

    public void setRetailPrice(double RetailPrice) {
        this.RetailPrice = RetailPrice;
    }

    
    @Override
    public String toString() {
        return "PartDTO{" + "PartID=" + PartID + ", PartName=" + PartName + ", PurchasePrice=" + PurchasePrice + ", RetailPrice=" + RetailPrice + '}';
    }



   
}
