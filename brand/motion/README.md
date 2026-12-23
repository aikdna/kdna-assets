# AIKDNA Brand Cube Motion Kit

Canonical, zero-dependency implementation of the **5-Act Particle → Wave → 3D Cube → Spin → Logo** brand choreography, aligned 1:1 with the official master mark geometry (`viewBox="170 165 665 665"`) and color tokens in [`../README.md`](../README.md).

> **Trademark Boundary**: While code utilities may be reused in official AIKDNA properties and permitted references, the **KDNA** and **AIKDNA** names and visual marks remain **Trademark Reserved (All Rights Reserved)** as documented in [`../README.md`](../README.md).

---

## 1. Choreography Timeline (`12.82s` Full Loop · `3.99s` Cold Launch)

| Act | Loop Clock | Motion |
| :--- | :--- | :--- |
| **Act 1 · Plane** | `0.00s – 1.44s` | `486` particles (`27 × 18`) gather from scatter into a 3D perspective plane |
| **Act 2 · Wave** | `1.44s – 2.72s` | Traveling diagonal 3D harmonic wave ripples across the plane |
| **Act 3 · Fold Cube** | `2.52s – 3.56s` | 6 contiguous `9 × 9` tiles origami-fold into a crisp 3D cube with depth shading |
| **Act 4 · 3D Spin** | `3.56s – 5.00s` | Continuous dual-axis 3D cube rotation with whisper-thin structural edge threads |
| **Act 5 · Logo Morph** | `5.00s – 6.32s` | Spinning cube swirls inward onto the 3 rods & orange core, handing off to vector mark |
| **Act 6 · Living Mark** | `6.32s – 10.92s` | Official `4.60s` core-ring breathing and radial rod glide, followed by `1.35s` hold + `0.55s` soft fade |

---

## 2. Web / Canvas 2D Usage (`aikdna-brand-cube-motion.mjs`)

Zero dependencies; works directly in browsers, React/Vue/Next/Astro, Electron, and HTML slide decks:

```html
<canvas id="aikdna-hero" style="width: 360px; height: 360px;"></canvas>
<script type="module">
  import { mountBrandCubeCanvas } from './aikdna-brand-cube-motion.mjs';

  const anim = mountBrandCubeCanvas(document.getElementById('aikdna-hero'), {
    theme: 'dark',            // 'dark' (#f1f2f4 / #ff9a61) or 'light' (#17191c / #dc6628)
    background: 'transparent',
    mode: 'loop',             // 'loop' or 'cold-launch'
  });
</script>
```

Open [`index.html`](./index.html) locally in any modern browser to preview Dark, Light, and Transparent modes, scrub any timestamp, or export a 4K transparent PNG keyframe.

---

## 3. Rendering 4K 60fps Transparent Video on macOS (`render-4k-alpha.swift`)

Standard `.mp4` (H.264) containers do not support an alpha channel. For true 4K transparent overlays in Final Cut Pro, Premiere Pro, DaVinci Resolve, Keynote, Safari, and Jianying, render `.mov` with **HEVC with Alpha** (`hevc-alpha`) or **Apple ProRes 4444** (`prores4444`):

```bash
swiftc -O render-4k-alpha.swift -o /tmp/aikdna-brand-render

# 4K 60fps transparent MOV (light graphics for dark backdrops, HEVC with Alpha)
/tmp/aikdna-brand-render --format hevc-alpha --theme dark --width 3840 --height 2160 --fps 60 \
  --out ./AIKDNA-Brand-Cube-4K-Alpha-DarkBg.mov

# 4K 60fps transparent MOV (dark ink for light backdrops, HEVC with Alpha)
/tmp/aikdna-brand-render --format hevc-alpha --theme light --width 3840 --height 2160 --fps 60 \
  --out ./AIKDNA-Brand-Cube-4K-Alpha-LightBg.mov

# 4K 60fps broadcast-master transparent MOV (Apple ProRes 4444)
/tmp/aikdna-brand-render --format prores4444 --theme dark --width 3840 --height 2160 --fps 60 \
  --out ./AIKDNA-Brand-Cube-4K-Alpha-ProRes4444-DarkBg.mov

# 4K 60fps solid-backdrop H.264 MP4 preview (for chat/social platforms without alpha support)
/tmp/aikdna-brand-render --format mp4 --theme dark --width 3840 --height 2160 --fps 60 \
  --out ./AIKDNA-Brand-Cube-4K-Dark-Preview.mp4
```
