// Kenneth Transier — résumé

// ──────────────────────────────────── STYLE ──

#let black   = rgb("#1a1a1a")
#let dark    = rgb("#333333")
#let mid     = rgb("#555555")
#let light   = rgb("#999999")
#let faint   = rgb("#bbbbbb")

#let railw   = 1.4in
#let gutter  = 14pt

#set page(paper: "us-letter", margin: (x: 0.75in, top: 0.6in, bottom: 0.5in))
#set text(font: "Helvetica Neue", size: 9.5pt, fill: dark)
#set par(leading: 0.55em, spacing: 0.6em, justify: false)
#set list(marker: text(fill: mid)[•], body-indent: 8pt, spacing: 0.5em)

// Section label — small caps, light gray, sits above entries.
#let section(title) = {
  v(14pt)
  text(size: 8pt, fill: light, tracking: 1pt, weight: "regular")[#upper(title)]
  v(6pt)
}

// Company name — large, bold, standalone line.
#let company(name) = {
  v(4pt)
  text(size: 14pt, weight: "bold", fill: black)[#name]
  v(3pt)
}

// Role + date on one line, italic role, pipe-separated date.
#let role(title, dates) = {
  text(style: "italic", fill: dark)[#title]
  text(fill: light)[ #sym.bar.v ]
  text(fill: light)[#dates]
  v(4pt)
}

// Inline entry for single-role companies: company, role, dates on two lines.
#let single(comp, title, dates, content) = {
  v(4pt)
  text(size: 14pt, weight: "bold", fill: black)[#comp]
  v(3pt)
  role(title, dates)
  content
  v(6pt)
}

// Skills row.
#let skill(label, value) = {
  grid(
    columns: (railw, 1fr), column-gutter: gutter,
    text(size: 9pt, weight: "bold", fill: dark)[#label],
    text(fill: dark)[#value],
  )
  v(3pt)
}

// Red placeholder.
#let todo(it) = text(fill: rgb("#c0392b"), style: "italic")[#it]

// ──────────────────────────────────── CONTENT ──

// ── Header ──

#text(size: 24pt, weight: "bold", fill: black, tracking: 0.5pt)[KENNETH TRANSIER]
#v(2pt)
#text(size: 11pt, weight: "medium", fill: dark)[Senior iOS Engineer]
#v(3pt)
#text(size: 9pt, fill: light)[
  Seattle, WA #sym.bar.v hello\@kenneth.fm #sym.bar.v (206) 618-6215 #sym.bar.v kenneth.fm
]
#v(4pt)
#text(size: 9.5pt, fill: mid)[
  Eleven years shipping iOS products from first prototype to millions of users.
]

// ── Work Experience ──

#section("Work Experience")

#text(size: 14pt, weight: "bold", fill: black)[GOAT]
#v(3pt)
#role("Senior Software Engineer II", "2024 – 2026")

iOS lead on the flagship shopping app — a global marketplace for sneakers and
apparel with 60M+ members across 170 countries.

- Led iOS delivery end to end, coordinating iOS engineers, technical project
  managers, backend, and product from scoping through release.
- Rebuilt the product page, buy bar, and search — the app's core path from
  discovery to purchase. #todo[Outcome with a number — conversion, speed, crash rate?]

#v(4pt)
#role("Senior Software Engineer I", "2021 – 2024")

- Piloted SwiftUI and async/await in the codebase, setting the patterns the
  team adopted for new feature work.

#v(6pt)

#single("Invisible Children", "Consultant", "2013 – Present")[
  Thirteen-year architect of Crisis Tracker, a real-time mapping platform
  monitoring Lord's Resistance Army activity through 75 early-warning radios
  across central Africa. Own the full stack — data ingestion, mapping UI, and
  alert system.
]

#single("Tavour", "Senior Software Engineer", "2020 – 2021")[
  - Shipped on-device visual search — a Core ML model that identifies craft
    beer from a photo of its label, cutting lookup time 10×. Built a
    synthetic-data pipeline from a federal label archive to reach \~90%
    catalog coverage.
]

#text(size: 14pt, weight: "bold", fill: black)[Blue Bottle Coffee]
#v(3pt)
#role("Senior Software Engineer", "2018 – 2020")

Launched the iOS order-ahead app across 70 cafés in six months. Drove \$2.5M
in first-year revenue, 500K orders, and a 35% daily conversion rate.

- Built checkout and payments on the Square SDK — card vaulting, transaction
  processing, and Apple Pay.

#v(4pt)
#role("Software Engineer", "2016 – 2018")

- Designed and built Coffee Match, a recommendation engine matching each
  coffee to a customer's taste profile.
- Added Apple Pay and PayPal to checkout — PayPal lifted conversion 20%.

#v(6pt)

#single("Move Loot", "Software Engineer", "2015 – 2016")[
  - Built buyer and seller features for a nationwide furniture marketplace
    and warehouse tooling for its fulfillment operation.
]

// ── Skills ──

#section("Skills")

#skill("Languages", [Swift, Ruby, JavaScript, SQL])
#skill("iOS", [SwiftUI, UIKit, Core ML, XCTest, SPM, CocoaPods])
#skill("Web & Data", [Ruby on Rails, React, React Native, GraphQL, PostgreSQL])
#skill("Infra", [GitHub Actions, Cloudflare Pages, MapLibre GL])

// ── Education ──

#section("Education")

#text(size: 14pt, weight: "bold", fill: black)[University of Washington]
#v(3pt)
#text(style: "italic", fill: dark)[B.A. Political Science]
#text(fill: light)[ #sym.bar.v 2015]