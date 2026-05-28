import ProcessData.PHONGTROS; 
import java.io.IOException; 
import javax.servlet.ServletException; 
import javax.servlet.annotation.WebServlet; 
import javax.servlet.http.HttpServlet; 
import javax.servlet.http.HttpServletRequest; 
import javax.servlet.http.HttpServletResponse; 

/**
 * @author Trương Văn Quang
 */
@WebServlet(name = "doQuanLyPhong", urlPatterns = {"/doQuanLyPhong"}) 
public class doQuanLyPhong extends HttpServlet { 

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException { 
        
        request.setCharacterEncoding("UTF-8"); // Xử lý lỗi font tiếng Việt
        
        String action = request.getParameter("action");
        PHONGTROS ptProcess = new PHONGTROS(); 

        try {
            if ("insert".equals(action)) {
                // Lấy dữ liệu từ Form Thêm Phòng
                int maPhong = Integer.parseInt(request.getParameter("txtMaPhong").trim());
                String tenPhong = request.getParameter("txtTenPhong"); 
                double giaThue = Double.parseDouble(request.getParameter("txtGiaThue").trim());
                int maLoai = Integer.parseInt(request.getParameter("selMaLoai").trim()); 
                
                // Trạng thái checkbox (nếu được tick thì khác null)
                boolean trangThai = request.getParameter("ckbTrangThai") != null; 

                // Thực thi thêm vào DB
                ptProcess.InsertPhong(maPhong, tenPhong, giaThue, maLoai, trangThai);
                
            } else if ("delete".equals(action)) {
                // Lấy Mã phòng để xóa
                int maPhong = Integer.parseInt(request.getParameter("txtMaPhong").trim());
                ptProcess.DeletePhong(maPhong);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // Dù thêm hay xóa xong, đều điều hướng trở lại trang danh sách
        response.sendRedirect("page_QuanLyPhong.jsp"); 
    }
}