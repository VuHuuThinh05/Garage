package dtos;
public class CarsDTO {
    private String carID;
    private String serialNumber;
    private String model;
    private String colour;
    private String year;
    private String carPrice;
    
    public CarsDTO() {}
    
    public CarsDTO(String carID, String serialNumber, String model, String colour, String year, String carPrice) {
        this.carID = carID;
        this.serialNumber = serialNumber;
        this.model = model;
        this.colour = colour;
        this.year = year;
        this.carPrice = carPrice;
    }
    

    public String getCarID() {
        return carID;
    }
    
    public void setCarID(String carID) {
        this.carID = carID;
    }
    
    public String getSerialNumber() {
        return serialNumber;
    }
    
    public void setSerialNumber(String serialNumber) {
        this.serialNumber = serialNumber;
    }
    
    public String getModel() {
        return model;
    }
    
    public void setModel(String model) {
        this.model = model;
    }
    
    public String getColour() {
        return colour;
    }
    
    public void setColour(String colour) {
        this.colour = colour;
    }
    
    public String getYear() {
        return year;
    }
    
    public void setYear(String year) {
        this.year = year;
    }
    
    public String getCarPrice() {
        return carPrice;
    }
    
    public void setCarPrice(String carPrice) {
        this.carPrice = carPrice;
    }

    @Override
    public String toString() {
        return "CarsDTO{" + "carID=" + carID + ", serialNumber=" + serialNumber + ", model=" + model + ", colour=" + colour + ", year=" + year + ", carPrice=" + carPrice + '}';
    }
    
}
