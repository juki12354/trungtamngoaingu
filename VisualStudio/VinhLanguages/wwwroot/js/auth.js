(() => {
  const form = document.querySelector('[data-access-form]');
  if (!form) return;
  const submit = form.querySelector('[type=submit]');
  const label = submit.querySelector('span');
  const initial = label.textContent;
  const toggles = form.querySelectorAll('.access-reveal');

  function setVisibility(button, visible) {
    const input = document.getElementById(button.getAttribute('aria-controls'));
    input.type = visible ? 'text' : 'password';
    button.setAttribute('aria-pressed', String(visible));
    button.setAttribute('aria-label', visible ? 'Ẩn mật khẩu' : 'Hiện mật khẩu');
  }
  for (const button of toggles) {
    button.hidden = false;
    button.addEventListener('click', () => setVisibility(button, button.getAttribute('aria-pressed') !== 'true'));
  }

  const remember = form.querySelector('[data-remember]');
  // Only remember a login address after an explicit opt-in on this device.
  if (remember) {
    const key = 'vinh.email.' + remember.dataset.remember;
    const email = form.elements.Email;
    try {
      const saved = localStorage.getItem(key);
      if (saved && !email.value) email.value = saved;
      remember.checked = Boolean(saved && saved === email.value);
      remember.closest('label').hidden = false;
      remember.addEventListener('change', () => {
        if (!remember.checked) localStorage.removeItem(key);
      });
      document.addEventListener('submit', event => {
        if (event.target === form && !event.defaultPrevented && remember.checked && email.validity.valid) {
          try { localStorage.setItem(key, email.value.trim()); } catch { /* storage disabled */ }
        }
      });
    } catch { remember.closest('label').hidden = true; }
  }

  if (form.querySelector('.validation-summary-errors')) form.querySelector('.validation-summary-errors').focus();
  // Wait until the form's validation handlers have had a chance to reject the submission.
  document.addEventListener('submit', event => {
    if (event.target !== form || event.defaultPrevented) return;
    if (submit.disabled) { event.preventDefault(); return; }
    toggles.forEach(button => setVisibility(button, false));
    submit.disabled = true;
    label.textContent = 'Đang xử lý…';
  });
  window.addEventListener('pageshow', () => {
    submit.disabled = false;
    label.textContent = initial;
    toggles.forEach(button => setVisibility(button, false));
  });
})();
