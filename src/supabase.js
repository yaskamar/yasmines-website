import { createClient } from '@supabase/supabase-js';

// Project "Yasmine's Website" (ref ucacijjvefsszpriujzr). Values come from .env.local (see .env.example).
const url = import.meta.env.VITE_SUPABASE_URL;
const key = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY;

if (!url || !key) {
  throw new Error('Missing VITE_SUPABASE_URL or VITE_SUPABASE_PUBLISHABLE_KEY. Copy .env.example to .env.local.');
}

// The site has no sign-in, so don't keep auth sessions in the visitor's browser.
export const supabase = createClient(url, key, {
  auth: { persistSession: false, autoRefreshToken: false },
});
