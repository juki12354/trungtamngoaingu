(() => {
    const root = document.getElementById("vinh-chat");
    if (!root) return;
    const get = id => root.querySelector("#chat-" + id);
    const panel = get("panel"), launch = get("launch"), log = get("log");
    const form = get("form"), question = get("question"), send = form.querySelector("button");
    const messages = get("history"), prompts = get("prompts"), error = get("error");
    const history = [];
    let active = null;

    function toggle(open) {
        panel.hidden = !open;
        launch.setAttribute("aria-expanded", String(open));
        launch.setAttribute("aria-label", open ? "Thu gọn trợ lý tư vấn" : "Mở trợ lý tư vấn");
        if (open) {
            (active ? get("close") : question).focus();
            log.scrollTop = log.scrollHeight;
        } else {
            launch.focus();
        }
    }

    function refresh() {
        send.disabled = !!active || !question.value.trim();
        question.disabled = !!active;
        prompts.hidden = !!active || history.length > 0;
        get("thinking").hidden = !active;
        log.scrollTop = log.scrollHeight;
    }

    function bubble(who, text, links = []) {
        const card = document.createElement("div");
        card.className = who === "Bạn" ? "vc-user" : "vc-bot";
        const label = document.createElement("small"), body = document.createElement("p");
        label.textContent = who;
        body.textContent = text;
        card.append(label, body);
        // Use only first-party links supplied separately by MVC. Never parse model output as HTML.
        for (const link of links) {
            if (!/^\/[a-z0-9/-]+$/.test(link.url) || link.url.startsWith("//")) continue;
            const a = document.createElement("a");
            a.href = link.url;
            a.textContent = link.label;
            card.append(a);
        }
        messages.append(card);
        return card;
    }

    launch.addEventListener("click", () => toggle(panel.hidden));
    get("close").addEventListener("click", () => toggle(false));
    root.addEventListener("keydown", event => {
        if (event.key === "Escape" && !panel.hidden) toggle(false);
    });
    get("reset").addEventListener("click", () => {
        active?.abort();
        active = null;
        history.length = 0;
        messages.replaceChildren();
        question.value = "";
        error.hidden = true;
        get("provider").textContent = "Tư vấn học ngoại ngữ";
        refresh();
        question.focus();
    });
    prompts.addEventListener("click", event => {
        if (!event.target.matches("button")) return;
        question.value = event.target.textContent;
        form.requestSubmit();
    });
    question.addEventListener("input", () => send.disabled = !question.value.trim());
    question.addEventListener("keydown", event => {
        if (event.key !== "Enter" || event.shiftKey || event.isComposing) return;
        event.preventDefault();
        form.requestSubmit();
    });
    form.addEventListener("submit", async event => {
        event.preventDefault();
        const message = question.value.trim();
        if (active || !message) return;
        const request = new AbortController();
        active = request;
        error.textContent = "";
        error.hidden = true;
        const pending = bubble("Bạn", message);
        question.value = "";
        refresh();
        const timeout = setTimeout(() => request.abort(), 35000);
        try {
            const response = await fetch(form.action, {
                method: "POST",
                headers: {
                    "Content-Type": "application/json",
                    RequestVerificationToken: form.elements.__RequestVerificationToken.value
                },
                body: JSON.stringify({ message, history }),
                signal: request.signal
            });
            const data = await response.json().catch(() => null);
            if (active !== request) return;
            if (!response.ok || !data?.reply) {
                error.textContent = data?.error || "Không gửi được câu hỏi. Hãy tải lại trang rồi thử lại.";
                throw new Error();
            }
            const source = data.source === "gemini" ? "Gemini" : "Danh mục trung tâm";
            get("provider").textContent = source;
            bubble("Trợ lý Vinh · " + source, data.reply, data.links);
            history.push({ role: "user", text: message }, { role: "model", text: data.reply });
            while (history.length > 12 || history.reduce((sum, t) => sum + t.text.length, 0) > 24000)
                history.splice(0, 2);
        } catch {
            if (active !== request) return;
            pending.remove();
            question.value = message;
            if (!error.textContent) error.textContent = "Chưa kết nối được với trợ lý. Bạn có thể gửi lại.";
            error.hidden = false;
        } finally {
            clearTimeout(timeout);
            if (active === request) {
                active = null;
                refresh();
                if (!panel.hidden) question.focus();
            }
        }
    });
})();
