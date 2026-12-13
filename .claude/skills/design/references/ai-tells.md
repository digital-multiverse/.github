# AI tells: the looks that give a page away

Shared by `design` (§6, before handing over) and `design-review` (lens 7). Dated 2026-12-13: these
lists go stale as models move to the next default, so add what reviews find, with the date. Each tell is something
you can **see on a screenshot**, so this list is checked on the rendered page, never on the code or
the plan. taste-skill §9 has more micro-tells (em-dash, eyebrows, status dots); this file is the
short list we check every time, plus the ones it misses that showed up on our own sites.

A tell is not banned. It fails only when nobody chose it: if the page keeps one, the hand-over says
why this project needs it ("GlowhouseTV is about a fire: the photo carries the page"). "It looks
clean" is not a reason.

## How to check

1. Take the screenshots (1280 full page, 1280×800 fold, 390 full page).
2. **Give them to a fresh subagent with this file and nothing else**: no brief, no plan, no code,
   not your opinion of the page. The author of a page can't see its own defaults; a reader who
   wasn't there can. Ask it: "Which of these tells do you see? Quote where. Then: if you saw this
   page with no logo, would you guess a person or a model made it, and why?"
3. Every hit is fixed, or kept with its reason in the hand-over. Then re-shoot and re-check once.

## The tells

### Structure (the biggest one, and the one palettes can't hide)

- **S1 · The landing skeleton.** Hero (headline + one-line subtitle + button) → row of equal cards
  → grid of features → closing CTA → footer, every section the same width and rhythm. Swap the words
  and it could sell anything. *Seen:* glowhousetv.com 2026-12 (hero → 4 cards → 3×2 features →
  footer). *Instead:* let the subject choose the order and form: a fireplace page can be one long
  scene you scroll down through, a studio page can read like a list of works with dates.
- **S2 · Feature grid of "bold coloured label + one sentence".** 2×3 or 3×2 cells, accent-coloured
  title, one line under it, no image. *Seen:* "You tend the fire" on glowhousetv.com. *Instead:* show
  the thing (a crop of the fire with a caption), or write it as running prose, or a real list.
- **S3 · Three or four equal cards in a row**, same image ratio, same radius, same caption style.
- **S4 · Every section centred on the same column** with identical top/bottom padding; nothing
  breaks the grid, nothing bleeds, no section is allowed to be bigger than the others.
- **S5 · Edges that don't line up**: hero text at one left edge, sections at another, footer at a
  third. Generated pages assemble blocks; a person aligns them. *Seen:* glowhousetv.com (48 / 112 px).

### Type and colour

- **T1 · No typographic decision**: system UI, Inter, or one geometric sans for everything at
  regular/bold only. *Seen:* glowhousetv.com uses the browser default.
- **T2 · Half the headline in the accent colour** ("Cinco mundos, / *un mismo estudio.*" in gold),
  or gradient text. *Seen:* digital-multiverse direction 1.
- **T3 · The default dark palettes**: navy or near-black + one glowing accent (gold, cyan, violet),
  with a star field, grain or glow. *Seen:* digital-multiverse direction 1 ("night sky").
- **T4 · Blue → violet gradient** anywhere: hero band, logo tile, button. *Seen:* direction 1h.
- **T5 · One radius everywhere** (every card, button and image at 12–16 px) and one soft shadow.
- **T6 · The second-wave "tasteful" look** that models moved to once purple was banned: cream or
  off-white paper (#F4F1EA-ish) + italic display serif (Fraunces, Recoleta, Playfair) + terracotta
  accent. Also the overused fonts: Inter, Roboto, Geist, Plus Jakarta, Space Grotesk.
- **T7 · Flat type scale**: headings barely bigger than body (ratio under ~1.25×), or every heading
  in the same weight.
- **T8 · Atmosphere effects**: radial spotlight or halo glow, grain, decorative grid lines or
  stripes behind the content, a pulsing dot, a blinking cursor, a marquee.

### Components

- **C1 · Pill button pair**: filled primary + outlined ghost, side by side under the subtitle.
- **C2 · Logo = initials in a rounded square** with a gradient. *Seen:* "DM" tile, direction 1h.
- **C3 · Decorative diagrams that explain nothing**: orbits, constellations, node graphs, floating
  blobs standing in for an image. *Seen:* the orbit system, direction 1. If the subject has a real
  image (a screenshot, a photo, the fire), use it; if not, use type, not a made-up diagram.
- **C4 · Icon + title + sentence** cells with line icons from one set.
- **C5 · Div-built fake screenshots** of the product (taste-skill §9.F).
- **C6 · Eyebrow above every heading**: a small uppercase kicker or pill chip ("OUR PROJECTS",
  "✦ New") on top of each section title, or tiny numbered section labels ("01 /").
- **C7 · Icon tile stacked above a heading**, or a hairline border plus a wide soft shadow on the
  same box.
- **C8 · Stat strip under the hero**: three or four big numbers with small labels.

### Copy that shows in the layout

- **W1 · Headline as a slogan with a twist** ("Five worlds, one studio", "X, reimagined") instead
  of saying what the thing is.
- **W2 · Feature labels as verb pairs** ("Light it, feed it", "Plan. Build. Ship.").
- **W3 · A "Free" / "No ads" cell** as a feature. Say it once, near the button.
- **W4 · Every paragraph the same length**, every card text the same number of lines.
- **W5 · Aphoristic cadence**: "Not a feature. A platform.", "X. Y." two-fragment headings,
  "rather than…", "without the…", runs of negations.
- **W6 · Virtue words** standing in for facts: honest, calm, quiet, thoughtful, crafted, simple.
- **W7 · Invented specifics**: batch numbers, origin stories, names, testimonials or figures that
  aren't in the intent file. A plainer line or an empty slot is better than a made-up detail.

Banning a tell breeds the next one ("no hype" breeds "quiet, honest"; "be specific" breeds invented
numbers; "no purple" breeds cream and serif). Each fix above says what to do **instead**; if you
can't say what the subject asks for, the problem is the missing reference (`design` §2), not the
colour.

## What reads as human (use at least two, on purpose)

From the subject, not from design trends:

- **A real artefact on the first screen**: the product, the photo, the person, the place, at a
  size that lets you see detail. Not a mockup of it.
- **One thing out of scale**: a huge number, a tiny caption, an image bleeding off the edge, a
  section much longer than the others because it matters more.
- **Uneven rhythm**: sections of different widths and densities; some text-only, some image-only.
- **Specific words**: dates, names, places, numbers that could only belong to this project ("since
  May", "four fireplaces", "logs char, split and fall onto the embers").
- **A typeface chosen for the subject** (a fireplace page and a voting-data page don't share one),
  with real typographic detail: proper quotes, small caps or old-style figures where they help.
- **Borrowed from the subject's own world, not from other websites**: a TV listing, a ticket, a
  field notebook, a ballot paper, a museum label. Name the real object you took it from.
