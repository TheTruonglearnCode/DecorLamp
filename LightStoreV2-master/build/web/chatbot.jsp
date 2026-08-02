<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- ========== CHATBOT - PREMIUM ========== -->
<style>
    .chatbot-container {
        position: fixed;
        bottom: 30px;
        right: 30px;
        z-index: 10000;
    }
    
    .chatbot-button {
        width: 60px;
        height: 60px;
        background: var(--gradient-gold);
        display: flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
        box-shadow: var(--shadow-md);
        transition: var(--transition-normal);
        color: var(--secondary-brown);
        font-size: 24px;
        font-weight: bold;
    }
    
    .chatbot-button span {
        display: none;
        font-size: 13px;
        margin-left: 8px;
        font-weight: 600;
    }
    
    .chatbot-button:hover {
        transform: scale(1.05);
        width: auto;
        padding: 0 20px;
        box-shadow: var(--shadow-gold);
    }
    
    .chatbot-button:hover span {
        display: inline;
    }
    
    .chatbot-window {
        position: absolute;
        bottom: 75px;
        right: 0;
        width: 380px;
        height: 520px;
        background: var(--white);
        box-shadow: var(--shadow-lg);
        display: none;
        flex-direction: column;
        overflow: hidden;
        border: 1px solid var(--gray);
    }
    
    .chatbot-window.active {
        display: flex;
    }
    
    .chatbot-header {
        background: var(--secondary-brown);
        color: var(--primary-gold);
        padding: 14px 16px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        border-bottom: 2px solid var(--primary-gold);
    }
    
    .chatbot-header span {
        font-size: 16px;
        font-weight: 700;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    
    .chatbot-close {
        background: none;
        border: none;
        color: var(--primary-gold);
        font-size: 24px;
        cursor: pointer;
        transition: var(--transition-fast);
        width: 32px;
        height: 32px;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    
    .chatbot-close:hover {
        background: rgba(212, 175, 55, 0.2);
        transform: rotate(90deg);
    }
    
    .chatbot-messages {
        flex: 1;
        padding: 16px;
        overflow-y: auto;
        background: var(--off-white);
    }
    
    .chatbot-message {
        margin-bottom: 12px;
        display: flex;
        animation: fadeIn 0.2s ease;
    }
    
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(8px); }
        to { opacity: 1; transform: translateY(0); }
    }
    
    .chatbot-message.user {
        justify-content: flex-end;
    }
    
    .chatbot-message.bot {
        justify-content: flex-start;
    }
    
    .message-bubble {
        max-width: 85%;
        padding: 10px 14px;
        font-size: 13px;
        line-height: 1.5;
        box-shadow: var(--shadow-sm);
    }
    
    .chatbot-message.user .message-bubble {
        background: var(--gradient-gold);
        color: var(--secondary-brown);
        font-weight: 500;
    }
    
    .chatbot-message.bot .message-bubble {
        background: var(--white);
        color: var(--text-dark);
        border: 1px solid var(--gray);
    }
    
    .chatbot-suggestions {
        padding: 10px;
        background: var(--off-white);
        border-top: 1px solid var(--gray);
        display: flex;
        flex-wrap: wrap;
        gap: 6px;
        max-height: 100px;
        overflow-y: auto;
    }
    
    .suggestion-btn {
        background: var(--white);
        border: 1px solid var(--gray);
        color: var(--primary-gold-dark);
        padding: 6px 12px;
        font-size: 11px;
        cursor: pointer;
        transition: var(--transition-fast);
        font-weight: 500;
    }
    
    .suggestion-btn:hover {
        background: var(--gradient-gold);
        color: var(--secondary-brown);
        border-color: var(--primary-gold);
        transform: translateY(-1px);
    }
    
    .chatbot-input {
        display: flex;
        padding: 12px;
        border-top: 1px solid var(--gray);
        background: var(--white);
        gap: 8px;
    }
    
    .chatbot-input input {
        flex: 1;
        padding: 10px 14px;
        border: 1px solid var(--gray);
        outline: none;
        font-size: 13px;
        font-family: inherit;
        background: var(--white);
    }
    
    .chatbot-input input:focus {
        border-color: var(--primary-gold);
    }
    
    .chatbot-input button {
        padding: 10px 18px;
        background: var(--gradient-gold);
        color: var(--secondary-brown);
        border: none;
        cursor: pointer;
        font-weight: 600;
        font-size: 13px;
        transition: var(--transition-fast);
    }
    
    .chatbot-input button:hover {
        background: var(--primary-gold-dark);
    }
    
    .typing-indicator {
        display: flex;
        align-items: center;
        gap: 4px;
        padding: 10px 14px;
        background: var(--white);
        border: 1px solid var(--gray);
        width: fit-content;
    }
    
    .typing-indicator span {
        width: 7px;
        height: 7px;
        background: var(--primary-gold);
        animation: typingAnim 1.4s infinite ease-in-out;
    }
    
    .typing-indicator span:nth-child(2) { animation-delay: 0.2s; }
    .typing-indicator span:nth-child(3) { animation-delay: 0.4s; }
    
    @keyframes typingAnim {
        0%, 60%, 100% { transform: translateY(0); opacity: 0.4; }
        30% { transform: translateY(-8px); opacity: 1; }
    }
    
    @media (max-width: 480px) {
        .chatbot-window {
            width: 330px;
            height: 480px;
            right: -10px;
        }
        .suggestion-btn { font-size: 10px; padding: 4px 10px; }
    }
</style>

<div class="chatbot-container">
    <div class="chatbot-button" id="chatbotToggle">
        💬 <span>Chat với chúng tôi</span>
    </div>
    <div class="chatbot-window" id="chatbotWindow">
        <div class="chatbot-header">
            <span>DecorLamp Support</span>
            <button class="chatbot-close" id="chatbotClose">×</button>
        </div>
        <div class="chatbot-messages" id="chatbotMessages">
            <div class="chatbot-message bot">
                <div class="message-bubble">
                    👋 Xin chào! Tôi là trợ lý ảo của DecorLamp.<br>
                    Bạn có thể chọn câu hỏi bên dưới hoặc nhập câu hỏi của riêng bạn nhé!
                </div>
            </div>
        </div>
        
        <div class="chatbot-suggestions" id="chatbotSuggestions">
            <button class="suggestion-btn" data-question="🔍 Đèn pha lê dưới 10 triệu">Đèn pha lê dưới 10tr</button>
            <button class="suggestion-btn" data-question="🔍 Đèn cổ điển">Đèn cổ điển</button>
            <button class="suggestion-btn" data-question="🔍 Đèn đồng">Đèn đồng</button>
            <button class="suggestion-btn" data-question="🔍 Đèn thả trần">Đèn thả trần</button>
            <button class="suggestion-btn" data-question="🔍 Hàng mới về">Hàng mới về</button>
            <button class="suggestion-btn" data-question="🔍 Sản phẩm bán chạy">Sản phẩm bán chạy</button>
            <button class="suggestion-btn" data-question="🔍 Đèn đang giảm giá">Đèn đang giảm giá</button>
            <button class="suggestion-btn" data-question="🔍 Chính sách bảo hành">Chính sách bảo hành</button>
            <button class="suggestion-btn" data-question="🔍 Giao hàng - Thanh toán">Giao hàng - Thanh toán</button>
        </div>
        
        <div class="chatbot-input">
            <input type="text" id="chatbotInput" placeholder="Hoặc nhập câu hỏi của bạn...">
            <button id="chatbotSend">Gửi</button>
        </div>
    </div>
</div>

<script>
    var contextPath = window.location.pathname.substring(0, window.location.pathname.indexOf('/', 1));
    if (contextPath === '') contextPath = '';

    document.addEventListener('DOMContentLoaded', function () {
        var toggle = document.getElementById('chatbotToggle');
        var windowDiv = document.getElementById('chatbotWindow');
        var close = document.getElementById('chatbotClose');
        var sendBtn = document.getElementById('chatbotSend');
        var input = document.getElementById('chatbotInput');

        if (toggle) {
            toggle.addEventListener('click', function () {
                windowDiv.classList.toggle('active');
                if (windowDiv.classList.contains('active')) {
                    setTimeout(function () { input.focus(); }, 200);
                }
            });
        }

        if (close) {
            close.addEventListener('click', function () {
                windowDiv.classList.remove('active');
            });
        }

        if (sendBtn) sendBtn.addEventListener('click', sendMessage);
        if (input) {
            input.addEventListener('keypress', function (e) {
                if (e.key === 'Enter') sendMessage();
            });
        }

        document.querySelectorAll('.suggestion-btn').forEach(function (btn) {
            btn.addEventListener('click', function () {
                input.value = this.getAttribute('data-question');
                sendMessage();
            });
        });
    });

    async function sendMessage() {
        var input = document.getElementById('chatbotInput');
        var sendBtn = document.getElementById('chatbotSend');
        var message = input.value.trim();
        if (message === '') return;

        addMessage(message, 'user');
        input.value = '';
        input.disabled = true;
        sendBtn.disabled = true;
        showTyping();

        try {
            const controller = new AbortController();
            const timeout = setTimeout(function () { controller.abort(); }, 30000);
            const response = await fetch(contextPath + '/api/chat-ai', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'message=' + encodeURIComponent(message),
                signal: controller.signal
            });
            clearTimeout(timeout);
            removeTyping();

            if (!response.ok) {
                addMessage('❌ Máy chủ đang bận. Mã lỗi: ' + response.status, 'bot');
                return;
            }
            const data = await response.json();
            if (!data || !data.reply) {
                addMessage('❌ AI không trả dữ liệu.', 'bot');
                return;
            }
            addMessage(data.reply, 'bot');
        } catch (error) {
            removeTyping();
            if (error.name === 'AbortError') {
                addMessage('⏰ AI phản hồi quá lâu. Vui lòng thử lại!', 'bot');
            } else {
                addMessage('❌ Không thể kết nối AI!', 'bot');
            }
        } finally {
            input.disabled = false;
            sendBtn.disabled = false;
            input.focus();
        }
    }

    function addMessage(text, sender) {
        var messagesDiv = document.getElementById('chatbotMessages');
        var messageDiv = document.createElement('div');
        messageDiv.className = 'chatbot-message ' + sender;
        var bubble = document.createElement('div');
        bubble.className = 'message-bubble';
        if (sender === 'bot') {
            bubble.innerHTML = escapeHtml(text).replace(/\n/g, '<br>').replace(/(https?:\/\/[^\s]+)/g, '<a href="$1" target="_blank" style="color:#b8960c;">$1</a>');
        } else {
            bubble.textContent = text;
        }
        messageDiv.appendChild(bubble);
        messagesDiv.appendChild(messageDiv);
        scrollToBottom();
    }

    function escapeHtml(text) {
        var div = document.createElement('div');
        div.textContent = text;
        return div.innerHTML;
    }

    function showTyping() {
        removeTyping();
        var messagesDiv = document.getElementById('chatbotMessages');
        var typingDiv = document.createElement('div');
        typingDiv.className = 'chatbot-message bot';
        typingDiv.id = 'typingIndicator';
        typingDiv.innerHTML = '<div class="typing-indicator"><span></span><span></span><span></span></div>';
        messagesDiv.appendChild(typingDiv);
        scrollToBottom();
    }

    function removeTyping() {
        var typing = document.getElementById('typingIndicator');
        if (typing) typing.remove();
    }

    function scrollToBottom() {
        var messagesDiv = document.getElementById('chatbotMessages');
        setTimeout(function () { messagesDiv.scrollTop = messagesDiv.scrollHeight; }, 50);
    }
</script>