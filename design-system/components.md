# Parifiq Design System — Component Specifications
> Extracted from 18 Flutter UI screens. Flutter source of truth: `lib/core/`.

---

## Table of Contents
1. [Color Palette](#1-color-palette)
2. [Typography](#2-typography)
3. [Spacing & Layout](#3-spacing--layout)
4. [Buttons](#4-buttons)
5. [Cards](#5-cards)
6. [Input Fields & Forms](#6-input-fields--forms)
7. [Badges & Chips](#7-badges--chips)
8. [Lists & List Items](#8-lists--list-items)
9. [Navigation](#9-navigation)
10. [Avatars](#10-avatars)
11. [Overlays & Modals](#11-overlays--modals)
12. [Icons](#12-icons)
13. [Animations & Interactions](#13-animations--interactions)
14. [Accessibility](#14-accessibility)
15. [Dark Mode Mapping](#15-dark-mode-mapping)

---

## 1. Color Palette

### Core Semantic Colors

| Token | Hex | Usage |
|-------|-----|-------|
| `background` | `#F5F6FA` | App scaffold, all screen backgrounds |
| `surface` | `#FFFFFF` | Cards, input fields, bottom nav, modal sheets |
| `primary` | `#000000` | Primary CTA buttons, selected tab, dark cards |
| `primaryText` | `#0F172A` | All headings, body text, default icon color |
| `secondaryText` | `#64748B` | Subtitles, captions, placeholder text, unselected nav |
| `border` | `#E2E8F0` | Card borders, input borders, chip outlines |
| `divider` | `#F1F5F9` | Horizontal rules between list items |

### Accent (Indigo)

| Token | Hex | Usage |
|-------|-----|-------|
| `accent` | `#818CF8` | Links, progress bars (weekly goal), chart max bar, "Add New" label |
| `accentLight` | `#E0E7FF` | Chip background (Coding category), recommendation card bg, subscribers icon bg |
| `accentMid` | `#A5B4FC` | Border tinting at 30% opacity |

### Status Colors

| Token | Hex | Usage |
|-------|-----|-------|
| `live` / `error` | `#EF4444` | LIVE badge, error snackbar, danger button text, live indicator dot |
| `liveLight` | `#FEE2E2` | Danger button background |
| `success` | `#22C55E` | Online indicator dot, revenue share bar, subscribed button state, net earnings text |
| `successLight` | `#DCFCE7` | Subscriber notification pill bg, Languages category card |
| `warning` | `#F59E0B` | Star rating icons, "80% Earnings" badge text, LAST 30 DAYS chip |
| `warningLight` | `#FEF3C7` | Warning badge bg, Math category card |

### One-off Colors

| Hex | Location |
|-----|----------|
| `#DEF0F7` | Login screen logo circle background |
| `#FCE7F3` | Design category card background (pink light) |
| `#EEF2FF` | 1-on-1 Sessions breakdown icon container |
| `#6366F1` | 1-on-1 Sessions breakdown icon color |
| `#FFF7ED` | Resource Sales breakdown icon container |
| `#EA580C` | Resource Sales breakdown icon color |

### Avatar Palette (8 colors, assigned by `name.codeUnit % 8`)

| Index | Name | Hex |
|-------|------|-----|
| 0 | Indigo | `#6366F1` |
| 1 | Violet | `#8B5CF6` |
| 2 | Cyan | `#06B6D4` |
| 3 | Emerald | `#10B981` |
| 4 | Amber | `#F59E0B` |
| 5 | Red | `#EF4444` |
| 6 | Pink | `#EC4899` |
| 7 | Teal | `#14B8A6` |

---

## 2. Typography

**Font family:** Inter (via Google Fonts), fallback `system-ui, sans-serif`

| Style | Size | Weight | Letter Spacing | Color | Usage |
|-------|------|--------|---------------|-------|-------|
| `displayLarge` | 32px | 700 | −0.5px | primaryText | Login "Parifiq" title, countdown timer |
| `displayMedium` | 28px | 700 | −0.3px | primaryText | Discovery hero "Learn from the best, live." |
| `headlineLarge` | 22px | 700 | −0.2px | primaryText | Screen-level titles ("Tutor Studio", "Find your Tutor") |
| `headlineMedium` | 18px | 600 | 0 | primaryText | Section headers, metric values, lesson title |
| `headlineSmall` | 16px | 600 | 0 | primaryText | Sub-section headers ("Browse Categories", role card labels) |
| `titleLarge` | 15px | 600 | 0 | primaryText | Tutor name in rows, card titles, list item primary text |
| `titleMedium` | 14px | 500 | 0 | primaryText | Subject names, OAuth button labels, "View Leaderboard" |
| `bodyLarge` | 16px | 400 | 0 | primaryText | Settings description text |
| `bodyMedium` | 14px | 400 | 0 | primaryText | Chat message content, form field text |
| `bodySmall` | 13px | 400 | 0 | secondaryText | Supporting text under headings, banner descriptions |
| `labelLarge` | 14px | 600 | 0 | primaryText | CTA button text, inline bold labels |
| `labelMedium` | 12px | 500 | 0 | secondaryText | "Book" button, filter chip text, star rating captions |
| `labelSmall` | 11px | 500 | +0.4px | secondaryText | Bottom nav selected label |
| `caption` | 11px | 400 | 0 | secondaryText | Timestamps, viewer counts, date metadata, bottom nav unselected |
| `overline` | 10px | 600 | +1.0px | secondaryText | UPPERCASE section labels ("LIVE TUTORS", "WEEKLY GOAL") |

**Line heights:** 1.2 (display) → 1.25 (headlines) → 1.4 (titles/labels) → 1.5 (body)

---

## 3. Spacing & Layout

### Base Unit: 4px

| Variable | px | Usage |
|----------|-----|-------|
| `xs` / `space-1` | 4px | Tight micro gaps |
| `sm` / `space-2` | 8px | Icon-to-text gap, inline spacing |
| `md` / `space-3` | 12px | Card column gaps, SizedBox between elements |
| `lg` / `space-4` | 16px | Standard section padding, form field gaps |
| `xl` / `space-5` | 20px | **Screen horizontal padding (all screens)** |
| `2xl` / `space-6` | 24px | Section-to-section vertical gap |
| `3xl` / `space-7` | 28px | Gap before Browse Categories, before Become a Tutor banner |
| `4xl` / `space-8` | 32px | Login body top padding |
| `5xl` / `space-9` | 36px | Login gap before form fields |

### Standard Layout Patterns

```
Screen horizontal padding:  fromLTRB(20, ...)  — universal, all 18 screens
Section header top:         fromLTRB(20, 20–28, 20, 12)
Card inner padding:         all(16) for standard, all(20) for hero, all(24) for dark CTA
List item padding:          symmetric(horizontal: 16–20, vertical: 14)
Horizontal scroll padding:  symmetric(horizontal: 20)
```

### Grid System

- **Categories grid:** 2 columns × N rows, `crossAxisSpacing: 12`, `mainAxisSpacing: 12`, `childAspectRatio: 2.2`
- **Role selector:** 2 equal columns, gap `12px`
- **Metric cards:** 2 equal columns, gap `12px`
- **OAuth row:** 2 equal columns, gap `12px`
- **All other layouts:** single-column or horizontal ListView

---

## 4. Buttons

### Primary Button (`AppButton.primary`)
- **Background:** `#000000` (primary)
- **Text:** `#FFFFFF`, 15px, w600
- **Height:** 52px, full-width by default
- **Border radius:** 26px (full pill)
- **Loading state:** `CircularProgressIndicator` 20×20, strokeWidth 2, white
- **Disabled:** `onTap: null` (opacity fades via Flutter InkWell)
- **Examples:** "Get Started", "Start Live Stream", "Withdraw Funds"

### Secondary Button (`AppButton.secondary`)
- **Background:** `#E0E7FF` (accentLight)
- **Text:** `#818CF8` (accent), 15px, w600
- **Height:** 52px
- **Border radius:** 26px

### Outline Button (`AppButton.outline`)
- **Background:** `#FFFFFF`
- **Text:** `#0F172A`, 15px, w600
- **Border:** 1.5px `#E2E8F0`
- **Height:** 52px, full-width
- **Examples:** "Continue with Outlook"

### Ghost Button (`AppButton.ghost`)
- **Background:** transparent
- **Text:** `#0F172A`, 15px, w600

### Danger Button (`AppButton.danger`)
- **Background:** `#FEE2E2` (liveLight)
- **Text:** `#EF4444` (live), 15px, w600
- **Examples:** "End Call", "End Stream" confirmation

### Small Dark Button (`AppSmallButton`, `isDark: true`)
- **Background:** `#000000`
- **Text:** `#FFFFFF`, 13px, w600
- **Padding:** `16h × 8v`
- **Border radius:** 20px (pill)
- **Examples:** "Join" (call list tile)

### Small Light Button (`AppSmallButton`, `isDark: false`)
- **Background:** `#FFFFFF`
- **Text:** `#0F172A`, 13px, w600
- **Border:** 1px `#E2E8F0`
- **Padding:** `16h × 8v`
- **Border radius:** 20px
- **Examples:** "Book" (tutor rows), tips ($5, $10, $25)

### OAuth Button
- **Background:** `#FFFFFF`
- **Border:** 1px `#E2E8F0`, radius 12px
- **Height:** ~48px (padding: `14v`)
- **Icon + label layout:** centered row, gap 8px
- **Icon size:** 20px

---

## 5. Cards

### Standard Card
```
background:    #FFFFFF
border:        1px solid #E2E8F0
border-radius: 14px
padding:       16px
```
Used in: tutor leaderboard rows, metric cards, lesson list items, weekly goal, recommendation card

### Large Card
```
background:    #FFFFFF
border:        1px solid #E2E8F0
border-radius: 16px
padding:       20px
```
Used in: go-live banner, revenue share card

### Dark Hero Card
```
background:    #000000
border-radius: 20px
padding:       20px (countdown) / 24px (payout, "Become a Tutor")
```
Used in: countdown timer, payout card, Become a Tutor CTA

### Trending Lesson Card
```
width:         200px
height:        220px
border:        1px solid #E2E8F0
border-radius: 14px (outer), 13px (inner ClipRRect)
thumbnail-h:   120px  (gradient: avatarColor → #0F172A)
padding-inner: 10h × 8v
```

### Live Tutor Card (Dashboard)
```
width:         150px
height:        180px
border:        1px solid #E2E8F0
border-radius: 14px
thumbnail-h:   100px  (gradient: avatarColor → avatarColor@60%)
padding-inner: 10px all
```

### Streaming Now Card (Find Tutor)
```
width:         160px
height:        140px
border-radius: 12px
fill:          gradient avatarColor → #0F172A
```

---

## 6. Input Fields & Forms

### Text Field
```
background:    #FFFFFF
border:        1px solid #E2E8F0
border-radius: 12px
focus-border:  1.5px solid #000000
error-border:  1px solid #EF4444
padding:       16h × 14v (or 16h × 12v in find-tutor search bar)
hint-color:    #64748B
text-size:     14px
prefix-icon:   18px, color #64748B
```

### Form Layout
- Label above field: `headlineSmall` (16px, w600) for section labels
- Field-to-field gap: `16px`
- Form section gap: `28px`

### Search Bar
```
Same as text field
prefixIcon: Icons.search 20px
hint: "Search subjects, names, or topics"
```

### Password Field
- Suffix: visibility toggle icon (`Icons.visibility_outline` / `Icons.visibility_off_outline`)

---

## 7. Badges & Chips

### LIVE Badge
| State | Padding | Font Size | Appearance |
|-------|---------|-----------|------------|
| Full | `8h × 3v` | 11px | Red pill, "● LIVE 1.2k" |
| Mini | `6h × 2v` | 9px | Same styling, smaller |

```
background:    #EF4444
color:         #FFFFFF
border-radius: 4px
font-weight:   700
letter-spacing: 0.5px
```

### Viewer Count Badge
```
background:    rgba(0,0,0,0.54)
color:         #FFFFFF
border-radius: 12px
padding:       4v × 8h
font-size:     11px, w600
icon:          Icons.remove_red_eye_outlined, 12px
```

### Filter Chip (Selected)
```
background:    #000000
border:        1px solid #000000
text:          #FFFFFF, 12px, w600
icon:          #FFFFFF
border-radius: 20px
padding:       8v × 16h
transition:    150ms ease-in-out
```

### Filter Chip (Unselected)
```
background:    #FFFFFF
border:        1px solid #E2E8F0
text:          #0F172A, 12px, w600
icon:          #64748B
```

### Info Chip (e.g. "80% Earnings", "LAST 30 DAYS")
```
background:    warningLight (#FEF3C7) or accentLight (#E0E7FF)
border-radius: 10–20px
text-color:    warning / accent
font-size:     10px overline or 12px labelMedium
padding:       6v × 10–12h
```

### Subscriber Notification Pill
```
background:    #DCFCE7 (successLight)
icon:          Icons.person_add_outlined, 16px, success
text:          13px, w500, #22C55E
border-radius: 10px
padding:       12px
```

---

## 8. Lists & List Items

### Tutor Leaderboard Row (Find Tutor screen)
```
outer padding:  6v × 20h
card:           standard card (14px radius, 14px inner padding)
rank:           w700, 14px, width=20px
avatar:         44px
name:           titleLarge (15px, w600)
meta:           star (12px) + caption (11px)
action:         Book button (small light, pill-sm radius)
```

### Top Tutor Row (Discovery screen, inside container)
```
padding:        14v × 16h
rank:           "01", "02"... w700, font 12px, width=24px
avatar:         40px
name:           titleLarge (15px)
meta:           star 12px + caption
action:         Book button
divider:        1px, indent 16 / endIndent 16
```

### Call List Tile (Dashboard)
```
outer padding:  4v × 20h
card:           standard
date column:    overline day + headlineMedium date number
body:           titleLarge subject + caption time range
action:         Join (small dark pill)
```

### Breakdown Row (Earnings)
```
padding:        16v × 16h
icon container: 44×44, radius 12px, colored bg
title:          titleLarge
subtitle:       caption
amounts:        right-aligned — titleLarge gross + caption net (success color)
divider:        1px at bottom (except last)
```

### Lesson List Item (Tutor Studio)
```
padding:        8 bottom, 14px inner all
accent bar:     4×40px, radius 2px, color cycles (accent/success/warning)
title:          titleLarge, maxLines 1
subtitle:       caption (Today/Tomorrow + student count)
action:         "Edit" text link (accent color, w600)
```

### Chat Message
```
avatar:         28px
sender:         labelMedium w600 + caption timestamp
content:        bodySmall
row padding:    10px bottom
```

### Settings Tile
```
icon container: 40×40, radius 10px, background #F5F6FA
title:          titleLarge
subtitle:       caption (optional)
trailing:       chevron_right or Switch
```

---

## 9. Navigation

### Student Bottom Navigation
| Tab | Icon | Label |
|-----|------|-------|
| Home | `Icons.home_outlined` / `Icons.home` | Home |
| Browse | `Icons.explore_outlined` / `Icons.explore` | Browse |
| Calls | `Icons.video_call_outlined` / `Icons.video_call` | Calls |
| Settings | `Icons.settings_outlined` / `Icons.settings` | Settings |

### Tutor Bottom Navigation
| Tab | Icon | Label |
|-----|------|-------|
| Studio | `Icons.cast_outlined` / `Icons.cast` | Studio |
| Earnings | `Icons.account_balance_wallet_outlined` | Earnings |
| Settings | `Icons.settings_outlined` | Settings |

### Bottom Nav Specs
```
background:         #FFFFFF
selected color:     #000000
unselected color:   #64748B
elevation:          0
border-top:         1px solid #E2E8F0
label selected:     11px, w600
label unselected:   11px, w400
type:               fixed (all tabs always visible)
```

### Header Patterns
**Screen header (no AppBar):**
```
SafeArea → Padding(fromLTRB(20, 16, 20, 8)) → Row
  - Left: overline label + headlineLarge title (stack)
  - Right: avatar 40px
```

**Discovery header (logo bar):**
```
Row
  - Logo: 32px circle, black bg, school icon
  - "PARIFIQ" text: headlineSmall, letterSpacing 1
  - Spacer
  - Search icon button: 40×40 circle, border
```

---

## 10. Avatars

### Spec
```
shape:       circle (ClipOval)
color:       avatarColorFor(name) — hash first char against 8-color palette
initials:    first letter of each word, max 2 chars, uppercase, white, w700
font-size:   size × 0.36
```

### Sizes
| Name | Size | Used in |
|------|------|---------|
| xs | 20px | Streaming card inline, viewer rows |
| sm | 22px | Trending card tutor row |
| md | 28px | Chat messages |
| lg | 36px | Live lesson action row |
| xl | 40px | Header (all screens), tutor rows |
| 2xl | 44px | Dashboard live tutor card, find-tutor leaderboard |
| 3xl | 72px | Login screen logo |

### Variants
- **With border:** `Border.all(color: Colors.white, width: 2)` — used on gradient backgrounds
- **With online dot:** green circle, size×0.28, white 1.5px border, positioned bottom-right

---

## 11. Overlays & Modals

### Video Overlay Controls
```
Back button:    36×36 circle, rgba(0,0,0,0.54), white icon
Fullscreen btn: 36×36 circle, rgba(0,0,0,0.54), white icon
LIVE badge:     top-left, standard
Viewer badge:   top-left (after LIVE badge)
```

### Bottom Sheet (Subscription Tiers / Create)
```
triggered by:  showModalBottomSheet
shape:         RoundedRectangleBorder(topLeft/topRight 20px)
padding:       16px
handle:        4×40px rounded pill, border color
```

### Confirmation Dialog (End Stream / Sign Out)
```
AlertDialog with custom title, content, and action buttons
Dismiss: text button (secondaryText)
Confirm: text button (danger color)
```

### Snackbar
```
background: error color (#EF4444) or success color (#22C55E)
text:       white
duration:   default Flutter (4s)
position:   bottom
```

---

## 12. Icons

All icons from **Flutter Material Icons** package.

| Category | Icons |
|----------|-------|
| Navigation | `arrow_back_ios_new`, `chevron_right`, `arrow_forward_ios`, `close`, `tune` |
| Actions | `search`, `add`, `send`, `cast`, `share_outlined`, `edit` |
| Media | `play_circle_fill`, `fullscreen`, `videocam_outlined`, `video_call_outlined`, `timer_outlined`, `remove_red_eye_outlined` |
| Social | `favorite_border`, `favorite`, `people_outline`, `person_outline`, `person_add_outlined`, `star` |
| Content | `school`, `description_outlined`, `folder_outlined`, `bookmark_outline` |
| Category | `code`, `functions`, `language`, `brush` |
| Finance | `arrow_upward`, `arrow_downward`, `schedule`, `account_balance_wallet_outlined` |
| Auth | `g_mobiledata`, `mail_outline`, `apple`, `lock_outline`, `help_outline` |
| System | `settings_outlined`, `notifications_none` |
| Status | `check_circle_outline` |

### Icon Sizing Standards
| Size | px | Context |
|------|-----|---------|
| xs | 12px | Star ratings, inline metadata |
| sm | 14px | Filter chip icons, trailing arrows |
| md | 18px | Form prefix icons, CTA button icons |
| lg | 20px | Header action circles (search, settings, back) |
| xl | 22px | AppBar default, breakdown row icons |
| 2xl | 24px | Role card icons |
| 3xl | 26px | Go-Live banner cast icon |
| 4xl | 36px | Login logo |
| hero | 56px | Video player play button |

### Icon Colors
- Default: `#0F172A` (primaryText)
- Secondary/inactive: `#64748B` (secondaryText)
- On dark background: `#FFFFFF`
- Accent context: `#818CF8` (accent)
- Status: `#22C55E` (success), `#EF4444` (live/error), `#F59E0B` (warning)

---

## 13. Animations & Interactions

### Animated Components

| Component | Animation Type | Duration | Properties |
|-----------|---------------|----------|-----------|
| Role card (login) | `AnimatedContainer` | 200ms | background, border color |
| Filter chips | `AnimatedContainer` | 150ms | background, border color, text color |
| Subscribe button | `AnimatedContainer` | 200ms | background (black ↔ green) |
| Like button | `setState` | instant | icon swap + count ±1 |
| Countdown timer | `Timer.periodic(1s)` | — | seconds decrement |
| Stream viewer count | `Timer.periodic(4s)` | — | count increments up to 142 |
| Typing indicator dots | `AnimationController(repeat+reverse)` | 200ms per dot | opacity 0↔1 |
| Progress bars | `AlwaysStoppedAnimation` | static | fill value |

### Focus & Input States
```
Input idle:   border #E2E8F0, 1px
Input focus:  border #000000, 1.5px
Input error:  border #EF4444, 1px
Input filled: background #FFFFFF (always filled: true)
```

### Tap Feedback
- All `GestureDetector` — no ripple, no visual feedback (raw touch)
- All `Material + InkWell` buttons — splash/ripple in primary color
- Standard easing: ease-in-out on all animated properties

### Scroll Behaviors
- Screen-level: `CustomScrollView` with `SliverToBoxAdapter` sections
- Horizontal carousels: `ListView.builder(scrollDirection: Axis.horizontal)`
- Nested grids: `GridView.count(shrinkWrap: true, physics: NeverScrollableScrollPhysics())`
- Safe area: `SafeArea` wraps all screen bodies

### Loading States
- Button: `CircularProgressIndicator` 20×20, strokeWidth 2, white
- Auth: `auth.isLoading` drives button loading state
- Skeleton: `shimmer` package available (integrated but not shown in current screens)

---

## 14. Accessibility

### Contrast Ratios (WCAG 2.1)

| Foreground | Background | Ratio | Level |
|------------|------------|-------|-------|
| `#0F172A` on `#F5F6FA` | app scaffold | **17.1:1** | AAA |
| `#0F172A` on `#FFFFFF` | cards | **19.7:1** | AAA |
| `#FFFFFF` on `#000000` | primary buttons | **21:1** | AAA |
| `#64748B` on `#FFFFFF` | secondary text | **5.9:1** | AA |
| `#64748B` on `#F5F6FA` | captions on bg | **5.4:1** | AA |
| `#FFFFFF` on `#EF4444` | LIVE badge | **4.5:1** | AA |
| `#818CF8` on `#FFFFFF` | accent links | **3.2:1** | AA Large only |
| `#FFFFFF` on `#818CF8` | withdraw button | **3.1:1** | AA Large only ⚠️ |
| `#22C55E` on `#FFFFFF` | success text | **2.8:1** | Fails small text ⚠️ |

**Recommendations:**
- Accent text links: always use ≥16px or bold weight to meet AA Large
- Success net amounts: use w600 weight (currently uses `caption` w400 — consider w500+)
- "Withdraw Funds" button: bold 15px just passes AA large — acceptable

### Touch Targets
- Minimum: 40×40px (icon buttons, back arrows)
- Preferred: 44×44px (most interactive elements)
- Small pill buttons (Book, Join): ~36px height — technically below minimum; acceptable in list context

---

## 15. Dark Mode Mapping

Not currently implemented in the Flutter app. Recommended token overrides:

| Light Token | Dark Value |
|-------------|------------|
| `background` #F5F6FA | `#0F172A` |
| `surface` #FFFFFF | `#1E293B` |
| `primary` #000000 | `#FFFFFF` |
| `primaryText` #0F172A | `#F8FAFC` |
| `secondaryText` #64748B | `#94A3B8` |
| `border` #E2E8F0 | `#334155` |
| `divider` #F1F5F9 | `#1E293B` |
| `cardShadow` 4% black | 30% black |

**Unchanged in dark mode:** accent, live, success, warning (status colors retain their meaning)

**Implementation approach:** `AppColors` should add a static `isDark` toggle or use `Theme.of(context).brightness` to select between light/dark token sets. No structural changes needed — only color token swaps.
