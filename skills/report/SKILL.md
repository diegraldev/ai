---
name: report
description: Build short, self-contained HTML reports for a change, benchmark, comparison, or piece of work. Use whenever the user asks for a report or anything they want to see as HTML. In T3 Code, always render inline via html_preview + html_render, never just a file path or screenshot.
---

# Report

A concise report readable in under 60 seconds. Only what matters: what happened, what changed, and percentage improvements or regressions. Cut everything else.

## Rules

1. **Single self-contained `.html` file** (inline CSS/JS; Chart.js via CDN with fallback). **In T3 Code, always display it with `html_preview` + `html_render`**—never just a file path or screenshot. Also save the `.html` file and report its absolute path.
2. **Minimal monochrome styling:** One font family, one accent color; no gradients, shadows, emojis, or decorative cards.
   - **Standalone HTML file:** black background (`#000000`), white text (`#f5f5f5` headings, `#d6d6d6` body, `#9a9a9a` secondary).
   - **T3 Code HTML artifact:** use host theme variables (`--background`, `--foreground`, `--chart-1`, etc.) and leave `html`/`body` without a hardcoded background.
3. **Minimal header:** Title + one-line description + date only. No eyebrows, badges, tabs/nav, KPI cards, TOC, or extra buttons.
4. **Summary:** One short, coherent paragraph stating what this covers, the context/problem, what was compared or measured, and based on what data.
5. **Context in short bullets:** Key points on what was done, changed, and achieved. No "before/after" narrative tables.
6. **Comparison table (only when comparing):** One row per metric with compared values and **always a `% change` column**. Color the `%` by declared metric direction: higher-is-better → green ↑ / red ↓; lower-is-better → green ↓ / red ↑; neutral → gray.
7. **Simple charts (when helpful):** One idea per chart. If comparing, place the chart **directly below the table**. Use Chart.js with load animation, tooltips, and gentle auto-cycle (respect `prefers-reduced-motion`). Include a one-line caption with the key takeaway. Use real data; if illustrative, label it explicitly.
8. **Always short:** No "details" section, no KPI strips, no filler. Delete any sentence that does not explain what happened, what changed, or by how much.
9. **Personal takeaway:** End with 2–3 short, natural sentences—as if speaking in person—covering what happened, why, and a concrete recommendation if applicable. Upbeat if it went well, realistic if it did not; do not repeat the numbers above.
10. **Print:** Under `@media print`, invert to white background / black text and disable animations.

## Verification

- [ ] Header has only title + description + date.
- [ ] One summary paragraph; short context bullets (no narrative before/after table).
- [ ] If comparing: table has direction-colored `% change` column with chart directly underneath.
- [ ] Styling matches target (standalone `#000000` or T3 theme variables), single font family.
- [ ] Readable in <60 seconds; no KPIs, nav, or extras.
- [ ] Brief, natural personal takeaway at the end.
- [ ] Rendered and verified; in T3 Code, shown via the HTML artifact viewer.
