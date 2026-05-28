package SCHEMA;
import java.util.Date;

public class HOPDONG {
    private int maHD;
    private int maPhong;
    private int maKhach;
    private String ngayBatDau; // Dùng String để dễ truyền lên JSP
    private String ngayKetThuc;
    private double tienCoc;
    private String dieuKhoan;

    public HOPDONG() {}
    // Getters and Setters
    public int getMaHD() { return maHD; }
    public void setMaHD(int maHD) { this.maHD = maHD; }
    public int getMaPhong() { return maPhong; }
    public void setMaPhong(int maPhong) { this.maPhong = maPhong; }
    public int getMaKhach() { return maKhach; }
    public void setMaKhach(int maKhach) { this.maKhach = maKhach; }
    public String getNgayBatDau() { return ngayBatDau; }
    public void setNgayBatDau(String ngayBatDau) { this.ngayBatDau = ngayBatDau; }
    public String getNgayKetThuc() { return ngayKetThuc; }
    public void setNgayKetThuc(String ngayKetThuc) { this.ngayKetThuc = ngayKetThuc; }
    public double getTienCoc() { return tienCoc; }
    public void setTienCoc(double tienCoc) { this.tienCoc = tienCoc; }
    public String getDieuKhoan() { return dieuKhoan; }
    public void setDieuKhoan(String dieuKhoan) { this.dieuKhoan = dieuKhoan; }
}