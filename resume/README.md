# Résumé

Source for `../assets/resume.pdf` (served at `/assets/resume.pdf`).
Layout follows the Standard Resume "software engineer" template: a narrow left
rail for dates + section labels, content in the wider right column.

## Build

```bash
brew install typst                       # one-time
typst compile resume.typ ../assets/resume.pdf
typst watch  resume.typ ../assets/resume.pdf   # live rebuild while editing
```

## Editing

`resume.typ` is split into STYLE (fonts, colors, spacing, layout helpers) and
CONTENT (just the words).

- **Add a role:** `#entry("Dates", "Company, Title")[ … ]`. The body can be a
  paragraph, a `- bulleted list`, or a paragraph followed by `#v(2pt)` and a list.
- **Section header:** `#section("Name")` — the label lives in the rail.
- **Skills:** `#facts(( ("Label", [values]), … ))`.
- **Avatar:** set `#let photo = "../images/kenneth.jpg"` (or another headshot) to
  show a circular photo top-left; `none` omits it.
- **`#todo[…]`** renders a red placeholder — replace every one before sending.
- **Fit knobs** (top of STYLE): `railw`, page `margin`, text `size`,
  `par(leading:)`, and the `v()` values in `section` / `entry`.

Work history is set to fill page one; a `#pagebreak()` starts projects + skills
+ education on page two. Remove it if the content shrinks enough to fit one page.
