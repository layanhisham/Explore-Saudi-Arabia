package seproject;

public class Place {
    
    String name;
    String budget;
  String city;
    String category;
int ID;
    private byte [] picture;
    public Place(int ID,String name, String budget, String city, String category,byte[] picture) {
        this.name = name;
        this.budget = budget;
        this.city = city;
        this.category = category;
    }
  public int getID() {
        return ID;
    }
    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getBudget() {
        return budget;
    }

    public void setBudget(String budget) {
        this.budget = budget;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }
 
    public byte[] getPicture() {
        return picture;
    }   
    
}
