# Tavern 1776

A Discourse theme that turns the forum into a colonial tavern.

- **Header:** the painted signboard. Wainscot green with gilt lettering and a gilt line inset from the edge.
- **Page:** plaster by day; oak boards and a candle glow in the dark scheme.
- **Topic list:** the house ledger. Ruled top and bottom, with a column line before each figure.
- **Type:** IM Fell English for headings and small caps, Libre Caslon Text for body. No sans-serif.
- **Welcome banner:** Discourse's own welcome banner (headline and search), with the motto "Hang up your Hat, and speak freely" and a hanging tavern sign drawn in SVG.
- **Categories page:** boxes as ledger entries, each under an ink rule.

Status: **0.2.0.** CI passes (lint, type check, Discourse's core-features system spec). See [Known gaps](#known-gaps).

## Install

1. In Discourse, go to **Admin → Customize → Themes → Install → From a git repository**.
2. Enter this repository's URL.
3. On the theme's page, choose **Tavern 1776 Light** as the colour palette and **Tavern 1776 Dark** as the dark-mode palette.
4. Upload a logo under **Admin → Settings → Branding**. `brand/emblem.svg` (thirteen stars, gilt) is included for that purpose. With no logo set, the site title shows in the header in gilt Fell type.

The fonts are `.woff2` theme assets. The site setting `theme authorized extensions` must allow `woff2`.

## Settings

| Setting | Default | Effect |
|---|---|---|
| `show_welcome_banner` | on | The tavern notice. With Discourse's `enable welcome banner` site setting on, adds the motto line to that banner; with it off, shows the theme's own notice above the navigation on the default homepage |
| `show_hanging_sign` | on | Hanging sign in the banner or notice (always hidden at 768px wide and below) |
| `drop_caps` | on | Drop cap on the first paragraph of a topic's first post |
| `wood_grain` | on | Page glow, plus plank seams in the dark scheme |

Banner and sign wording live in `locales/en.yml` and can be changed per site under the theme's **Translations**.

## Layout

```
about.json                     colour schemes, font assets, modifiers
settings.yml                   theme settings
locales/en.yml                 strings and setting descriptions
common/common.scss             imports only
stylesheets/brand/             fonts.scss, colors.scss (theme tokens, light-dark())
stylesheets/app/               variables.scss (core variable overrides), then one file per area
stylesheets/components/        styles for the components below
javascripts/discourse/
  api-initializers/            renders the motto and sign into the welcome banner's outlets
  components/                  tavern-motto, tavern-banner-sign, tavern-banner (fallback), tavern-sign
assets/fonts/                  woff2 files and their OFL licence texts
brand/emblem.svg               star-ring mark for use as the site logo
spec/system/                   core features spec (from the Discourse theme skeleton)
```

Most of the look comes from overriding core CSS variables in `stylesheets/app/variables.scss`, which holds up better across Discourse upgrades than selector overrides. Theme colours follow Discourse's token naming (`--t-Tavern1776-…`) and hold their light and dark values with `light-dark()`.

## Develop

```bash
pnpm install
pnpm lint          # prettier, stylelint, eslint, type check
pnpm lint:fix
```

To preview against a site while editing, use the [Discourse Theme CLI](https://meta.discourse.org/t/82950): `gem install discourse_theme`, then `discourse_theme watch .`

CI (`.github/workflows/discourse-theme.yml`) runs Discourse's shared theme workflow on pushes to `main` and on pull requests.

## Known gaps

Things in the design mock-ups that this version does not do yet:

- **Oval avatars.** Avatars get a portrait ring but stay round.
- **Sidebar "The House" section.** Add House Rules / Guest Book links as a custom sidebar section in Discourse itself.
- **Mobile.** Only the banner has mobile-specific rules; the rest relies on core's responsive layout with the theme's variables.
- **Welcome banner headline.** "Welcome back, …" is Discourse's own text; change it under **Admin → Customize → Text** if you want tavern wording.
- **User pages, composer, chat, admin.** Inherit fonts and colours but have no dedicated styling.
- **Oxblood primary button in dark mode** sits on a dark page; check its contrast in context.

## Credits

- Scaffolding (lint configuration, CI workflow, spec) is from [discourse/discourse-theme-skeleton](https://github.com/discourse/discourse-theme-skeleton), MIT licensed.
- Fonts: IM Fell English and IM Fell English SC (Igino Marini), Libre Caslon Text (Pablo Impallari), all under the SIL Open Font License 1.1. Licence texts are in `assets/fonts/`.

No licence has been chosen for the theme's own code yet.
