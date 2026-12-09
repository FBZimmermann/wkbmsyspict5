# WKBMSYSPICT5: tusk and ling commercial CPUE

Presentations for the WKBMSYSPICT5 data meeting on the commercial longline CPUE indices of Northeast Arctic tusk (usk.27.1-2) and ling (lin.27.1-2), with the analysis documents they refer to. Institute of Marine Research, Norway.

The site is published with GitHub Pages: open `index.html` there.

## Layout

```
tusk/presentation/   the tusk deck (Quarto RevealJS, self-contained HTML)
tusk/*.html          documents 0-8 the deck links to
tusk/docs/           PC assessment report (both species)
ling/presentation/   the ling deck
ling/*.html          documents 0-8
```

The folders mirror the analysis projects, so the decks' relative links work unchanged.

## Updating

The HTML files are rendered in the (non-public) analysis projects, which hold the confidential catch and logbook data. This repository receives only the rendered output:

1. Render the documents and decks in their projects.
2. `scripts/sync_from_projects.sh <projects-root>` copies them here. It also points the ling deck's link to the PC report at the tusk copy.
3. Commit and push to `main`. `.github/workflows/pages.yml` deploys the site; Pages must be set to *Source: GitHub Actions* (Settings > Pages).
