import ProcessData.AccountProcess;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "doRegister", urlPatterns = {"/doRegister"})
public class doRegister extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String user = request.getParameter("txtUser");
        String pass = request.getParameter("txtPass");
        String fullName = request.getParameter("txtFullName");

        AccountProcess acc = new AccountProcess();
        acc.InsertAccount(user, pass, fullName);
        
        // Đăng ký xong tự động chuyển về trang Đăng nhập
        response.sendRedirect("login.jsp");
    }
}