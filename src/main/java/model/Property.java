package model;

public class Property {

    private int id;
    private String title;
    private String location;
    private double rent;
    private int owner_id;
    private String image;
    private String rent_type;
    private String available;

    public String getRent_type() { return rent_type; }
    public void setRent_type(String rent_type) { this.rent_type = rent_type; }

    public String getAvailable() { return available; }
    public void setAvailable(String available) { this.available = available; }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public double getRent() { return rent; }
    public void setRent(double rent) { this.rent = rent; }

    public int getOwner_id() { return owner_id; }
    public void setOwner_id(int owner_id) { this.owner_id = owner_id; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
}