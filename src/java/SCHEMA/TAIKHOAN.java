package SCHEMA;

public class TAIKHOAN {
    private String username;
    private String password;
    private String fullName;
    private String role;

    public TAIKHOAN() {}
    // Thêm các Getter/Setter cho 4 thuộc tính trên
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
}