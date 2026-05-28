package SCHEMA;

/**
 * @author Trương Văn Quang
 */
public class PHONGTRO { 
    private int MaPhong;
    private String TenPhong;
    private double GiaThue;
    private int MaLoai;
    private boolean TrangThai; 
    public PHONGTRO() { }

    public PHONGTRO(int MaPhong, String TenPhong, double GiaThue, int MaLoai, boolean TrangThai) {
        this.MaPhong = MaPhong;
        this.TenPhong = TenPhong;
        this.GiaThue = GiaThue;
        this.MaLoai = MaLoai;
        this.TrangThai = TrangThai;
    }

    // --- CÁC HÀM GETTER / SETTER ---
    public int getMaPhong() { return MaPhong; }
    public void setMaPhong(int MaPhong) { this.MaPhong = MaPhong; }

    public String getTenPhong() { return TenPhong; }
    public void setTenPhong(String TenPhong) { this.TenPhong = TenPhong; }

    public double getGiaThue() { return GiaThue; }
    public void setGiaThue(double GiaThue) { this.GiaThue = GiaThue; }

    public int getMaLoai() { return MaLoai; }
    public void setMaLoai(int MaLoai) { this.MaLoai = MaLoai; }

    public boolean isTrangThai() { return TrangThai; } 
    public void setTrangThai(boolean TrangThai) { this.TrangThai = TrangThai; } 
}