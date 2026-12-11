---
name: landing
description: Design and build high-craft, anti-slop product landing pages with intentional typography, motion, transitions, and optional 3D/WebGL moments. Use when asked to build, redesign, or polish a landing page, marketing site, hero section, or product website.
---

# High-Craft Product Landing Pages

Build distinctive, visually compelling product websites (Linear / Figma / Stripe / x.ai bar)—never generic AI templates.

## 1. Visual Direction (Before Writing Code)

Lock these in first, grounded in the actual product:
- **Concept & mood:** 1 clear aesthetic direction tailored to the product's domain.
- **Typography:** 1–2 deliberate font families with strong hierarchy and tight display tracking; body line length ≤ 75ch.
- **Palette:** 1 disciplined color system (background, surface, primary ink, muted ink, 1 intentional accent).

## 2. Layout, Hero & Copy

- **Hero owns the first viewport (`100svh` / `1440×900`):** Lead with plain, sharp copy stating what the product does and show the **real thing** (live UI preview, interactive demo, crisp screenshot, or tailored 3D/shader showcase).
- **Varied section pacing:** Keep equal left/right container edges, but alternate section geometry (full-bleed showcase, asymmetric split, interactive demo, clean comparison) so adjacent sections never repeat the same card grid.
- **Plain human copy:** Concrete benefits and real product capabilities—no vague hype or filler marketing buzzwords.

## 3. Motion, Transitions & 3D (High-Impact, 60fps)

- **Signature moments, not noise:** Use **1 orchestrated hero entrance** and **1–2 memorable visual moments** across the page (scroll-linked reveal, interactive product state, or lightweight 3D/WebGL shader where it fits software/tech).
- **Use proven primitives for heavy lifting:** Use Motion / GSAP for choreography and transitions, Three.js / R3F or lightweight canvas/WebGL shaders for 3D, and crisp vector icons (e.g. Lucide)—build custom layouts/effects directly instead of copy-pasting noisy template kits.
- **Physics & performance:** Prefer `ease-out` curves (150–250ms), animate GPU properties only (`transform`, `opacity`), lazy-load heavy 3D/canvas assets with clean static fallbacks, and respect `prefers-reduced-motion`.

## 4. Hard Anti-Slop Rules

- No cliché purple/neon-on-black gradients or warm-cream + terracotta defaults unless explicitly requested.
- No identical rounded SaaS card grids repeated down the page.
- No tracked-out ALL-CAPS eyebrow pills, no fake `01 / 02 / 03` markers on non-sequential lists, and no decorative emojis.
- No identical fade-and-slide-up entrance slapped onto every section.
- Never ship broken images, empty placeholder boxes, or fake stats.

## 5. Verification (Real Browser)

Inspect the rendered site at desktop (`1440px`) and mobile (`390px`):
- Zero horizontal overflow and balanced spacing/alignment.
- Readable contrast on all text, buttons, and overlays.
- Animations/3D run smoothly with clean fallbacks and no console errors.
