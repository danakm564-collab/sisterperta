---
name: "Sister for Perta"
description: "Dark Botanical Observatory — tactile deep forest-emerald, roasted walnut, and champagne-sand Android visual system for Sister for Perta (redesign with deathcure)."
colors:
  botanical-ground: "#0b1613"
  botanical-surface: "#132621"
  botanical-surface-elevated: "#19332c"
  botanical-surface-high: "#214239"
  botanical-chrome: "#14382e"
  botanical-chrome-dark: "#0e2922"
  botanical-status-bar: "#091512"
  botanical-nav-bg: "#0d1d18"
  botanical-walnut: "#4a3324"
  botanical-walnut-dark: "#2b1e16"
  botanical-champagne: "#e0bc8e"
  botanical-champagne-dark: "#c69c6a"
  botanical-ink-on-champagne: "#0b1613"
  botanical-mint: "#5ad096"
  botanical-accent-emerald: "#62cfa0"
  botanical-amber: "#e2965c"
  botanical-crimson: "#e66e72"
  botanical-danger-surface: "#7d2c31"
  botanical-ink-primary: "#f2f0e8"
  botanical-ink-secondary: "#a3bdb3"
  botanical-ink-muted: "#8aa89d"
  botanical-divider: "#223f36"
  botanical-stroke: "#2e5448"
typography:
  headline:
    fontFamily: "Roboto Medium, sans-serif"
    fontSize: "22sp"
    fontWeight: 700
    lineHeight: 1.25
    letterSpacing: "0em"
  section-title:
    fontFamily: "Roboto Medium, sans-serif"
    fontSize: "18sp"
    fontWeight: 500
    lineHeight: 1.3
    letterSpacing: "0em"
  card-title:
    fontFamily: "Roboto Medium, sans-serif"
    fontSize: "16sp"
    fontWeight: 700
    lineHeight: 1.35
    letterSpacing: "0em"
  body:
    fontFamily: "Roboto, sans-serif"
    fontSize: "14sp"
    fontWeight: 400
    lineHeight: 1.45
    letterSpacing: "0em"
  label:
    fontFamily: "Rubik, Roboto, sans-serif"
    fontSize: "11.5sp"
    fontWeight: 400
    lineHeight: 1.25
    letterSpacing: "0.02em"
  credit:
    fontFamily: "Roboto Medium, sans-serif"
    fontSize: "13sp"
    fontWeight: 500
    lineHeight: 1.3
    letterSpacing: "0.06em"
rounded:
  sm: "8dp"
  md: "12dp"
  card: "14dp"
  hero: "16dp"
  sheet: "22dp"
  pill: "26dp"
spacing:
  xs: "4dp"
  sm: "8dp"
  md: "14dp"
  lg: "20dp"
components:
  button-champagne-cta:
    backgroundColor: "{colors.botanical-champagne}"
    textColor: "{colors.botanical-ink-on-champagne}"
    typography: "{typography.card-title}"
    rounded: "{rounded.pill}"
    height: "46dp"
  button-emerald-primary:
    backgroundColor: "{colors.botanical-chrome}"
    textColor: "{colors.botanical-ink-primary}"
    typography: "{typography.body}"
    rounded: "{rounded.pill}"
    height: "44dp"
  card-surface:
    backgroundColor: "{colors.botanical-surface}"
    textColor: "{colors.botanical-ink-primary}"
    rounded: "{rounded.card}"
    padding: "12dp"
  input-botanical:
    backgroundColor: "{colors.botanical-surface}"
    textColor: "{colors.botanical-ink-primary}"
    rounded: "{rounded.hero}"
    padding: "13dp 14dp"
  menu-tile:
    backgroundColor: "{colors.botanical-surface}"
    textColor: "{colors.botanical-ink-primary}"
    rounded: "{rounded.card}"
    padding: "12dp 4dp"
  bottom-nav:
    backgroundColor: "{colors.botanical-nav-bg}"
    textColor: "{colors.botanical-champagne}"
    height: "56dp"
---

# Design System: Sister for Perta

## Overview

**Creative North Star: "The Dark Botanical Observatory"**

Sister for Perta replaces a high-glare bright-blue legacy student portal with a calm, tactile dark botanical system built for daily academic use from morning lectures to late-night study sessions. Rather than defaulting to generic near-black gray with neon accents, every layer is tinted with deep forest obsidian and spruce emerald, balanced by roasted walnut warmth and crisp champagne-sand callouts.

Layout topology, backend bindings, view IDs, and student muscle memory remain intact across all 204 XML layouts. Visual character arrives through tonal dark layering, painterly organic foliage backdrops on authentication and profile headers, a luminous house-and-leaves emblem integrated across every brand surface, and original menu icon symbols re-harmonized into deep emerald, moss, walnut, and ochre medallions.

**Key Characteristics:**
- Deep forest-obsidian grounds instead of neutral `#121212` gray, reducing eye fatigue while establishing unmistakable identity.
- Layered spruce surfaces paired with fine emerald hairlines (`1dp`) for calm card separation without heavy drop shadows.
- Warm champagne sand reserved for primary actions (`Login`, active navigation states, key metadata labels, avatar rings) so focal cues read instantaneously.
- 100% original academic icon symbols preserved in warm botanical ivory inside harmonized dark botanical circular medallions.

## Colors

The palette pairs cool deep-forest spruce surfaces with warm organic earth (walnut and champagne sand) and warm ivory ink for effortless dark-mode legibility.

### Primary
- **Botanical Chrome Emerald** (`botanical-chrome`): ActionBars, primary solid buttons, card headers, and Today indicators on dark surfaces; pairs with warm botanical ivory ink at 11.9:1 contrast.
- **Champagne Sand** (`botanical-champagne`): Primary high-salience CTA pill (`Login`, `Reset`), active BottomNavigation state, switch activation, avatar rings, and student NIM/section accents; paired with deep obsidian ink (`botanical-ink-on-champagne`) at 10.7:1 contrast when used as a button fill.

### Secondary
- **Roasted Walnut** (`botanical-walnut`) & **Deep Espresso** (`botanical-walnut-dark`): Atmospheric diagonal planes on Login/Profile artwork, calendar selected-date fills (`#845534`, 6.1:1 with ivory numbers), and warm icon medallions (`KRS`, `Kuisioner`).
- **Botanical Mint** (`botanical-mint`) & **Luminous Emerald** (`botanical-accent-emerald`): Outlined utility chips (`Kalender Akademik`, `Lihat Semua Jadwal`), presence status indicators, and accent text links (>8:1 contrast on spruce cards).

### Tertiary
- **Warm Terracotta Amber** (`botanical-amber`): Warning badges, `Sakit` attendance pills, and highlight states.
- **Refined Coral Crimson** (`botanical-crimson`) & **Deep Crimson Surface** (`botanical-danger-surface`): Password validation errors, `Alpha` attendance pills, and the Profile Logout action strip.

### Neutral
- **Forest Obsidian Ground** (`botanical-ground`): Full-app window background (`mainPageColor`).
- **Spruce Card Surface** (`botanical-surface`): Primary elevation level for cards, list rows, WeekCalendar container, and Auto Presensi switch bar.
- **Elevated Spruce Surface** (`botanical-surface-elevated`): Alert dialogs, bottom sheets, dropdown menus, and FAB containers.
- **Warm Botanical Ivory** (`botanical-ink-primary`), **Sage Mist** (`botanical-ink-secondary`), and **Muted Moss** (`botanical-ink-muted`): Tinted foreground hierarchy ensuring >= 4.5:1 legibility across all dark containers.
- **Emerald Hairline Divider** (`botanical-divider`) & **Interactive Stroke** (`botanical-stroke`): Subtle structural framing around tiles, inputs, and list dividers.

### Named Rules
**The Tinted-Dark Rule.** Never place pure `#000000` black or neutral `#121212` gray grounds beside the botanical palette; every dark surface carries deep emerald or espresso tint so layers read as one cohesive material world.
**The Champagne Scarcity Rule.** Reserve solid `botanical-champagne` fills for the single primary CTA per form (`Login`, `Reset`) and thin accents (active nav tab, avatar rings, NIM metadata) so attention lands immediately where action is needed.
**The Split-Token Contrast Rule.** Keep dark emerald surface fills (`botanical-chrome`) strictly separate from luminous emerald text accents (`colorBlue` / `botanical-accent-emerald`) so text never lands dark-on-dark across secondary screens.

## Typography

**Display & UI Heading Font:** Roboto Medium (`@font/roboto_medium`, Android system sans fallback)
**Body Font:** Roboto (`@font/roboto`, Android system sans fallback)
**Compact Grid Label Font:** Rubik (`@font/rubik`, Android system sans fallback)

**Character:** Clean, utilitarian Operate-mode legibility anchored by Android-native Roboto paired with geometric Rubik for compact 4-column menu grid captions. All text scales in `sp` to honor system accessibility font scaling.

### Hierarchy
- **Headline** (Bold, `22sp`, `1.25` line-height): About app title (`Sister for Perta`) and primary modal titles.
- **Section Title** (Medium, `18sp`, `1.3` line-height): Dashboard section headers (`Jadwal`, `Jadwal Hari Ini`, `Event Unej Terbaru`, student profile name).
- **Card Title** (Bold/Medium, `16sp`, `1.35` line-height): Student name on Home identity card, dialog headers, primary CTA labels.
- **Body** (Regular, `14sp`, `1.45` line-height): Schedule rows, academic info values, account settings items, form inputs (`15sp` on Login).
- **Label** (Regular/Medium, `11.5sp`–`13sp`, `0.02em`–`0.06em` tracking): 4-column menu tile captions, calendar weekday labels, `SHOW` toggle, and Splash credit (`redesign with deathcure`).

### Named Rules
**The sp-Only Rule.** Keep every readable label and body text sized in `sp` so Android font-size scaling never breaks student readability.

## Layout

Single-column vertical Android scroll topology on phone widths (`360dp`–`430dp`) preserving 100% of original screen architecture:
- Consistent `14dp` horizontal outer screen margin on Home and `20dp` on Login forms.
- Top identity card (`card_top`) anchors Home above a 4-column `RecyclerView` menu grid (`rc_menu`) with `4dp` inter-tile margin.
- Anchored `56dp` `BottomNavigationView` separated from scroll content by a `1dp` top emerald hairline (`bg_nav_bar`).
- Touch targets for primary actions (`button_login` `46dp`, `im_scan` `48dp`, `im_qr_login` `48dp`, bottom nav `56dp`) meet Android ergonomics.

## Elevation & Depth

Tonal layering is the primary depth language, reinforced by subtle `1dp` emerald strokes (`#1f3c33` / `#223f36`) and restrained Android hardware shadows (`3dp`–`6dp` cardElevation with darkened `#66030806` shadow tint). Atmospheric depth on Splash, Login, and Profile Hero comes from sculpted 3D-lit botanical foliage rasters rather than synthetic CSS/XML glass blur.

### Named Rules
**The Tonal-First Elevation Rule.** Distinguish stacked surfaces by stepping from `botanical-ground` -> `botanical-surface` -> `botanical-surface-elevated` with `1dp` hairline borders instead of heavy drop shadows.

## Shapes

Soft, organic curvature reflecting botanical leaves without feeling cartoonish:
- **Hero Identity Cards & Login Inputs:** `16dp` corner radius (`rounded_top_background`, `rounded_buttom_background`, `rounded_background_et`).
- **Standard Cards & Menu Tiles:** `14dp` corner radius (`card_info`, `card_middle`, calendar card, `bg_menu_tile`).
- **Secondary Chips & List Cards:** `10dp`–`12dp` corner radius (`strokebutton_green`, `rounded_background`).
- **Bottom Sheets & Dialogs:** `22dp` top corner radius (`rounded_dialog`, `rounded_sheetdialog_*`).
- **Primary Action Pills:** `26dp` full pill curvature (`rounded_accent`, `rounded_button_blue`).
- **Profile Header Arc:** Gentle full-width convex curve bordered by a subtle champagne hairline (`header_profile.png`).

## Components

### Buttons
- **Shape:** Full pill (`26dp` radius) for primary actions, `10dp` rounded rectangles for inline utility buttons.
- **Primary CTA (`rounded_accent`):** Warm champagne gradient (`#e6c699` -> `#caa16f`) with bold `botanical-ink-on-champagne` text (`46dp` height) on Login and Reset Password.
- **Secondary / Emerald Action (`rounded_button_blue`):** Deep emerald gradient (`#1f5747` -> `#153d32`) with `1dp` `#336f5d` stroke and warm ivory text.
- **Outlined Utility Pill (`strokebutton_green` / `strokebutton_white`):** Translucent tint fill (`10%` alpha) + `1.2dp` stroke for `Kalender Akademik`, `Lihat Semua Jadwal`, and `label_tanggal`.

### Cards / Containers
- **Corner Style:** `14dp` standard (`16dp` hero identity card).
- **Background:** `botanical-surface` (`#132621`) globally via `cardview_light_background`; two-tone emerald-to-espresso gradient on `card_top`.
- **Border:** `1dp` `botanical-divider` (`#223f36`) on flat drawable containers; `3dp`–`6dp` elevation on `CardView`.

### Inputs / Fields
- **Style:** Elevated dark spruce fill (`#e0122721` on Login, `#152b25` on inner screens) with `1.2dp` `botanical-stroke` border, `16dp` radius on Login (`8dp`–`14dp` on forms), warm ivory text, and `botanical-ink-muted` placeholder hints.

### Navigation
- **Bottom Navigation (`bg_nav_bar`):** `56dp` height, `#0d1d18` deep spruce surface with `1dp` `#203e35` top separator; active icon/label in `botanical-champagne` (`#e0bc8e`), inactive in `#749388`.
- **ActionBar / System Bars:** Deep forest emerald ActionBar (`#14382e`), obsidian status bar (`#091512`), dark spruce navigation bar (`#0d1d18`).

### Botanical Menu Medallion Tiles
- 4-column tactile dark spruce tiles (`#11231e` fill, `1dp` `#1f3c33` border, `14dp` radius) housing `42dp` circular dark-botanical medallions (emerald-teal for core academics, moss sage for support/advising, roasted walnut for KRS/questionnaires, warm ochre-bronze for finance/payments) while preserving 100% of the original white icon glyphs in warm ivory (`#f5f2ea`).

## Do's and Don'ts

### Do:
- **Do** keep all `layout/`, `layout-v17/`, and `layout-v21/` variants synchronized whenever styling a screen so Android API 21+ devices receive every visual update.
- **Do** use `@color/botanical_*` semantic tokens for new cards, inputs, dividers, and text rather than raw `#ffffff` or `#000000` hex literals.
- **Do** keep dark-circle calendar selections (`#845534` / `#1e5c49`) paired with warm ivory numbers (`#f2f0e8`) so selected dates always exceed 6:1 contrast.
- **Do** keep the house-and-leaves emblem inside Android's 66% adaptive safe zone on `ic_launcher_foreground.png` across all five mipmap densities.

### Don't:
- **Don't** touch `smali*`, backend endpoints, view `@id/...` contracts, or `AndroidManifest.xml` components during visual updates.
- **Don't** introduce bright white `#ffffffff` cards, dialog fills, or `backgroundTint` overrides that break dark-mode coherence.
- **Don't** leave transparent cutouts inside monochrome dark icons (as originally existed in `ic_more.png`); ensure every icon symbol is opaque warm ivory over its medallion.
