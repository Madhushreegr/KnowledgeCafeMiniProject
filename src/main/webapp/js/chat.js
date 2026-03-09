function startPolling() {
    setInterval(fetchMessages, 2000);
}

function fetchMessages() {
    const receiverId = document.getElementById("receiverId").value;

    const xhr = new XMLHttpRequest();
    xhr.open("GET", "pollMessages?receiverId=" + receiverId, true);
    xhr.onreadystatechange = function () {
        if (xhr.readyState === 4 && xhr.status === 200) {
            document.getElementById("chat-box").innerHTML = xhr.responseText;
            const chatBox = document.getElementById("chat-box");
            chatBox.scrollTop = chatBox.scrollHeight;
        }
    };
    xhr.send();
}

document.addEventListener("DOMContentLoaded", function () {
    const form = document.getElementById("chat-form");
    form.addEventListener("submit", function (e) {
        e.preventDefault();
        const message = document.getElementById("message").value;
        const receiverId = document.getElementById("receiverId").value;

        const xhr = new XMLHttpRequest();
        xhr.open("POST", "sendMessage", true);
        xhr.setRequestHeader("Content-type", "application/x-www-form-urlencoded");
        xhr.send("receiverId=" + receiverId + "&content=" + encodeURIComponent(message));

        document.getElementById("message").value = "";
    });
});
