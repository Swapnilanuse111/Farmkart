<!-- Bootstrap JS dependencies (already present) -->
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js"></script>

<!-- ================== PROFESSIONAL CHATBOT WIDGET ================== -->
<!-- Chat Button -->
<div id="chat-button" style="position: fixed; bottom: 25px; right: 25px; z-index: 1000;">
    <button class="btn btn-primary rounded-circle p-0" style="width: 60px; height: 60px; background: linear-gradient(135deg, #007bff, #0056b3); border: none; box-shadow: 0 6px 12px rgba(0,123,255,0.3); transition: all 0.3s ease; display: flex; align-items: center; justify-content: center;">
        <i class="fas fa-comments" style="font-size: 28px; color: white;"></i>
    </button>
</div>

<!-- Chat Popup Window -->
<div id="chat-popup" style="display: none; position: fixed; bottom: 90px; right: 20px; width: 320px; background: white; border: 1px solid #ddd; border-radius: 12px; box-shadow: 0 10px 25px rgba(0,0,0,0.15); z-index: 1000; overflow: hidden;">
    <!-- Header -->
    <div style="background: linear-gradient(135deg, #007bff, #0056b3); color: white; padding: 12px 15px; display: flex; justify-content: space-between; align-items: center;">
        <span style="font-weight: 600; font-size: 16px;">
            <i class="fas fa-robot mr-2"></i>Farmkart Assistant
        </span>
       <button id="close-chat" style="background: none; border: none; color: white; font-size: 18px; cursor: pointer;">
    <i class="fas fa-times"></i>
</button>
    </div>
    <!-- Messages Area -->
    <div id="chat-messages" style="height: 300px; overflow-y: auto; padding: 15px; background: #f9f9f9;"></div>
    <!-- Input Area -->
    <div style="padding: 12px; border-top: 1px solid #eee; display: flex;">
        <input type="text" id="chat-input" class="form-control" placeholder="Ask me..." style="flex: 1; margin-right: 8px; border-radius: 20px; border: 1px solid #ccc; padding: 8px 12px;">
        <button id="chat-send" class="btn btn-primary" style="border-radius: 20px; padding: 8px 16px;">Send</button>
    </div>
</div>

<!-- Hover effect for chat button -->
<style>
    #chat-button button:hover {
        transform: scale(1.1);
        box-shadow: 0 10px 20px rgba(0,123,255,0.5);
        background: linear-gradient(135deg, #0056b3, #003d80);
    }
</style>

<!-- JavaScript -->
<script>
$(document).ready(function() {
    // Toggle chat popup
    $('#chat-button').click(function() {
        $('#chat-popup').toggle();
    });

    // Close chat popup
    $('#close-chat').click(function() {
        $('#chat-popup').hide();
    });

    // Send message on button click or Enter key
    $('#chat-send').click(sendMessage);
    $('#chat-input').keypress(function(e) {
        if (e.which == 13) sendMessage();
    });

    function sendMessage() {
        var msg = $('#chat-input').val().trim();
        if (msg === '') return;

        // Display user message
        appendMessage('user', msg);
        $('#chat-input').val('');

        // Send to servlet
        $.ajax({
            url: 'chatbot',  // Servlet mapping
            type: 'POST',
            data: { question: msg },
            dataType: 'json',
            success: function(data) {
                appendMessage('bot', data.reply);
            },
            error: function(xhr, status, error) {
                console.error('AJAX error:', status, error);
                appendMessage('bot', 'Sorry, something went wrong. Please try again.');
            }
        });
    }

    function appendMessage(sender, text) {
        var senderClass = (sender === 'user') ? 'text-right' : 'text-left';
        var bgColor = (sender === 'user') ? 'bg-primary text-white' : 'bg-light';
        var alignment = (sender === 'user') ? 'margin-left: auto;' : 'margin-right: auto;';
        var html = '<div class="' + senderClass + ' mb-2">' +
                   '<div class="d-inline-block p-2 rounded ' + bgColor + '" style="max-width: 80%; white-space: pre-line; ' + alignment + '">' +
                   text.replace(/\n/g, '<br>') +
                   '</div></div>';
        $('#chat-messages').append(html);
        $('#chat-messages').scrollTop($('#chat-messages')[0].scrollHeight);
    }
});
</script>
<!-- ================== END CHATBOT WIDGET ================== -->