import ProcessData.HopDongProcess;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "doHopDong", urlPatterns = {"/doHopDong"})
public class doHopDong extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        int ma = Integer.parseInt(request.getParameter("txtMaHD"));
        int phong = Integer.parseInt(request.getParameter("selPhong"));
        int khach = Integer.parseInt(request.getParameter("selKhach"));
        String bd = request.getParameter("txtNgayBD");
        String kt = request.getParameter("txtNgayKT");
        double coc = Double.parseDouble(request.getParameter("txtTienCoc"));
        String dk = request.getParameter("txtDieuKhoan");

        new HopDongProcess().InsertHopDong(ma, phong, khach, bd, kt, coc, dk);
        response.sendRedirect("page_HopDong.jsp");
    }
}