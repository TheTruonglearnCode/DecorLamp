package utils;

import okhttp3.*;
import com.google.gson.*;
import java.io.IOException;
import java.util.concurrent.TimeUnit;
import javax.net.ssl.*;
import java.security.cert.CertificateException;
import java.security.SecureRandom;

public class GeminiService {

    // 1. ĐIỀN API KEY CỦA BẠN VÀO ĐÂY
    private static final String GROQ_API_KEY = "";
    private static final String OPENROUTER_API_KEY = "";

    // Khởi tạo OkHttpClient bỏ qua lỗi SSL
    private final OkHttpClient client = createUnsafeOkHttpClient();

    private OkHttpClient createUnsafeOkHttpClient() {
        try {
            final TrustManager[] trustAllCerts = new TrustManager[] {
                new X509TrustManager() {
                    @Override
                    public void checkClientTrusted(java.security.cert.X509Certificate[] chain, String authType) throws CertificateException {}
                    @Override
                    public void checkServerTrusted(java.security.cert.X509Certificate[] chain, String authType) throws CertificateException {}
                    @Override
                    public java.security.cert.X509Certificate[] getAcceptedIssuers() { return new java.security.cert.X509Certificate[0]; }
                }
            };
            final SSLContext sslContext = SSLContext.getInstance("SSL");
            sslContext.init(null, trustAllCerts, new SecureRandom());
            return new OkHttpClient.Builder()
                    .sslSocketFactory(sslContext.getSocketFactory(), (X509TrustManager) trustAllCerts[0])
                    .hostnameVerifier((hostname, session) -> true)
                    .connectTimeout(30, TimeUnit.SECONDS)
                    .readTimeout(30, TimeUnit.SECONDS)
                    .writeTimeout(30, TimeUnit.SECONDS)
                    .build();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    // Hàm chính gọi AI có cơ chế Fallback (Dự phòng)
    public String consult(String userMessage, String databaseInfo) {
        // Ưu tiên 1: Gọi GROQ (Model Llama 3 70B - Tốc độ siêu nhanh, thông minh)
        try {
            String groqUrl = "https://api.groq.com/openai/v1/chat/completions";
            String groqModel = "llama-3.3-70b-versatile"; // SỬA TẠI ĐÂY
            return callOpenAIFormat(groqUrl, GROQ_API_KEY, groqModel, userMessage, databaseInfo);
        } catch (Exception e) {
            System.out.println("--- GROQ LỖI: " + e.getMessage() + " -> ĐANG CHUYỂN SANG OPENROUTER ---");
            
  
            // Ưu tiên 2: Rớt Groq thì gọi OPENROUTER
            try {
                String orUrl = "https://openrouter.ai/api/v1/chat/completions";
                String orModel = "google/gemma-2-9b-it:free"; // SỬA TẠI ĐÂY
                return callOpenAIFormat(orUrl, OPENROUTER_API_KEY, orModel, userMessage, databaseInfo); 
            } catch (Exception ex) {
                ex.printStackTrace();
                return "Hệ thống đang quá tải. Lỗi chi tiết: " + ex.getMessage();
            }
        }
    }

    // Hàm dùng chung để build gói tin gửi đi theo chuẩn OpenAI (Groq và OpenRouter đều xài chuẩn này)
    private String callOpenAIFormat(String url, String apiKey, String model, String userMessage, String databaseInfo) throws Exception {
        
        // 1. Tạo System Message (Cài đặt vai trò cho AI)
        JsonObject systemMsg = new JsonObject();
        systemMsg.addProperty("role", "system");
        systemMsg.addProperty("content", 
                "Bạn là chuyên gia tư vấn đèn trang trí của cửa hàng DecorLamp.\n"
                + "Danh sách sản phẩm:\n" + databaseInfo 
                + "\nHãy trả lời bằng tiếng Việt, tư vấn ngắn gọn, thân thiện và lịch sự.");

        // 2. Tạo User Message (Câu hỏi của khách)
        JsonObject userMsg = new JsonObject();
        userMsg.addProperty("role", "user");
        userMsg.addProperty("content", userMessage);

        // 3. Gộp vào mảng messages
        JsonArray messages = new JsonArray();
        messages.add(systemMsg);
        messages.add(userMsg);

        // 4. Tạo Body JSON
        JsonObject rootJson = new JsonObject();
        rootJson.addProperty("model", model);
        rootJson.add("messages", messages);
        rootJson.addProperty("temperature", 0.6); // Độ sáng tạo vừa phải cho tư vấn bán hàng

        MediaType mediaType = MediaType.parse("application/json; charset=utf-8");
        RequestBody body = RequestBody.create(mediaType, rootJson.toString());

        Request request = new Request.Builder()
                .url(url)
                .addHeader("Authorization", "Bearer " + apiKey) // Truyền API Key qua Header
                .post(body)
                .build();

        try (Response response = client.newCall(request).execute()) {
            String responseBody = (response.body() != null) ? response.body().string() : "";

            if (!response.isSuccessful()) {
                throw new RuntimeException("Mã lỗi " + response.code() + ": " + responseBody);
            }

            // 5. Bóc tách JSON trả về theo chuẩn OpenAI
            JsonObject obj = JsonParser.parseString(responseBody).getAsJsonObject();
            return obj.getAsJsonArray("choices")
                    .get(0).getAsJsonObject()
                    .getAsJsonObject("message")
                    .get("content").getAsString();
        }
    }
}