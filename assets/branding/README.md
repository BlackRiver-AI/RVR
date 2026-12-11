# Visual Identity

A preliminary, monochrome identity for an international research initiative. It is deliberately
restrained: the subject is a research question, not a product launch.

**Status:** preliminary for the RVR initiative; the BlackRiver AI mark is the existing company mark and is
reproduced here unchanged.

## Two marks, two scopes

| Mark | Scope | Files |
|---|---|---|
| **BlackRiver AI** — two waves, white and river blue, on a dark tile | The institution. Used for the GitHub organisation, and for any BlackRiver AI project that is not RVR. | [`blackriver-mark.svg`](blackriver-mark.svg) · [`blackriver-avatar-512.png`](blackriver-avatar-512.png) |
| **RVR** — three streams converging into one line | The research initiative. Used for the repository, documents, announcements, and any future specification. | [`rvr-mark.svg`](rvr-mark.svg) and the banner, lockup and tile files below |

The organisation avatar uses the **BlackRiver AI** mark, because the organisation hosts work beyond RVR.
The RVR mark identifies the initiative and should not be used as the institution's face.

## The RVR mark

Three streams converge into a single continuous line. The reading is intentional and double:

- **Structurally** — many modalities, one representation. The convergence is not a container: the lines
  become one line.
- **Historically** — a river delta. BlackRiver.

The mark is monoline, geometrically constructed, and prints at one colour. It contains no gradient, no
glow, no neural-network motif, and no imagery of brains, circuits, or robots.

| File | Use |
|---|---|
| [`rvr-mark.svg`](rvr-mark.svg) | Primary mark, black on light surfaces |
| [`rvr-mark-inverse.svg`](rvr-mark-inverse.svg) | Primary mark, white on dark surfaces |
| [`rvr-mark-tile.svg`](rvr-mark-tile.svg) | Square application for avatars and small formats |
| [`rvr-avatar-512.png`](rvr-avatar-512.png) | 512 px raster for the GitHub organisation avatar |
| [`rvr-lockup.svg`](rvr-lockup.svg) · [PNG](rvr-lockup.png) | Horizontal lockup on light surfaces |
| [`rvr-lockup-inverse.svg`](rvr-lockup-inverse.svg) · [PNG](rvr-lockup-inverse.png) | Horizontal lockup on dark surfaces |
| [`rvr-identity-sheet.png`](rvr-identity-sheet.png) | One-page identity overview (preview artefact) |
| [`rvr-social-preview.svg`](rvr-social-preview.svg) · [PNG](rvr-social-preview.png) | 1280 × 640 social preview for GitHub and link cards |

## The banner

| File | Use |
|---|---|
| [`rvr-banner-dark.svg`](rvr-banner-dark.svg) · [PNG](rvr-banner-dark.png) | Dark surfaces, default repository banner |
| [`rvr-banner-light.svg`](rvr-banner-light.svg) · [PNG](rvr-banner-light.png) | Light surfaces, print, documentation |

The README serves the appropriate banner using a `prefers-color-scheme` switch, so the identity remains
legible in both GitHub themes.

## Colour

The palette is monochrome by design. A single ink and a single ground, with two neutral greys for
hierarchy; the identity carries no accent colour, because an accent would date the material and compete
with the content.

| Token | Dark | Light | Use |
|---|---|---|---|
| Ink | `#FAFAFA` | `#0A0A0A` | Wordmark, mark, primary text |
| Ground | `#0A0A0A` | `#F7F7F5` | Banner background |
| Muted | `#9E9E9E` | `#5E5E5A` | Secondary text, descriptors |
| Faint | `#6E6E6E` | `#8A8A85` | Tertiary text, metadata |
| Rule | `#2E2E2E` | `#D6D6D2` | Hairlines and separators |

Reproduction in true black and white is intended, not tolerated.

## Typography

- **Primary:** Inter (or Inter Display), used in Light for headlines, Regular for body, and Bold for the
  RVR wordmark.
- **Tracking:** wide tracking on the wordmark and on descriptors (0.2–0.45 em) to give the lockup a
  documentary rather than promotional register.
- **Fallback:** any neutral grotesque with a similar x-height; the identity must survive font
  substitution.

No serif display faces, no all-caps headlines longer than one line, no decorative ligatures.

## Usage

- Clear space around the mark: at least the height of one stream stroke on all sides.
- Minimum sizes: mark 16 px for the tile, 24 px for the line mark; lockup 160 px wide.
- Do not recolour, outline, rotate, add shadows, or place the mark on a photographic background.
- Do not use the mark as a bullet, a spinner, or a decorative divider.
- The descriptor "The lingua franca of the AI era" is part of the identity and is set in sentence case.
  "One format. Every modality. Any intelligence." is a secondary phrase and is set in small caps or
  wide-tracked uppercase.

## Regenerating the raster assets

The SVGs are the source of truth; the PNGs are renders at their intrinsic size. From the repository
root:

```sh
./scripts/render-branding.sh     # renders every SVG to PNG (needs Chromium)
python3 scripts/make-identity-sheet.py   # rebuilds the one-page identity sheet
```

Both scripts are deterministic and need no network access. The 512 px avatar is rendered from
`rvr-mark-tile.svg` with the same HTML wrapper used by the script.

The social preview is a 1280 × 640 rendering of `rvr-social-preview.svg` on pure black; it is uploaded
manually in the repository settings, because GitHub exposes no API for the social preview image.

## What this identity is not

It is not a logo system for a product, and it does not include a typeface licence, a colour space
specification, or a trademark registration. The identity is excluded from the repository's open licenses:
see [`../../LICENSING.md`](../../LICENSING.md#5-branding-and-trademark), and the outstanding trademark
question in [`../../GOVERNANCE.md`](../../GOVERNANCE.md#7-unresolved--reserved-for-the-founder).
