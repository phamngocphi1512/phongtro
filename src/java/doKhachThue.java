import ProcessData.KhachThueProcess;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "doKhachThue", urlPatterns = {"/doKhachThue"})
public class doKhachThue extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        KhachThueProcess ktProcess = new KhachThueProcess();

        if ("insert".equals(action)) {
            int ma = Integer.parseInt(request.getParameter("txtMaKhach"));
            String ten = request.getParameter("txtTenKhach");
            String sdt = request.getParameter("txtSDT");
            String cccd = request.getParameter("txtCCCD");
            String que = request.getParameter("txtQueQuan");
            ktProcess.InsertKhach(ma, ten, sdt, cccd, que);
        } else if ("delete".equals(action)) {
            int ma = Integer.parseInt(request.getParameter("txtMaKhach"));
            ktProcess.DeleteKhach(ma);
        }
        response.sendRedirect("page_KhachThue.jsp");
    }
}