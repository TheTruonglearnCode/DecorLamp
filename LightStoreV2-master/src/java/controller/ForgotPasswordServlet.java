package controller;

import dao.UserDAO;
import java.io.IOException;
import java.util.Random;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet(name = "ForgotPasswordServlet", urlPatterns = {"/forgot-password", "/reset-password"})
public class ForgotPasswordServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getServletPath();
        if ("/reset-password".equals(action)) {
            HttpSession session = request.getSession();
            String email = (String) session.getAttribute("reset_email");
            
            if (email == null) {
                request.setAttribute("error", "Phiên làm việc đã hết hạn! Vui lòng yêu cầu lại mã xác nhận.");
                response.sendRedirect(request.getContextPath() + "/forgot-password");
                return;
            }
            
            request.getRequestDispatcher("/reset-password.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/forgot-password.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getServletPath();
        
        if ("/forgot-password".equals(action)) {
            String email = request.getParameter("email");
            String code = request.getParameter("code");
            
            // Nếu người dùng nhập code để xác thực
            if (code != null && !code.isEmpty()) {
                HttpSession session = request.getSession();
                String sessionCode = (String) session.getAttribute("reset_code");
                String sessionEmail = (String) session.getAttribute("reset_email");
                
                if (sessionCode == null || !sessionCode.equals(code)) {
                    request.setAttribute("error", "Mã xác nhận không đúng!");
                    request.setAttribute("email", sessionEmail);
                    request.getRequestDispatcher("/forgot-password.jsp").forward(request, response);
                    return;
                }
                
                // Code đúng, chuyển sang trang reset password
                response.sendRedirect(request.getContextPath() + "/reset-password");
                return;
            }
            
            // Nếu người dùng nhập email để yêu cầu code
            try {
                UserDAO dao = new UserDAO();
                User user = dao.getUserByEmail(email);
                
                if (user == null) {
                    request.setAttribute("error", "Email không tồn tại trong hệ thống!");
                    request.getRequestDispatcher("/forgot-password.jsp").forward(request, response);
                    return;
                }
                
                // Tạo verification code
                String verificationCode = generateVerificationCode();
                HttpSession session = request.getSession();
                session.setAttribute("reset_code", verificationCode);
                session.setAttribute("reset_email", email);
                session.setMaxInactiveInterval(15 * 60); // 15 phút
                
                // HIỂN THỊ CODE TRỰC TIẾP (không gửi email)
                request.setAttribute("verificationCode", verificationCode);
                request.setAttribute("email", email);
                request.setAttribute("message", "Yêu cầu đặt lại mật khẩu thành công! Nhập mã xác nhận bên dưới để tiếp tục.");
                request.getRequestDispatcher("/forgot-password.jsp").forward(request, response);
                
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
                request.getRequestDispatcher("/forgot-password.jsp").forward(request, response);
            }
            
        } else if ("/reset-password".equals(action)) {
            String password = request.getParameter("password");
            String confirmPassword = request.getParameter("confirmPassword");
            
            HttpSession session = request.getSession();
            String email = (String) session.getAttribute("reset_email");
            
            if (email == null) {
                request.setAttribute("error", "Phiên làm việc đã hết hạn! Vui lòng yêu cầu lại mã xác nhận.");
                response.sendRedirect(request.getContextPath() + "/forgot-password");
                return;
            }
            
            if (!password.equals(confirmPassword)) {
                request.setAttribute("error", "Mật khẩu xác nhận không khớp!");
                request.getRequestDispatcher("/reset-password.jsp").forward(request, response);
                return;
            }
            
            if (password.length() < 6) {
                request.setAttribute("error", "Mật khẩu phải có ít nhất 6 ký tự!");
                request.getRequestDispatcher("/reset-password.jsp").forward(request, response);
                return;
            }
            
            try {
                UserDAO dao = new UserDAO();
                User user = dao.getUserByEmail(email);
                user.setPassword(BCrypt.hashpw(password, BCrypt.gensalt()));
                
                boolean success = dao.updatePassword(user);
                
                if (success) {
                    session.removeAttribute("reset_code");
                    session.removeAttribute("reset_email");
                    response.sendRedirect(request.getContextPath() + "/LoginServlet?reset=success");
                } else {
                    request.setAttribute("error", "Đặt lại mật khẩu thất bại!");
                    request.getRequestDispatcher("/reset-password.jsp").forward(request, response);
                }
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Lỗi hệ thống: " + e.getMessage());
                request.getRequestDispatcher("/reset-password.jsp").forward(request, response);
            }
        }
    }
    
    private String generateVerificationCode() {
        Random random = new Random();
        StringBuilder code = new StringBuilder();
        for (int i = 0; i < 6; i++) {
            code.append(random.nextInt(10));
        }
        return code.toString();
    }
}