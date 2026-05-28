import ProcessData.HoaDonProcess;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "doHoaDon", urlPatterns = {"/doHoaDon"})
public class doHoaDon extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        HoaDonProcess hdProcess = new HoaDonProcess();

        try {
            if ("insert".equals(action)) {
                // 1. Lấy thông tin cơ bản
                int maPhong = Integer.parseInt(request.getParameter("selMaPhong"));
                int thang = Integer.parseInt(request.getParameter("txtThang"));
                int nam = Integer.parseInt(request.getParameter("txtNam"));

                // 2. Lấy "SỐ CHỮ" người dùng nhập từ giao diện
                double soDien = Double.parseDouble(request.getParameter("txtTienDien"));
                double soNuoc = Double.parseDouble(request.getParameter("txtTienNuoc"));
                double tienPhong = Double.parseDouble(request.getParameter("txtTienPhong"));

                // 3. THỰC HIỆN PHÉP NHÂN (Đổi từ số chữ sang thành tiền)
                // Giả sử: Điện 3.500đ/số, Nước 15.000đ/khối
                double thanhTienDien = soDien * 3500;
                double thanhTienNuoc = soNuoc * 15000;

                // 4. Lưu vào Database (Lưu số tiền đã nhân, không phải lưu số chữ)
                hdProcess.InsertHoaDon(maPhong, thang, nam, thanhTienDien, thanhTienNuoc, tienPhong);
                
            } else if ("pay".equals(action)) {
                int maHD = Integer.parseInt(request.getParameter("txtMaHD"));
                hdProcess.ThanhToanHoaDon(maHD);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Chạy xong điều hướng lại về trang hóa đơn để xem kết quả
        response.sendRedirect("page_HoaDon.jsp");
    }
}