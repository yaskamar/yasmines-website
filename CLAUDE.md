# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

`Yasmine Kamar Website.html` is Yasmine Kamar's personal one-page website: a single, self-contained static HTML file. There is no build step, package manager, linter or test suite. To preview it, open the file in a browser (or the built-in browser pane). It is not a git repository.

The site appears to be published as the public artifact "Yasmine Kamar" (slug `4b2b51a0-bb47-40fd-a86c-27c07683c2dd`). Before republishing, check the slug with `get_artifact`. The page is **public**, so any republish needs `shared_live: "public"` and the artifact title. Edits to the local file do not go live until it is republished.

Other contents of this folder are not part of the site: `Claude-Code-Playbook/` (a `sanity-check` skill and two inspiration screenshots) and `kanban.html.zmdownload` (an empty, partial download).

## File structure

Everything is inline: CSS, an SVG icon sprite, the portrait and one small script.

- **Lines 10–14** hold the design brief as a CSS comment (voice, idea, picture, colour/type, layout). Treat it as the spec for the page and keep changes consistent with it.
- **`:root` (line 15)** defines all brand tokens: `--green`, `--teal`, `--teal-deep`, `--sand`, `--sage`, `--surface`, `--raised`, `--ink`, `--muted`, `--line`, `--display` (Newsreader 500), `--sans` (Inter 400/500). Use tokens only. Hard-coded hex values appear only inside the river SVG.
- **Icon sprite (line 36)** is a hidden `<svg>` of `<symbol id="i-*">` (tilapia, wheat, sprout, cpu, factory, award…). Use icons with `<svg class="i g|w"><use href="#i-name"/></svg>`. Add `g` for green or `w` for teal/water.
- **Each section is preceded by its own `<style>` block.** Section CSS sits next to its markup and is not centralised. Order: header/nav → `#hero` → `#about` (the one sand band) → `#beliefs` (sage) → `#built` (cards + Recognition) → `#now` → `#boards` → `#values` → river banner → `#contact` (green) → footer.
- **Line 89 is a ~98 KB base64 JPEG** (the hero portrait). Never read the whole file in one go. Read around line 89 with offset/limit, or grep. To replace the photo, swap only that `src`.
- **Line 211** is the animated "Nile" river banner with swimming tilapia (`.swim` keyframes). It is the page's only decorative divider.
- **Script (lines 225–231)** only toggles the `.scrolled` border on the sticky header.

## Conventions

- Layout: content width 1200px (`.wrap`), sections use `.sec` (64px block padding). Grids use `auto-fit`/`minmax(min(100%,Npx),1fr)` and stack below 760px. Nav links hide below 860px.
- Nav anchors in the header must match section `id`s. Update both when adding or renaming a section.
- Accessibility is deliberate: `aria-hidden` on decorative SVGs, `:focus-visible` outline, 44px minimum button height, and `prefers-reduced-motion` disables all animation. Keep these intact.
- Copy is first person, warm and plain. Any text written in Yasmine's name should follow the `yasmine-voice` skill, and colour, font and layout choices should follow the `yasmine-brand` skill. Facts (figures, awards, roles) must come from what is already on the page or from Yasmine. Do not invent them.
