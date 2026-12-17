(() => {
    const levels = document.querySelector("[data-recruitment-levels]");
    if (levels) {
        const language = levels.querySelector('[name="CategoryId"]');
        const level = levels.querySelector('[name="Level"]');
        const groups = Array.from(level.querySelectorAll("optgroup"));
        const refresh = () => {
            const group = groups.find(g => g.dataset.language === language.value);
            const selected = group?.querySelector("[selected]")?.value;
            level.replaceChildren(...(group ? [group] : []));
            if (selected) level.value = selected;
            else level.selectedIndex = 0;
        };
        language.addEventListener("change", refresh);
        refresh();
    }

    const cv = document.getElementById("cv-file");
    cv?.addEventListener("change", () => {
        cv.setCustomValidity(cv.files[0]?.size > 5 * 1024 * 1024 ? "CV tối đa 5 MB." : "");
        cv.reportValidity();
    });

    const rubric = document.querySelector("[data-automatic]");
    if (rubric) {
        const displayScore = () => {
            const inputs = Array.from(rubric.querySelectorAll("input"));
            const total = inputs.reduce((sum, field) => sum + field.valueAsNumber, Number(rubric.dataset.automatic));
            rubric.querySelector("output").textContent = inputs.every(field => field.validity.valid)
                ? "Tổng điểm " + total + "/100" : "Nhập đủ ba điểm để xem tổng.";
        };
        rubric.addEventListener("input", displayScore);
        displayScore();
    }

    const exam = document.querySelector("form[data-draft]");
    if (!exam) return;
    const clock = exam.querySelector('[role="timer"]');
    const status = exam.querySelector('[role="status"]');
    const deadline = Date.now() + Number(exam.dataset.seconds) * 1000;
    let pending, saving = null, dirty = false, submitting = false;
    function tick() {
        const seconds = Math.max(0, Math.ceil((deadline - Date.now()) / 1000));
        clock.textContent = "Còn " + Math.floor(seconds / 60) + ":" + String(seconds % 60).padStart(2, "0");
        if (seconds === 0) {
            clearInterval(timer);
            clearTimeout(pending);
            exam.querySelector("[data-exam]").disabled = true;
            status.textContent = "Đã hết giờ. Liên hệ trung tâm để được giao lại đề.";
        }
    }
    const timer = setInterval(tick, 1000);
    tick();

    // Mỗi lần chỉ gửi một bản nháp để phản hồi chậm không ghi đè câu trả lời mới.
    async function saveDraft() {
        if (!dirty || saving || submitting || Date.now() >= deadline) return;
        dirty = false;
        status.textContent = "Đang lưu nháp…";
        saving = fetch(exam.dataset.draft, {
            method: "POST", body: new FormData(exam),
            headers: { "X-Requested-With": "XMLHttpRequest" },
            signal: AbortSignal.timeout(8000)
        }).then(async response => {
            const result = await response.json();
            if (Date.now() < deadline) status.textContent = result.saved ? "Đã lưu nháp" : result.error;
        }).catch(() => {
            if (Date.now() < deadline) status.textContent = "Chưa lưu được. Kiểm tra kết nối và phiên đăng nhập.";
        });
        await saving;
        saving = null;
        if (dirty) saveDraft();
    }
    exam.addEventListener("input", () => {
        dirty = true;
        clearTimeout(pending);
        pending = setTimeout(saveDraft, 700);
    });
    exam.addEventListener("submit", async event => {
        event.preventDefault();
        if (submitting) return;
        submitting = true;
        clearTimeout(pending);
        exam.querySelector('button[type="submit"]').disabled = true;
        if (saving && deadline - Date.now() > 9000) await saving;
        exam.submit();
    });
})();
