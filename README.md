# InCorp — Static Mirror (Global + Vietnam)

A fully static, self-contained mirror of the InCorp network entry experience:

- `index.html` — the **global `incorp.asia` homepage** ("no country selected"
  entry), where the visitor picks a location — same as the live network
- `vietnam/index.html` — the **Vietnam homepage** (`vietnam.incorp.asia`)
- ~770 more pages of the Vietnam site at their original URL paths

All CSS, images, fonts, and icons are served locally from `assets/`. There are
**no scripts**: no trackers, no forms that submit, no widgets. Every internal
link is root-relative (`/path/index.html`), so navigation works like the live
site on any static host.

## Contents

```
index.html            — global incorp.asia homepage (country chooser)
vietnam/index.html    — Vietnam homepage
<path>/index.html     — all other mirrored pages at their original URL paths
assets/               — shared stylesheets, images, fonts, icons
Dockerfile            — nginx container for deployment
nginx.conf            — static server config (directory index resolution)
```

## Deploy

### Option 1 — Docker (recommended)

```sh
docker build -t incorp-static .
docker run -p 8080:80 incorp-static
# open http://localhost:8080
```

Any static-site container works — this one is just nginx:alpine (~23 MB).

### Option 2 — Any static host

Upload the entire `site/` contents as-is to the site **root** (links are
root-relative):

- **Netlify / Vercel / Cloudflare Pages** — drag-and-drop this folder
- **GitHub Pages** — push to a repo, enable Pages
- **S3 / Azure Blob / GCS** — upload, enable static website hosting
- **IIS / Apache** — copy into the site root

### Option 3 — Local preview

```sh
npx serve .
```

## Behavior notes

- The "Choose Location" dropdown on every page is a pure-CSS widget. Vietnam
  leads to the local `vietnam/index.html`; other countries go to their live
  InCorp sites (not mirrored) — same as the real network.
- Internal page links are root-relative (`/path/index.html`) and work whether
  the page URL is `/dir` or `/dir/`.
- Links to pages that are dead on the live site (404s like `/privacy-policy/`,
  `/blogs/`) still point at `https://vietnam.incorp.asia/...` and behave the
  same as the original.
- External links (other InCorp country sites, social media) are unchanged.
- Forms and search are inert — there is no backend.
- FAQ accordions (all 3 variants used across the site) expand/collapse via
  pure-CSS checkbox toggles — no JavaScript.
- Sliders show their first slide only (carousel JS removed by design).
- On mobile (≤768 px) a slim logo header plus the topbar replaces the
  JS-driven menu, so the location switcher stays usable.
