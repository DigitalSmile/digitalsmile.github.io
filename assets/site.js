const hint = document.querySelector('.language-hint');
function rememberLanguage(lang) {
  try { localStorage.language = lang; } catch {}
  if (hint) hint.hidden = true;
}

for (const link of document.querySelectorAll('a[data-lang]')) {
  link.addEventListener('click', () => rememberLanguage(link.dataset.lang));
}

if (hint) {
  const languages = navigator.languages || [navigator.language];
  let preferred = languages.map(code => code.split('-')[0]).find(code => code === 'en' || code === 'ru');
  let shown = false;
  try {
    preferred = localStorage.language || preferred;
    shown = sessionStorage.languageHint === hint.lang;
  } catch {}
  if (!shown && preferred === hint.lang) {
    hint.hidden = false;
    try { sessionStorage.languageHint = hint.lang; } catch {}
    hint.querySelector('button').addEventListener('click', () => rememberLanguage(document.documentElement.lang));
  }
}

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
