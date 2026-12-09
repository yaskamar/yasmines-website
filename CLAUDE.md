# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

Yasmine Kamar's personal one-page website, a Vite web app (vanilla HTML/CSS/JS, no framework). It was converted from the single-file `Yasmine Kamar Website.html`. That file is kept as the original reference and is **no longer the source**: edit `index.html` and `src/`.

## Commands

```powershell
npm install          # if the npm cache errors with EEXIST/EBADF, add: --cache <a fresh folder>
npm run dev          # dev server on http://localhost:5173 (also: .claude/launch.json "website")
npm run build        # production build to dist/
npm run preview      # serve the built dist/
```

There is no linter or test suite. "Working" means `npm run build` succeeds and the dev page loads with no console errors.

## Structure

- **`index.html`** holds all the markup. It keeps the hidden SVG icon sprite (`<symbol id="i-*">`, used as `<svg class="i g|w"><use href="#i-name"/></svg>`, where `g` is green and `w` is teal) and the animated "Nile" river banner. Both must stay inline in the HTML, because `<use href="#…">` only works within the same document.
- **`src/styles.css`** contains the original per-section `<style>` blocks, concatenated in page order. The first block holds the design brief comment and the `:root` brand tokens (`--green`, `--teal`, `--sand`, `--sage`, `--surface`, `--ink`, `--muted`, `--line`, `--display` Newsreader 500, `--sans` Inter). Use tokens only and keep changes consistent with the brief.
- **`src/main.js`** is the entry script. It toggles the `.scrolled` header border, then starts the three Supabase features below.
- **`src/content.js`** handles editable content. Elements marked `data-text="<key>"` get their text from `site_text`, and containers marked `data-list="<name>"` are rebuilt from the matching `site_*` table, in `position` order. The text already in `index.html` is a **fallback**, shown first and kept if a request fails. When adding editable text, add the row in Supabase *and* the same text plus the `data-text` attribute in the HTML. Rendering uses `textContent` and DOM nodes only (never `innerHTML`). Links must start with `https://` or `mailto:`.
- **`src/contact.js`** runs the "Let's talk" form (`#contact-form`), which inserts into `contact_messages`. It has client-side validation and a hidden `website` honeypot field to catch spam bots.
- **`src/tracking.js`** records anonymous views in `page_views`: one `page` row per load, plus one row per section the first time it's 40% visible. It runs only in production builds and skips visitors with Do Not Track or Global Privacy Control turned on. In dev, `window.recordView(section)` exists for testing.
- **`public/portrait.jpg`** is the hero portrait, served at `/portrait.jpg`.

Section order is: header/nav → `#hero` → `#about` (the one sand band) → `#beliefs` → `#built` → `#now` → `#boards` → `#values` → river → `#contact` → footer. Nav anchors must match section `id`s.

## Conventions

- Layout: content width 1200px (`.wrap`), `.sec` sections, `auto-fit`/`minmax(min(100%,Npx),1fr)` grids that stack below 760px. Nav links hide below 860px.
- Keep the accessibility features: `aria-hidden` on decorative SVGs, `:focus-visible`, 44px minimum buttons, and `prefers-reduced-motion` turning off the swimming-fish animation.
- Copy is first person, warm and plain. Text in Yasmine's name should follow the `yasmine-voice` skill, and visual choices the `yasmine-brand` skill. Never invent facts, figures or awards.

## Deployment and backend

- GitHub: public repo `yaskamar/yasmines-website`. Git is not installed locally, so files are uploaded with `gh api` (contents API). Never upload `node_modules/`, `dist/`, `.claude/` or any secret key.
- Supabase project "Yasmine's Website" (ref `ucacijjvefsszpriujzr`, eu-west-1) is connected through `src/supabase.js`, which exports a shared `supabase` client. Import it from there and don't create another one. The URL and publishable key come from `.env.local`, which is gitignored; `.env.example` is the template. Restart `npm run dev` after editing env files. In dev, the client is also available as `window.supabase` for console checks. Never use the secret/service-role key here.
- **Database schema** lives in `supabase/migrations/`. Apply changes as new migration files (with the Supabase MCP `apply_migration`, under the same name) and never edit applied ones.
  - Content tables (`site_text`, `site_beliefs`, `site_built`, `site_recognition`, `site_now`, `site_boards`, `site_values`): visitors get read-only access to rows where `visible`. Yasmine edits them in the Supabase Table Editor.
  - `icon` must be one of the sprite's 16 names (`site_icon` domain), and `tone` is `g` or `w`.
  - `contact_messages` and `page_views` are **insert-only** for visitors, through column-level grants. Nobody without dashboard access can read them. The `page_views_daily` view summarises counts per day.
  - Access works like this: revoke everything from `anon` and `authenticated`, then grant only what's needed, and add RLS policies. Every new table needs the same treatment.
  - The project's own `rls_auto_enable()` event trigger switches on RLS for new public tables automatically. The advisor flags it as callable by anyone, but that's harmless because it only runs as an event trigger.
- **Testing database features** writes real rows. Delete test rows afterwards, and use `example.com` emails so they're easy to find.
- The site is also published as the **public** claude.ai artifact "Yasmine Kamar" (slug `4b2b51a0-bb47-40fd-a86c-27c07683c2dd`). Republishing needs a single self-contained HTML, so inline the CSS/JS/image again (or use `publish_files` with the built `dist/`), and confirm with Yasmine first.
