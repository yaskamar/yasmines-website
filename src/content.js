import { supabase } from './supabase.js';

// Page text lives in Supabase (tables site_*). index.html still carries the same text as a
// fallback, so the page is complete before this runs and stays complete if a request fails.

const LIST_TABLES = {
  beliefs: 'site_beliefs',
  built: 'site_built',
  recognition: 'site_recognition',
  now: 'site_now',
  boards: 'site_boards',
  values: 'site_values',
};

const SVG = 'http://www.w3.org/2000/svg';
const SAFE_LINK = /^(https:\/\/|mailto:)/;

// Build elements with textContent only, never innerHTML, so database text can't inject markup.
function el(tag, className, ...children) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  node.append(...children.filter((c) => c != null));
  return node;
}

function icon(name, tone, extra) {
  const svg = document.createElementNS(SVG, 'svg');
  svg.setAttribute('class', ['i', tone === 'w' ? 'w' : 'g', extra].filter(Boolean).join(' '));
  svg.setAttribute('aria-hidden', 'true');
  const use = document.createElementNS(SVG, 'use');
  use.setAttribute('href', `#i-${name}`);
  svg.append(use);
  return svg;
}

const render = {
  beliefs: (r) => el('blockquote', null, r.quote),
  built: (r) => el('article', 'card', icon(r.icon, r.tone), el('h3', null, r.title), el('p', null, r.body)),
  recognition: (r) => el('div', 'ritem', el('p', 'yr', r.year), el('p', null, r.description)),
  now: (r) => {
    const card = el('article', 'card', icon(r.icon, r.tone, 'ic'), el('h3', null, r.title), el('p', null, r.body));
    if (r.link_text && r.link_href && SAFE_LINK.test(r.link_href)) {
      const a = el('a', null, r.link_text);
      a.href = r.link_href;
      card.append(a);
    }
    return card;
  },
  boards: (r) =>
    el('div', 'row',
      el('div', 'who', icon(r.icon, r.tone), el('div', null, el('h3', null, r.name), el('p', 'role', r.role))),
      el('p', null, r.body)),
  values: (r) =>
    el('div', r.highlight ? 'val lead-v' : 'val', icon(r.icon, r.tone), el('h3', null, r.title), el('p', null, r.body)),
};

export async function loadContent() {
  const listNames = Object.keys(LIST_TABLES);
  const [text, ...lists] = await Promise.all([
    supabase.from('site_text').select('key, value'),
    ...listNames.map((name) => supabase.from(LIST_TABLES[name]).select('*').order('position')),
  ]);

  if (text.error) {
    console.warn('Site text not loaded; showing built-in text.', text.error.message);
  } else {
    const values = new Map(text.data.map((row) => [row.key, row.value]));
    document.querySelectorAll('[data-text]').forEach((node) => {
      const value = values.get(node.dataset.text);
      if (value != null) node.textContent = value;
    });
  }

  lists.forEach((result, i) => {
    const name = listNames[i];
    const container = document.querySelector(`[data-list="${name}"]`);
    if (!container) return;
    if (result.error) {
      console.warn(`"${name}" not loaded; showing built-in content.`, result.error.message);
      return;
    }
    container.replaceChildren(...result.data.map(render[name]));
  });
}
