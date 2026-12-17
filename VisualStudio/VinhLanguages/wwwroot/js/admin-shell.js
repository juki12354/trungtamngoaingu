(() => {
  const toggle = document.getElementById('admin-toggle');
  const menu = document.getElementById('admin-nav');
  const shade = document.querySelector('.a-overlay');
  const search = document.getElementById('admin-search');
  const results = document.getElementById('admin-results');
  const narrow = matchMedia('(max-width: 991px)');
  const main = document.querySelector('.admin-work');
  const tools = document.querySelector('.a-tools');
  let condensed = false;
  try { condensed = localStorage.getItem('vinh.compactNav') === '1'; } catch { /* optional preference */ }

  function update(open) {
    const mobile = narrow.matches;
    document.body.classList.toggle('a-drawer', mobile && open);
    document.body.classList.toggle('a-compact', !mobile && !open);
    toggle.setAttribute('aria-expanded', String(open));
    toggle.setAttribute('aria-label', open ? 'Thu gọn menu quản trị' : 'Mở menu quản trị');
    menu.inert = mobile && !open;
    main.inert = tools.inert = mobile && open;
    if (mobile && open) menu.querySelector('[aria-current=page], a')?.focus();
  }
  function closeDrawer() {
    if (!document.body.classList.contains('a-drawer')) return;
    update(false);
    toggle.focus();
  }
  toggle.addEventListener('click', () => {
    const expand = toggle.getAttribute('aria-expanded') === 'false';
    if (!narrow.matches) {
      condensed = !expand;
      try { localStorage.setItem('vinh.compactNav', condensed ? '1' : '0'); } catch { /* optional */ }
    }
    update(expand);
  });
  shade.addEventListener('click', closeDrawer);
  const reset = () => update(!narrow.matches && !condensed);
  narrow.addEventListener('change', reset);
  window.addEventListener('pageshow', reset);
  reset();

  const entries = [...menu.querySelectorAll('nav a')];
  const fold = value => value.trim().toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '').replaceAll('đ','d');
  function suggest() {
    const term = fold(search.value);
    results.replaceChildren();
    results.hidden = !term;
    if (!term) return;
    for (const entry of entries.filter(a => fold(a.textContent).includes(term))) {
      const item = entry.cloneNode(true);
      item.removeAttribute('aria-current');
      results.append(item);
    }
    if (!results.children.length) {
      const hint = document.createElement('p');
      hint.textContent = 'Không tìm thấy chức năng phù hợp.';
      results.append(hint);
    }
  }
  search.addEventListener('input', suggest);
  search.addEventListener('focus', suggest);
  search.addEventListener('keydown', e => {
    if (results.hidden) return;
    if (e.key === 'ArrowDown') { e.preventDefault(); results.querySelector('a')?.focus(); }
    if (e.key === 'Enter') { e.preventDefault(); results.querySelector('a')?.click(); }
  });
  results.addEventListener('keydown', e => {
    if (e.key === 'ArrowUp' || e.key === 'ArrowDown') {
      e.preventDefault();
      const sibling = e.key === 'ArrowUp' ? e.target.previousElementSibling : e.target.nextElementSibling;
      (sibling || search).focus();
    }
  });
  document.addEventListener('keydown', e => {
    if (e.key === 'Escape') {
      if (!results.hidden) { search.focus(); results.hidden = true; }
      closeDrawer();
    }
  });
  document.addEventListener('focusin', e => {
    if (!e.target.closest('.a-search')) results.hidden = true;
  });
  document.addEventListener('click', e => {
    if (!e.target.closest('.a-search')) results.hidden = true;
  });
})();