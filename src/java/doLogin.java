import ProcessData.AccountProcess;
import SCHEMA.TAIKHOAN;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "doLogin", urlPatterns = {"/doLogin"})
public class doLogin extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String user = request.getParameter("txtUsername");
        String pass = request.getParameter("txtPassword");

        AccountProcess accProcess = new AccountProcess();
        TAIKHOAN tk = accProcess.checkLogin(user, pass);

        if (tk != null) {
            // Nếu đăng nhập đúng -> Lưu vào Session
            HttpSession session = request.getSession();
            session.setAttribute("userLogin", tk);
            
            // Điều hướng sang trang Dashboard
            response.sendRedirect("dashboard.jsp");
        } else {
            // Nếu sai -> Trả về trang login kèm thông báo lỗi
            request.setAttribute("errorMessage", "Sai tên đăng nhập hoặc mật khẩu!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}