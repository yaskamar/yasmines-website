import { supabase } from './supabase.js';

// Anonymous visit counts in public.page_views: one "page" row per load and one row per section
// the first time it is scrolled into view. No cookies, IDs or personal data are stored.
// Only runs in production builds, and not for visitors who ask not to be tracked.

export function recordView(section) {
  return supabase
    .from('page_views')
    .insert({ section })
    .then(({ error }) => {
      if (error) console.warn('View not recorded.', error.message);
      return !error;
    });
}

function visitorOptedOut() {
  return navigator.doNotTrack === '1' || navigator.globalPrivacyControl === true;
}

export function startTracking() {
  if (!import.meta.env.PROD || visitorOptedOut()) return;

  recordView('page');

  const seen = new Set();
  const observer = new IntersectionObserver(
    (entries) => {
      for (const entry of entries) {
        const id = entry.target.id;
        if (!entry.isIntersecting || seen.has(id)) continue;
        seen.add(id);
        observer.unobserve(entry.target);
        recordView(id);
      }
    },
    { threshold: 0.4 },
  );
  document.querySelectorAll('section[id]').forEach((section) => observer.observe(section));
}
