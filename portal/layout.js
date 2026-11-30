(() => {
  'use strict';
  const root = document.documentElement;
  const read = (key, fallback) => { try { return localStorage.getItem(key) ?? fallback; } catch { return fallback; } };
  const write = (key, value) => { try { localStorage.setItem(key, value); } catch {} };
  const narrow = matchMedia('(max-width: 900px)');
  const state = { left: read('de-left', narrow.matches ? '0' : '1') === '1', right: read('de-right', narrow.matches ? '0' : '1') === '1', focus: read('de-focus','0') === '1', dark: read('de-theme','light') === 'dark' };
  const byId = id => document.getElementById(id);
  const left = byId('left-toggle'), right = byId('right-toggle'), focus = byId('focus-toggle'), theme = byId('theme');
  function render() {
    const l = state.left && !state.focus, r = state.right && !state.focus;
    root.dataset.theme = state.dark ? 'dark' : 'light';
    byId('sidebar').hidden = !l; byId('toc').hidden = !r;
    byId('layout').dataset.left = String(l); byId('layout').dataset.right = String(r);
    left.setAttribute('aria-expanded', String(l)); right.setAttribute('aria-expanded', String(r));
    focus.setAttribute('aria-pressed', String(state.focus)); theme.setAttribute('aria-pressed', String(state.dark));
    theme.textContent = state.dark ? 'Light mode' : 'Dark mode';
    theme.setAttribute('aria-label', state.dark ? 'Switch to light mode' : 'Switch to dark mode');
  }
  function save() { for (const key of ['left','right','focus']) write('de-'+key, state[key] ? '1' : '0'); write('de-theme', state.dark ? 'dark' : 'light'); render(); }
  left.addEventListener('click', () => { if (state.focus) { state.focus=false; state.left=true; } else state.left=!state.left; save(); });
  right.addEventListener('click', () => { if (state.focus) { state.focus=false; state.right=true; } else state.right=!state.right; save(); });
  focus.addEventListener('click', () => { state.focus=!state.focus; save(); });
  theme.addEventListener('click', () => { state.dark=!state.dark; save(); });
  render();
})();