package controller;

import com.google.gson.JsonObject;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import utils.GeminiService;

@WebServlet("/api/chat-ai")
public class GeminiServlet extends HttpServlet {
    
    // Vẫn gọi tên là GeminiService nhưng bên trong nó đã chạy Groq/OpenRouter
    private final GeminiService aiService = new GeminiService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String prompt = request.getParameter("message");
        
        if (prompt == null || prompt.trim().isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.setContentType("application/json");
            response.getWriter().print("{\"reply\": \"Vui lòng nhập câu hỏi.\"}");
            return;
        }

        // Database nội bộ truyền vào cho LLM
        String databaseInfo = 
            "- Đèn chùm pha lê Luxury Gold: Giá 8,900,000đ (Dưới 10 triệu), phong cách hiện đại.\n" +
            "- Đèn chùm hoàng gia Classic: Giá 15,000,000đ, phong cách cổ điển.\n" +
            "- Đèn thả trần Nordic Wood: Giá 1,200,000đ, phong cách tối giản.\n" +
            "- Đèn vách đồng Retro đúc: Giá 3,500,000đ, chất liệu đồng.\n" +
            "- Chính sách: Bảo hành 24 tháng, miễn phí giao hàng toàn quốc.";

        try {
            // Gọi AI xử lý
            String answer = aiService.consult(prompt, databaseInfo);
            
            // Trả JSON về frontend
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            JsonObject responseJson = new JsonObject();
            responseJson.addProperty("reply", answer);
            response.getWriter().print(responseJson.toString());
            
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.setContentType("application/json");
            response.getWriter().print("{\"reply\": \"Lỗi Servlet: " + e.getMessage() + "\"}");
        }
    }
}