const language = document.querySelector('a[data-lang]');
language.addEventListener('click', () => {
  try { localStorage.language = language.dataset.lang; } catch {}
});

const theme = document.querySelector('.theme');
theme.hidden = false;
theme.addEventListener('click', () => {
  const root = document.documentElement;
  const dark = getComputedStyle(root).colorScheme === 'dark';
  root.dataset.theme = dark ? 'light' : 'dark';
  try { localStorage.theme = root.dataset.theme; } catch {}
});

const search = document.querySelector('#search');
if (search) {
  search.hidden = false;
  const entries = document.querySelectorAll('.post-entry');
  search.addEventListener('input', () => {
    const term = search.value.trim().toLowerCase();
    let count = 0;
    for (const entry of entries) {
      entry.hidden = !entry.textContent.toLowerCase().includes(term);
      if (!entry.hidden) count++;
    }
    document.querySelector('#empty').hidden = count !== 0;
  });
}
