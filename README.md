# GBIF Forum theme for Discourse

Brings the GBIF Data Blog minimal design (v2) to the GBIF community forum, [discourse.gbif.org](https://discourse.gbif.org), with the GBIF Forum pill as the header logo.

- **Logo:** the GBIF Forum pill (`assets/gbif-forum-logo.svg`) on desktop, mobile and in dark mode
- **Type:** Bitter SemiBold for titles, Rubik for text (bundled, OFL)
- **Colour:** GBIF.org Design System tokens as two palettes, *GBIF Light* and *GBIF Dark*
- **Shape:** 4px corners, hairlines instead of shadows, outlined chips that fill green when active, no all-caps text

## Install

1. Admin → Appearance → Themes → **Install** → *From a git repository* → `https://github.com/gbif/discourse-gbif-forum-theme`
2. Leave it off as the default at first. Preview it on the live forum with `https://discourse.gbif.org/?preview_theme_id=<id>` (the id is in the theme's admin URL).
3. When it's approved: make it the default theme, and choose **GBIF Light** as the colour palette (and **GBIF Dark** as the dark palette, if dark mode is on).

The logo is set by the theme, so the logo in Admin → Branding can stay as it is. If the forum runs a Discourse version older than the `home-logo-image-url` hook, upload `assets/gbif-forum-logo.svg` as the logo and mobile logo in Admin → Branding instead; the theme's CSS still sizes it.

## Homepage setup (admin settings)

The homepage design needs two forum settings, in Admin → Settings:

- **desktop category page style** → *Boxes with Subcategories* (the card grid)
- **enable welcome banner** → on (already on at discourse.gbif.org)

Theme settings (Admin → Themes → GBIF Forum → Settings):

- `intro_lede`: the line under "Welcome back"
- `show_category_chips`: category chips under the search
- `show_latest`, `latest_count`: latest topics below the categories
- `data_blog_category_slug`, `data_blog_count`, `data_blog_url`: the "From the Data Blog" strip (uses the forum's Data blog category)
- `header_links`: links on the right of the header, as `Label,URL`

## Updating

Commit changes to `main`, then in Admin → Themes → GBIF Forum click **Check for updates** → **Update**. The theme keeps its ID, settings, components and palettes, and members keep their theme choice.

## Fonts

Rubik and Bitter are bundled from [@fontsource](https://fontsource.org) under the SIL Open Font License 1.1.

## Files

- `about.json`: name, assets, colour palettes
- `common/common.scss`: fonts and all styles
- `settings.yml`: theme settings
- `javascripts/discourse/api-initializers/gbif-forum.gjs`: the pill logo, and places the components below
- `javascripts/discourse/components/`: intro lede, category chips, card footers, Latest and Data Blog feed, header links
- `assets/`: logo and font files
