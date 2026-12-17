/* global jQuery */
(() => {
    const form = document.getElementById("course-form");
    const cover = document.getElementById("Image");
    const preview = document.getElementById("cover-preview");
    const gallery = document.getElementById("course-gallery");
    const upload = document.getElementById("course-upload");
    const result = document.getElementById("upload-message");
    const submit = form.querySelector("button[type=submit]");
    cover.addEventListener("change", () => { preview.src = cover.value; });

    upload.addEventListener("change", async () => {
        const file = upload.files[0];
        if (!file) return;
        if (file.size > 5 * 1024 * 1024) {
            result.textContent = "Vui lòng chọn tệp tối đa 5 MB.";
            upload.value = "";
            return;
        }
        const data = new FormData();
        data.append("file", file);
        const token = form.querySelector("[name=__RequestVerificationToken]");
        data.append(token.name, token.value);
        upload.disabled = submit.disabled = true;
        result.textContent = "Đang xử lý ảnh…";
        try {
            const response = await fetch(upload.dataset.url, {
                method: "POST", body: data, headers: { "Accept": "application/json" }
            });
            const payload = await response.json();
            if (!response.ok || !payload.url) {
                result.textContent = payload.message || "Tải ảnh thất bại.";
                return;
            }
            cover.prepend(new Option(file.name, payload.url));
            cover.value = preview.src = payload.url;
            const label = document.createElement("label");
            const check = document.createElement("input");
            check.type = "checkbox";
            check.name = "Gallery";
            check.value = payload.url;
            check.setAttribute("aria-label", file.name);
            const image = new Image();
            image.src = payload.url;
            image.alt = "";
            image.title = file.name;
            label.append(check, image);
            gallery.prepend(label);
            result.textContent = "Đã chọn ảnh bìa mới.";
        } catch {
            result.textContent = "Không tải được ảnh. Vui lòng kiểm tra phiên đăng nhập và thử lại.";
        } finally {
            upload.value = "";
            upload.disabled = submit.disabled = false;
        }
    });

    if (window.jQuery?.fn.summernote) {
        jQuery("#Details").summernote({
            lang: "vi-VN",
            height: 240,
            placeholder: "Nội dung các buổi học, mục tiêu và kết quả đầu ra…",
            disableDragAndDrop: true,
            styleTags: ["p", "blockquote", "h2", "h3", "h4"],
            toolbar: [
                ["style", ["style"]],
                ["font", ["bold", "italic", "underline", "clear"]],
                ["para", ["ul", "ol"]],
                ["history", ["undo", "redo"]],
                ["view", ["fullscreen"]]
            ],
            callbacks: {
                onPaste(event) {
                    const clipboard = event.originalEvent?.clipboardData;
                    if (!clipboard) return;
                    event.preventDefault();
                    jQuery("#Details").summernote("insertText", clipboard.getData("text/plain"));
                }
            }
        });
    }
})();
