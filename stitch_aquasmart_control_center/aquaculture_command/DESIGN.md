---
name: Aquaculture Command
colors:
  surface: '#f8f9ff'
  surface-dim: '#cbdbf5'
  surface-bright: '#f8f9ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#eff4ff'
  surface-container: '#e5eeff'
  surface-container-high: '#dce9ff'
  surface-container-highest: '#d3e4fe'
  on-surface: '#0b1c30'
  on-surface-variant: '#42474e'
  inverse-surface: '#213145'
  inverse-on-surface: '#eaf1ff'
  outline: '#72777f'
  outline-variant: '#c1c7d0'
  surface-tint: '#2e628e'
  primary: '#003354'
  on-primary: '#ffffff'
  primary-container: '#0b4a75'
  on-primary-container: '#89baeb'
  inverse-primary: '#9acbfd'
  secondary: '#006a6a'
  on-secondary: '#ffffff'
  secondary-container: '#78f6f5'
  on-secondary-container: '#007070'
  tertiary: '#4a2800'
  on-tertiary: '#ffffff'
  tertiary-container: '#6a3b00'
  on-tertiary-container: '#eaa765'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#cfe5ff'
  primary-fixed-dim: '#9acbfd'
  on-primary-fixed: '#001d33'
  on-primary-fixed-variant: '#0b4a75'
  secondary-fixed: '#78f6f5'
  secondary-fixed-dim: '#58d9d9'
  on-secondary-fixed: '#002020'
  on-secondary-fixed-variant: '#004f50'
  tertiary-fixed: '#ffdcbf'
  tertiary-fixed-dim: '#feb875'
  on-tertiary-fixed: '#2d1600'
  on-tertiary-fixed-variant: '#6a3b00'
  background: '#f8f9ff'
  on-background: '#0b1c30'
  surface-variant: '#d3e4fe'
typography:
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
    letterSpacing: -0.01em
  headline-sm:
    fontFamily: Inter
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: 28px
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-sm:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-md:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.05em
  data-display:
    fontFamily: Inter
    fontSize: 36px
    fontWeight: '700'
    lineHeight: 44px
    letterSpacing: -0.03em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 4px
  xs: 8px
  sm: 12px
  md: 16px
  lg: 24px
  xl: 32px
  container-padding: 20px
  card-gap: 16px
---

## Brand & Style

The design system is engineered for the precision of Smart Aquaculture, blending industrial reliability with modern SaaS aesthetics. The brand personality is **Professional, Technical, and Vigilant**. It serves fish farmers and enterprise pond managers who require a high-tech command center that remains legible under varying outdoor light conditions.

The visual style is **Corporate / Modern**, utilizing a "Data-First" philosophy. It borrows the clarity of medical interfaces and the structural efficiency of aerospace dashboards. The UI avoids unnecessary ornamentation, focusing instead on high-contrast data visualization, clear status indicators, and a structured hierarchy that ensures critical alerts are never missed.

## Colors

The palette is anchored in **Deep Oceanic Blue**, symbolizing trust and the aquatic environment. **Teal** is used as a functional secondary color to highlight technological interactions and active states.

- **Primary (Oceanic Blue):** Used for navigation, primary actions, and branding elements.
- **Secondary (Teal):** Used for toggle states, active hardware indicators, and data accents.
- **Semantic Colors:** Green (Optimal), Amber (Observation), and Coral Red (Critical) are reserved strictly for water quality status and system alerts to maintain their communicative power.
- **Neutral Palette:** A range of cool grays (Slate) provides structure without competing with the primary data points.

## Typography

This design system utilizes **Inter** exclusively to ensure maximum legibility for complex numerical data and metrics. 

- **Data-Display:** A specialized role for large metric readings (e.g., pH levels, Temperature). It uses heavy weights and tight tracking to create a "dashboard" feel.
- **Labels:** Uppercase with increased letter spacing for small metadata and hardware tags to distinguish them from interactive body text.
- **Hierarchy:** Maintain high contrast between headlines and body text to allow users to scan pond statuses quickly.

## Layout & Spacing

The system follows an **8px grid** to maintain industrial precision. 

- **Mobile Layout:** Content is arranged in a single-column stack with a 20px horizontal margin.
- **Card-Based Architecture:** All data is encapsulated in cards. Spacing between cards should be a consistent 16px (md) to create a clear visual rhythm.
- **Information Density:** Use compact spacing (8px) within cards to group related metrics (e.g., a sensor name and its current value) while using larger gaps (24px) between distinct sections like "Water Quality" and "Feeding Schedule."

## Elevation & Depth

To maintain a professional, clean aesthetic, depth is communicated through **Tonal Layering** supplemented by **Ambient Shadows**.

- **Level 0 (Background):** The base layer is `#F8FAFC`, providing a clean, non-distracting canvas.
- **Level 1 (Cards):** Primary white surfaces with a soft, diffused shadow (Offset: 0, 4px; Blur: 12px; Opacity: 0.05, Color: Oceanic Blue). This makes cards feel "docked" rather than floating.
- **Level 2 (Interactive/Floating):** Used for active toggles or critical alerts. These use a slightly more pronounced shadow to indicate clickability and urgency.

## Shapes

The design system uses a **Rounded** corner strategy (`0.5rem` or `8px`) for standard containers. This radius is soft enough to feel modern and accessible, yet sharp enough to retain a sense of engineering and precision.

- **Primary Components:** 8px radius for metric cards, input fields, and buttons.
- **Status Indicators:** Small status dots or "live" indicators use a full circle (pill) shape.
- **Progress Bars:** Use a 4px radius for the track and 4px for the fill to maintain a streamlined appearance.

## Components

### Metric Cards
The core of the dashboard. Each card should feature a `label-md` for the sensor type, a `data-display` value, and a small trend sparkline or percentage change indicator. Backgrounds remain white with a thin `1px` border in a light neutral tone.

### Status Toggles
Industrial-style switches using the Secondary Teal for the "on" state. Toggles should be accompanied by clear "Active/Inactive" text labels to prevent ambiguity in critical hardware control (like pumps).

### Progress Bars (Feeders/Oxygen)
A thick horizontal bar with a light gray track. The fill uses the Primary blue for standard levels, switching to Warning Amber when levels fall below 20%.

### Alert List Items
Compact rows with a thick left-accent border color-coded by severity (Success, Warning, Danger). Use `body-sm` for timestamps and `body-md` for the alert description.

### Hardware Icons
Custom, monolinear icons with a 2px stroke width. Icons must be literal—pumps should look like pumps, feeders like feeders—to ensure they are recognizable by users of all technical backgrounds.