---
name: Kinetic SaaS
colors:
  surface: '#f9f9ff'
  surface-dim: '#d7d9e5'
  surface-bright: '#f9f9ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f1f3fe'
  surface-container: '#ebedf9'
  surface-container-high: '#e6e8f3'
  surface-container-highest: '#e0e2ed'
  on-surface: '#181c23'
  on-surface-variant: '#414754'
  inverse-surface: '#2d3039'
  inverse-on-surface: '#eef0fb'
  outline: '#717786'
  outline-variant: '#c1c6d7'
  surface-tint: '#005bc0'
  primary: '#0059bb'
  on-primary: '#ffffff'
  primary-container: '#0070ea'
  on-primary-container: '#fefcff'
  inverse-primary: '#adc7ff'
  secondary: '#006c4f'
  on-secondary: '#ffffff'
  secondary-container: '#67fcc6'
  on-secondary-container: '#007354'
  tertiary: '#9e3d00'
  on-tertiary: '#ffffff'
  tertiary-container: '#c64f00'
  on-tertiary-container: '#fffbff'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#d8e2ff'
  primary-fixed-dim: '#adc7ff'
  on-primary-fixed: '#001a41'
  on-primary-fixed-variant: '#004493'
  secondary-fixed: '#67fcc6'
  secondary-fixed-dim: '#44dfab'
  on-secondary-fixed: '#002116'
  on-secondary-fixed-variant: '#00513a'
  tertiary-fixed: '#ffdbcc'
  tertiary-fixed-dim: '#ffb695'
  on-tertiary-fixed: '#351000'
  on-tertiary-fixed-variant: '#7c2e00'
  background: '#f9f9ff'
  on-background: '#181c23'
  surface-variant: '#e0e2ed'
typography:
  display-lg:
    fontFamily: Inter
    fontSize: 48px
    fontWeight: '800'
    lineHeight: '1.1'
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '700'
    lineHeight: '1.2'
    letterSpacing: -0.01em
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '700'
    lineHeight: '1.2'
  headline-md:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: '1.3'
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: '1.6'
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: '1.5'
  label-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '600'
    lineHeight: '1.4'
    letterSpacing: 0.01em
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '500'
    lineHeight: '1.4'
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 8px
  container-margin: 24px
  gutter: 16px
  section-padding: 64px
  card-padding: 24px
---

## Brand & Style

The design system is engineered to transform a standard productivity tool into an energetic, high-performance workspace. It targets professional power users who demand speed and precision without sacrificing visual delight. 

The aesthetic is **Modern SaaS with Glassmorphic accents**, characterized by a sophisticated play of light and depth. It balances institutional reliability with a "forward-leaning" tech feel. Key characteristics include:
- **Depth through Layering:** Surfaces use semi-transparency and background blurs to maintain context.
- **Micro-Interactions:** Every interaction feels reactive and tactile, providing immediate visual feedback.
- **Dynamic Energy:** Subtle gradients and vibrant accent colors prevent the interface from feeling static or "dry."

## Colors

The palette is anchored by the **Institutional Blue**, providing a foundation of trust and authority. This is punctuated by a **Vibrant Accent Blue** (#007bff) used for primary actions and "active" states to drive energy. 

**Soft Teal** (#20c997) serves as the primary success and interaction color, offering a refreshing contrast that signals positive movement. Gradients should be used sparingly—primarily on hero actions or progress indicators—blending the Vibrant Blue into a slightly deeper hue to create a sense of forward motion. Backgrounds are kept clean with a cool neutral base to let the glass effects and vibrant accents stand out.

## Typography

This design system leverages the full range of **Inter** to create a rigorous information hierarchy. High-contrast weights are essential: 
- Use **Bold (700) and ExtraBold (800)** for headlines to create a "punchy" and authoritative look.
- Use **SemiBold (600)** for interactive labels and buttons to ensure clarity at a glance.
- Use **Regular (400)** for body copy to maintain high readability during long-form tasks.

Tight letter-spacing is applied to larger display sizes to create a modern, "compact" tech aesthetic. Mobile sizes are adjusted to ensure headlines remain legible without overwhelming the smaller viewport.

## Layout & Spacing

The layout follows a **fluid 12-column grid** on desktop, transitioning to 8 columns on tablet and 4 columns on mobile. We utilize an **8px base unit** to ensure mathematical harmony across all components.

- **Margins:** 24px safe areas on mobile, expanding to 48px or fluid gutters on large desktops.
- **Rhythm:** Generous vertical white space (64px+) between major sections to emphasize the "minimalist" aspect of the SaaS aesthetic, while internal component spacing remains tight (8px/16px) for high density and productivity.

## Elevation & Depth

Depth is the core differentiator of this design system. It uses a three-tier elevation model:

1.  **Base Layer:** The neutral background (0dp).
2.  **Floating Glass Surfaces:** Cards and navigation bars use a semi-transparent white fill (70% opacity) with a `20px` background blur. This creates a "frosted" effect that allows background colors to bleed through subtly.
3.  **Active Elevation:** On hover, interactive elements (like cards) utilize a "Lift" state. This is achieved by increasing the shadow spread and reducing the Y-offset, paired with a subtle scale-up (1.02x). 

Shadows are soft and tinted with the primary blue hue (e.g., `rgba(0, 123, 255, 0.08)`) rather than pure black, ensuring the UI feels vibrant and integrated.

## Shapes

The system uses a **Rounded (8px base)** corner language. This specific radius strikes a balance between the friendliness of a consumer app and the precision of a professional tool.

- **Standard Elements:** Buttons, inputs, and small chips use `rounded (0.5rem / 8px)`.
- **Large Containers:** Dashboard cards and modals use `rounded-lg (1rem / 16px)` to feel more structural.
- **Icons:** Should follow a similar path-rounding to match the UI elements.

## Components

### Buttons
- **Primary:** Solid Vibrant Blue with a subtle bottom-heavy shadow. On hover, apply a light gradient shift and a slight lift.
- **Secondary:** Transparent with a 1px border of the Primary Blue.
- **Tertiary/Ghost:** No border; becomes a light glass surface on hover.

### Cards
- Use the **Glassmorphism** style: 1px white border (30% opacity) to catch the light, background-blur, and soft blue-tinted shadows.
- **Interaction:** On hover, the border opacity increases and the card "lifts" via shadow expansion.

### Input Fields
- Subtle grey borders that transition to Vibrant Blue on focus.
- A "Soft Teal" checkmark appears for successful validation, providing immediate positive feedback.

### Chips & Badges
- Used for status and filtering. Use high-saturation background tints (10% opacity) with high-contrast text for maximum legibility.

### Micro-interactions
- Use `200ms ease-out` for all transitions.
- Buttons should have a "pressed" state (0.98x scale) to feel tactile and responsive.