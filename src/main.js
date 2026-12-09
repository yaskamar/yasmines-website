import { supabase } from './supabase.js';
import { loadContent } from './content.js';
import { initContactForm } from './contact.js';
import { startTracking, recordView } from './tracking.js';

// Expose helpers in development so the connection can be checked from the browser console.
if (import.meta.env.DEV) Object.assign(window, { supabase, recordView });

// Sticky header: show its bottom border once the page has scrolled.
const top = document.getElementById('top');
const onScroll = () => top.classList.toggle('scrolled', window.scrollY > 8);
window.addEventListener('scroll', onScroll, { passive: true });
onScroll();

initContactForm();
loadContent().catch((err) => console.warn('Content not loaded; showing built-in content.', err));
startTracking();
