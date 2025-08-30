package Models;

public class Bus {
    private int id;
    private String busNumber;
    private String description;
    
    public Bus() {}
    public Bus(String busNumber, String description) {
        this.busNumber = busNumber;
        this.description = description;
    }

    // getters & setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getBusNumber() { return busNumber; }
    public void setBusNumber(String busNumber) { this.busNumber = busNumber; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}
