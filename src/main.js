import { supabase } from './supabase.js';

// Expose the client in development so the connection can be checked from the browser console.
if (import.meta.env.DEV) window.supabase = supabase;

// Sticky header: show its bottom border once the page has scrolled.
const top = document.getElementById('top');
const onScroll = () => top.classList.toggle('scrolled', window.scrollY > 8);
window.addEventListener('scroll', onScroll, { passive: true });
onScroll();
