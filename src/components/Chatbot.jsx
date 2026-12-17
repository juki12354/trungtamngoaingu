import { useCallback, useEffect, useRef, useState } from "react";
import { Link, useLocation } from "react-router-dom";
import { MessageCircle, RotateCcw, Send, Sparkles, X } from "lucide-react";
import { api } from "../lib";
import "./Chatbot.css";

const starters = [
  "Tôi mới bắt đầu học tiếng Nhật, nên chọn khóa nào?",
  "Có lớp ngoại ngữ vào buổi tối hoặc cuối tuần không?",
  "Làm sao để kiểm tra trình độ và đăng ký học?",
];

function ChatWidget() {
  const [open, setOpen] = useState(false);
  const [status, setStatus] = useState("idle");
  const [messages, setMessages] = useState([]);
  const [draft, setDraft] = useState("");
  const [pending, setPending] = useState("");
  const [error, setError] = useState("");
  const launcher = useRef(null);
  const input = useRef(null);
  const closeButton = useRef(null);
  const log = useRef(null);
  const request = useRef(null);
  const statusRequest = useRef(null);
  const close = useCallback(() => {
    setOpen(false);
    launcher.current?.focus();
  }, []);

  useEffect(
    () => () => {
      request.current?.abort();
      statusRequest.current?.abort();
      request.current = null;
      statusRequest.current = null;
    },
    [],
  );
  useEffect(() => {
    if (!open) return;
    if (status === "ready" && !pending) input.current?.focus();
    else closeButton.current?.focus();
  }, [open, status, pending]);
  useEffect(() => {
    if (log.current) log.current.scrollTop = log.current.scrollHeight;
  }, [messages, pending, error, open]);
  useEffect(() => {
    if (!open) return;
    const onEscape = (event) => {
      if (event.key === "Escape") close();
    };
    document.addEventListener("keydown", onEscape);
    return () => document.removeEventListener("keydown", onEscape);
  }, [open, close]);

  async function checkStatus() {
    const controller = new AbortController();
    statusRequest.current?.abort();
    statusRequest.current = controller;
    setStatus("loading");
    const timeout = setTimeout(() => controller.abort(), 15000);
    try {
      const result = await api("/chat/status", { signal: controller.signal });
      if (!controller.signal.aborted)
        setStatus(result.enabled ? "ready" : "unavailable");
    } catch {
      if (statusRequest.current === controller) setStatus("error");
    } finally {
      clearTimeout(timeout);
      if (statusRequest.current === controller) statusRequest.current = null;
    }
  }

  function reset() {
    request.current?.abort();
    request.current = null;
    setMessages([]);
    setDraft("");
    setPending("");
    setError("");
    input.current?.focus();
  }

  async function send(value = draft) {
    const text = value.trim();
    if (!text || text.length > 2000 || status !== "ready" || request.current)
      return;
    const controller = new AbortController();
    request.current = controller;
    setDraft(text);
    setPending(text);
    setError("");
    let timedOut = false;
    const timeout = setTimeout(() => {
      timedOut = true;
      controller.abort();
    }, 35000);
    try {
      const history = messages.slice(-12);
      let characters =
        text.length +
        history.reduce((total, message) => total + message.text.length, 0);
      while (characters > 24000 && history.length >= 2) {
        characters -= history[0].text.length + history[1].text.length;
        history.splice(0, 2);
      }
      const result = await api("/chat", {
        method: "POST",
        signal: controller.signal,
        body: { message: text, history },
      });
      if (request.current !== controller) return;
      if (typeof result.reply !== "string" || !result.reply.trim())
        throw new Error("Chưa nhận được câu trả lời. Bạn hãy thử gửi lại nhé.");
      setMessages((previous) => [
        ...previous.slice(-98),
        { role: "user", text },
        { role: "model", text: result.reply },
      ]);
      setDraft("");
    } catch (failure) {
      if (request.current === controller)
        setError(
          timedOut
            ? "Trợ lý phản hồi hơi lâu. Bạn hãy thử lại sau một lát nhé."
            : failure.message,
        );
    } finally {
      clearTimeout(timeout);
      if (request.current === controller) {
        request.current = null;
        setPending("");
      }
    }
  }

  return (
    <div className="chatbot">
      {open && (
        <section
          id="vinh-chat"
          className="chatbot-panel"
          role="dialog"
          aria-modal="false"
          aria-labelledby="chatbot-title"
        >
          <div className="chatbot-header">
            <span className="chatbot-avatar">
              <Sparkles size={21} aria-hidden="true" />
            </span>
            <div>
              <strong id="chatbot-title">Trợ lý Vinh</strong>
              <span>Tư vấn học ngoại ngữ cùng Gemini</span>
            </div>
            <button
              type="button"
              className="chatbot-icon"
              aria-label="Bắt đầu cuộc trò chuyện mới"
              onClick={reset}
            >
              <RotateCcw size={18} />
            </button>
            <button
              ref={closeButton}
              type="button"
              className="chatbot-icon"
              aria-label="Đóng trò chuyện"
              onClick={close}
            >
              <X size={20} />
            </button>
          </div>
          <div
            ref={log}
            className="chatbot-messages"
            role="log"
            tabIndex={0}
            aria-label="Nội dung trò chuyện"
            aria-live="polite"
            aria-relevant="additions text"
          >
            <div className="chatbot-intro">
              <span className="chatbot-eyebrow">
                BẮT ĐẦU TỪ MỤC TIÊU CỦA BẠN
              </span>
              <p>
                Chào bạn! Mình có thể giúp bạn tìm khóa học, xem lịch lớp và
                hướng dẫn đăng ký tại Vinh Languages.
              </p>
            </div>
            {status === "loading" && (
              <p className="chatbot-notice" role="status">
                Đang kết nối với trợ lý…
              </p>
            )}
            {status === "unavailable" && (
              <p className="chatbot-notice" role="status">
                Trợ lý hiện chưa sẵn sàng. Bạn có thể{" "}
                <Link to="/tu-van" onClick={close}>
                  đăng ký tư vấn
                </Link>{" "}
                để trung tâm hỗ trợ nhé.
              </p>
            )}
            {status === "error" && (
              <div className="chatbot-notice" role="alert">
                <p>Chưa kết nối được với trợ lý.</p>
                <button type="button" onClick={checkStatus}>
                  Thử kết nối lại
                </button>
              </div>
            )}
            {status === "ready" && messages.length === 0 && !pending && (
              <div className="chatbot-starters" aria-label="Câu hỏi gợi ý">
                {starters.map((question) => (
                  <button
                    type="button"
                    key={question}
                    onClick={() => send(question)}
                  >
                    {question}
                  </button>
                ))}
              </div>
            )}
            {messages.map((message, index) => (
              <div
                key={index}
                className={`chatbot-message chatbot-message-${message.role}`}
              >
                <span className="chatbot-speaker">
                  {message.role === "user" ? "Bạn" : "Trợ lý Vinh"}
                </span>
                <p>{message.text}</p>
              </div>
            ))}
            {pending && (
              <>
                <div className="chatbot-message chatbot-message-user">
                  <span className="chatbot-speaker">Bạn</span>
                  <p>{pending}</p>
                </div>
                <p className="chatbot-thinking" role="status">
                  Trợ lý đang soạn câu trả lời…
                </p>
              </>
            )}
            {error && (
              <p className="chatbot-error" role="alert">
                {error} Nội dung vẫn còn trong ô nhập; bạn có thể gửi lại.
              </p>
            )}
          </div>
          <div className="chatbot-shortcuts" aria-label="Trang hỗ trợ">
            <Link to="/khoa-hoc" onClick={close}>
              Khóa học
            </Link>
            <Link to="/lich-khai-giang" onClick={close}>
              Lịch khai giảng
            </Link>
            <Link to="/kiem-tra" onClick={close}>
              Kiểm tra trình độ
            </Link>
          </div>
          <form
            className="chatbot-form"
            onSubmit={(event) => {
              event.preventDefault();
              send();
            }}
          >
            <label className="chatbot-input-label" htmlFor="chatbot-question">
              Câu hỏi của bạn
            </label>
            <div className="chatbot-input-row">
              <textarea
                ref={input}
                id="chatbot-question"
                rows={2}
                maxLength={2000}
                value={draft}
                disabled={status !== "ready" || Boolean(pending)}
                placeholder="Bạn muốn học ngôn ngữ nào?"
                onChange={(event) => setDraft(event.target.value)}
                onKeyDown={(event) => {
                  if (
                    event.key === "Enter" &&
                    !event.shiftKey &&
                    !event.nativeEvent.isComposing
                  ) {
                    event.preventDefault();
                    send();
                  }
                }}
              />
              <button
                type="submit"
                aria-label={error ? "Gửi lại câu hỏi" : "Gửi câu hỏi"}
                disabled={
                  status !== "ready" || Boolean(pending) || !draft.trim()
                }
              >
                <Send size={20} />
              </button>
            </div>
            <span className="chatbot-footnote">
              Tin nhắn được gửi đến Gemini để trả lời. AI có thể nhầm; hãy xác
              nhận với trung tâm.
            </span>
          </form>
        </section>
      )}
      <button
        ref={launcher}
        type="button"
        className="chatbot-launcher"
        aria-label={open ? "Thu gọn trợ lý tư vấn" : "Mở trợ lý tư vấn"}
        aria-expanded={open}
        aria-controls="vinh-chat"
        onClick={() => {
          if (open) close();
          else {
            setOpen(true);
            if (status === "idle") checkStatus();
          }
        }}
      >
        <MessageCircle size={22} aria-hidden="true" />
        <span>Hỏi trợ lý Vinh</span>
      </button>
    </div>
  );
}

export default function Chatbot() {
  const { pathname, search } = useLocation();
  if (
    /^\/thu-thanh-toan\/?$/i.test(pathname) ||
    (/^\/hoc-vien\/?$/i.test(pathname) &&
      new URLSearchParams(search).get("tab") === "payments") ||
    ["/admin", "/kiem-tra", "/ung-tuyen"].some(
      (path) => pathname === path || pathname.startsWith(`${path}/`),
    )
  )
    return null;
  return <ChatWidget />;
}
