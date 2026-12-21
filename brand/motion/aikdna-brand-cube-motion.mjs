/**
 * AIKDNA Official 5-Act Particle -> Wave -> 3D Cube -> Spin -> Logo Brand Motion
 *
 * Zero-dependency ES Module matching the canonical optical mark geometry
 * (`viewBox="170 165 665 665"`) and native iOS / Android implementations.
 *
 * Notice: The AIKDNA / KDNA names and visual marks are Trademark Reserved
 * (All Rights Reserved). See `../README.md` for permitted brand usage.
 */

export const AIKDNA_BRAND_GEOMETRY = Object.freeze({
  viewBox: Object.freeze({ x: 170, y: 165, width: 665, height: 665 }),
  center: Object.freeze({ x: 330, y: 520 }),
  ringRadius: 62,
  ringStroke: 26,
  rodStroke: 70,
  rods: Object.freeze([
    Object.freeze({ startX: 280.31332, startY: 362.65886, endX: 240, endY: 235, inset: 165 }),
    Object.freeze({ startX: 473.78780, startY: 427.44694, endX: 765, endY: 240, inset: 171 }),
    Object.freeze({ startX: 477.57547, startY: 606.38564, endX: 740, endY: 760, inset: 171 }),
  ]),
});

export const AIKDNA_BRAND_TOKENS = Object.freeze({
  light: Object.freeze({
    rod: '#17191c',
    ring: '#dc6628',
    canvas: '#ffffff',
  }),
  dark: Object.freeze({
    rod: '#f1f2f4',
    ring: '#ff9a61',
    canvas: '#17191c',
  }),
});

export const AIKDNA_CUBE_MOTION_TIMELINE = Object.freeze({
  waveStart: 1.44,
  waveDuration: 1.28,
  waveEnd: 2.72,
  cubeFormStart: 2.52,
  cubeFormDuration: 1.04,
  cubeFormEnd: 3.56,
  cubeSpinDuration: 1.44,
  cubeSpinEnd: 5.00,
  logoMorphDuration: 1.32,
  formationEnd: 6.32,
  brandMotionDuration: 4.60,
  motionEnd: 10.92,
  stillEnd: 12.27,
  loopDuration: 12.82,
  coldLaunchSpeedScale: 1.72,
  coldLaunchHold: 0.32,
  coldLaunchTotalDuration: 6.32 / 1.72 + 0.32,
});

const MARK_WIDTH = 0.51;
const CUBE_HALF = 0.195;
const CAMERA_Z = 2.60;

const CUBE_CORNERS = Object.freeze([
  [-CUBE_HALF, -CUBE_HALF, -CUBE_HALF],
  [ CUBE_HALF, -CUBE_HALF, -CUBE_HALF],
  [ CUBE_HALF,  CUBE_HALF, -CUBE_HALF],
  [-CUBE_HALF,  CUBE_HALF, -CUBE_HALF],
  [-CUBE_HALF, -CUBE_HALF,  CUBE_HALF],
  [ CUBE_HALF, -CUBE_HALF,  CUBE_HALF],
  [ CUBE_HALF,  CUBE_HALF,  CUBE_HALF],
  [-CUBE_HALF,  CUBE_HALF,  CUBE_HALF],
]);

const CUBE_EDGES = Object.freeze([
  [0, 1], [1, 2], [2, 3], [3, 0],
  [4, 5], [5, 6], [6, 7], [7, 4],
  [0, 4], [1, 5], [2, 6], [3, 7],
]);

function clamp01(v) {
  return v <= 0 ? 0 : v >= 1 ? 1 : v;
}

function smoothstep(start, end, value) {
  if (end <= start) return value >= end ? 1 : 0;
  const f = clamp01((value - start) / (end - start));
  return f * f * (3 - 2 * f);
}

function smootherstep(start, end, value) {
  if (end <= start) return value >= end ? 1 : 0;
  const f = clamp01((value - start) / (end - start));
  return f * f * f * (f * (f * 6 - 15) + 10);
}

function detNoise(index, salt) {
  const v = Math.sin((index + salt) * 12.9898) * 43758.5453;
  return v - Math.floor(v);
}

function parseHexRGB(hex) {
  const clean = String(hex).replace(/^#/, '');
  const full = clean.length === 3
    ? clean.split('').map((c) => c + c).join('')
    : clean;
  const n = parseInt(full, 16);
  return [(n >> 16) & 255, (n >> 8) & 255, n & 255];
}

function markPoint(x, y) {
  const vb = AIKDNA_BRAND_GEOMETRY.viewBox;
  const scale = MARK_WIDTH / vb.width;
  const midX = vb.x + vb.width * 0.5;
  const midY = vb.y + vb.height * 0.5;
  return { x: (x - midX) * scale, y: (y - midY) * scale };
}

const NUCLEUS = markPoint(AIKDNA_BRAND_GEOMETRY.center.x, AIKDNA_BRAND_GEOMETRY.center.y);

function makeLogoTargets() {
  const targets = [];
  for (const rod of AIKDNA_BRAND_GEOMETRY.rods) {
    const dx = rod.endX - rod.startX;
    const dy = rod.endY - rod.startY;
    const length = Math.hypot(dx, dy);
    const count = Math.max(1, Math.floor(length / 4.2));
    for (let i = 0; i < count; i++) {
      const progress = (i + 0.5) / count;
      const spread = (detNoise(i, 89) - 0.5) * AIKDNA_BRAND_GEOMETRY.rodStroke * 0.72;
      const pt = markPoint(
        rod.startX + dx * progress - (dy * spread) / length,
        rod.startY + dy * progress + (dx * spread) / length
      );
      targets.push({ x: pt.x, y: pt.y, isRing: false });
    }
  }
  for (let i = 0; i < 72; i++) {
    const angle = i * ((2 * Math.PI) / 72);
    const spread = (detNoise(i, 47) - 0.5) * AIKDNA_BRAND_GEOMETRY.ringStroke * 0.76;
    const radius = AIKDNA_BRAND_GEOMETRY.ringRadius + spread;
    const pt = markPoint(
      AIKDNA_BRAND_GEOMETRY.center.x + radius * Math.cos(angle),
      AIKDNA_BRAND_GEOMETRY.center.y + radius * Math.sin(angle)
    );
    targets.push({ x: pt.x, y: pt.y, isRing: true });
  }
  return targets;
}

/**
 * Generates the deterministic 27 x 18 = 486 particle field partitioned into
 * 6 contiguous 9x9 tiles that origami-fold onto the 6 faces of the 3D cube.
 */
export function createBrandCubeParticles() {
  const targets = makeLogoTargets();
  const cols = 27;
  const rows = 18;
  const count = cols * rows;
  const h = CUBE_HALF;
  const particles = new Array(count);

  for (let index = 0; index < count; index++) {
    const col = index % cols;
    const row = Math.floor(index / cols);
    const nx = col / (cols - 1) - 0.5;
    const ny = row / (rows - 1) - 0.5;

    const jitterX = 0.006 * (detNoise(index, 5) - 0.5);
    const jitterY = 0.006 * (detNoise(index, 8) - 0.5);
    const planeX = 0.72 * nx + 0.09 * ny + jitterX;
    const planeY = 0.48 * ny - 0.10 * nx + jitterY;
    const planeZ = 0.28 * ny - 0.06 * nx;

    const tileX = Math.floor(col / 9);
    const tileY = Math.floor(row / 9);
    const faceIndex = tileY * 3 + tileX;
    const localC = col % 9;
    const localR = row % 9;
    const u = (localC / 8) * 2 - 1;
    const v = (localR / 8) * 2 - 1;
    const isCubeEdge = localC === 0 || localC === 8 || localR === 0 || localR === 8;

    let cubeX, cubeY, cubeZ;
    switch (faceIndex) {
      case 0:  cubeX =  u * h; cubeY =  v * h; cubeZ =  h; break;
      case 1:  cubeX =  h;     cubeY =  v * h; cubeZ = -u * h; break;
      case 2:  cubeX = -u * h; cubeY =  v * h; cubeZ = -h; break;
      case 3:  cubeX = -h;     cubeY =  v * h; cubeZ =  u * h; break;
      case 4:  cubeX =  u * h; cubeY = -h;     cubeZ =  v * h; break;
      default: cubeX =  u * h; cubeY =  h;     cubeZ = -v * h; break;
    }

    const variation = detNoise(index, 19);
    const seed = index * 137;
    const originX = 1.02 * (detNoise(seed, 13) - 0.5);
    const originY = 1.02 * (detNoise(seed, 43) - 0.5);
    const originZ = 0.55 * (detNoise(seed, 71) - 0.5);
    const bearing = 2 * Math.PI * detNoise(seed, 67);
    const speed = 0.14 + 0.18 * detNoise(seed, 97);
    const offset = Math.hypot(planeX - NUCLEUS.x, planeY - NUCLEUS.y);
    const edgeFade = 1 - 0.24 * smoothstep(0.38, 0.52, Math.max(Math.abs(nx), Math.abs(ny)));
    const destination = (157 * index + 39) % count;

    particles[index] = {
      planeX, planeY, planeZ,
      cubeX, cubeY, cubeZ,
      faceIndex,
      isCubeEdge,
      originX, originY, originZ,
      velX: speed * Math.cos(bearing),
      velY: speed * Math.sin(bearing),
      delay: 0.04 + 0.58 * Math.pow(detNoise(seed, 31), 0.75),
      alignAt: 0.52 + 0.22 * detNoise(seed, 101),
      settleAt: 1.08 + 0.30 * detNoise(seed, 127),
      wavePhase: 6.2 * (0.72 * nx + 0.84 * ny),
      turn: 1.85 - 0.85 * Math.min(1, offset / 0.66),
      variation,
      opacity: edgeFade * (0.36 + 0.44 * detNoise(index, 53)),
      target: destination < targets.length ? targets[destination] : null,
    };
  }
  return particles;
}

const DEFAULT_PARTICLES = createBrandCubeParticles();

function rotate3D(x, y, z, cosX, sinX, cosY, sinY, cosZ, sinZ) {
  const x1 = x * cosY + z * sinY;
  const z1 = -x * sinY + z * cosY;
  const y2 = y * cosX - z1 * sinX;
  const z2 = y * sinX + z1 * cosX;
  return {
    x: x1 * cosZ - y2 * sinZ,
    y: x1 * sinZ + y2 * cosZ,
    z: z2,
  };
}

/**
 * Draws the official KDNA vector mark with its 4.6s living core/rods motion.
 */
export function drawBrandMark(ctx, frame, elapsedSec, rodRGB, ringRGB, alpha = 1) {
  if (alpha <= 0.004) return;
  const elapsedMs = Math.max(0, Math.min(AIKDNA_CUBE_MOTION_TIMELINE.brandMotionDuration, elapsedSec)) * 1000;
  const scattered = elapsedMs > 0
    ? smoothstep(120, 620, elapsedMs) * (1 - smoothstep(3300, 4020, elapsedMs))
    : 0;
  const shift = elapsedMs > 0
    ? (60 * smoothstep(380, 1460, elapsedMs)
      - 102 * smoothstep(1460, 2800, elapsedMs)
      + 42 * smoothstep(2800, 3780, elapsedMs))
    : 0;

  const vb = AIKDNA_BRAND_GEOMETRY.viewBox;
  const scale = Math.min(frame.width, frame.height) / vb.width;
  const ox = frame.x + (frame.width - vb.width * scale) * 0.5;
  const oy = frame.y + (frame.height - vb.height * scale) * 0.5;
  const px = (x) => ox + (x - vb.x) * scale;
  const py = (y) => oy + (y - vb.y) * scale;

  const cx = AIKDNA_BRAND_GEOMETRY.center.x + shift;
  const cy = AIKDNA_BRAND_GEOMETRY.center.y;

  ctx.save();
  ctx.lineCap = 'round';
  ctx.lineJoin = 'round';
  ctx.lineWidth = AIKDNA_BRAND_GEOMETRY.rodStroke * scale;
  ctx.strokeStyle = `rgba(${rodRGB[0]},${rodRGB[1]},${rodRGB[2]},${alpha.toFixed(4)})`;
  ctx.beginPath();
  for (const rod of AIKDNA_BRAND_GEOMETRY.rods) {
    let sx = rod.startX;
    let sy = rod.startY;
    if (Math.abs(shift) > 0.0001) {
      const dx = rod.endX - cx;
      const dy = rod.endY - cy;
      const len = Math.max(1, Math.hypot(dx, dy));
      sx = cx + (dx * rod.inset) / len;
      sy = cy + (dy * rod.inset) / len;
    }
    ctx.moveTo(px(sx), py(sy));
    ctx.lineTo(px(rod.endX), py(rod.endY));
  }
  ctx.stroke();

  const ringOpacity = (1 - scattered) * alpha;
  if (ringOpacity > 0.004) {
    ctx.lineWidth = AIKDNA_BRAND_GEOMETRY.ringStroke * scale;
    ctx.strokeStyle = `rgba(${ringRGB[0]},${ringRGB[1]},${ringRGB[2]},${ringOpacity.toFixed(4)})`;
    ctx.beginPath();
    ctx.arc(px(cx), py(cy), AIKDNA_BRAND_GEOMETRY.ringRadius * scale, 0, Math.PI * 2);
    ctx.stroke();
  }

  if (scattered > 0.004) {
    const phase = (elapsedMs * 2 * Math.PI) / 2300;
    const sizeScale = 0.74 + 0.26 * scattered;
    const dotAlpha = scattered * alpha;
    ctx.fillStyle = `rgba(${ringRGB[0]},${ringRGB[1]},${ringRGB[2]},${dotAlpha.toFixed(4)})`;
    for (let i = 0; i < 12; i++) {
      const angle = i * (Math.PI / 6);
      const r = (7.5 + 2.7 * Math.cos(angle - phase)) * sizeScale * scale;
      const dx = px(cx + AIKDNA_BRAND_GEOMETRY.ringRadius * Math.cos(angle));
      const dy = py(cy + AIKDNA_BRAND_GEOMETRY.ringRadius * Math.sin(angle));
      ctx.beginPath();
      ctx.arc(dx, dy, r, 0, Math.PI * 2);
      ctx.fill();
    }
  }
  ctx.restore();
}

/**
 * Renders one deterministic frame of the 5-act brand cube choreography onto any Canvas 2D context.
 *
 * @param {CanvasRenderingContext2D} ctx
 * @param {number} width  Canvas width in logical pixels
 * @param {number} height Canvas height in logical pixels
 * @param {number} timeSec Animation clock in seconds (0..12.82 for full loop)
 * @param {object} [options]
 * @param {'dark'|'light'} [options.theme='dark']
 * @param {string} [options.background='transparent'] CSS color or 'transparent'
 * @param {string} [options.rodColor] Optional hex override for particles & rods
 * @param {string} [options.ringColor] Optional hex override for core orange ring
 * @param {number} [options.artworkScale=1] Multiplier on min(width, height)
 * @param {boolean} [options.fadeOut=true] Soft fade-out at end of loop
 * @param {Array} [options.particles] Custom particle list
 */
export function drawBrandCubeFrame(ctx, width, height, timeSec, options = {}) {
  const {
    theme = 'dark',
    background = 'transparent',
    rodColor,
    ringColor,
    artworkScale = 1,
    fadeOut = true,
    particles = DEFAULT_PARTICLES,
  } = options;

  const palette = AIKDNA_BRAND_TOKENS[theme] || AIKDNA_BRAND_TOKENS.dark;
  const rodRGB = parseHexRGB(rodColor || palette.rod);
  const ringRGB = parseHexRGB(ringColor || palette.ring);

  ctx.clearRect(0, 0, width, height);
  if (background && background !== 'transparent') {
    ctx.fillStyle = background;
    ctx.fillRect(0, 0, width, height);
  }

  const side = Math.min(width, height) * artworkScale;
  if (side <= 1) return;
  const cx = width * 0.5;
  const cy = height * 0.5;
  const T = AIKDNA_CUBE_MOTION_TIMELINE;
  const morphTime = timeSec - T.cubeSpinEnd;

  if (timeSec > 0.04 && timeSec < T.formationEnd) {
    const waveTime = timeSec - T.waveStart;
    const wave = smoothstep(0, 0.24, waveTime) * (1 - smoothstep(0.84, T.waveDuration, waveTime));
    const waveOffset = waveTime * 7.6;

    const cubeGlobal = smootherstep(T.cubeFormStart, T.cubeSpinEnd + 0.55, timeSec);
    const spin = smootherstep(T.cubeFormEnd - 0.18, T.cubeSpinEnd + 0.45, timeSec);
    const rotY = -0.56 + 0.22 * cubeGlobal + 3.55 * spin;
    const rotX = 0.44 + 0.22 * Math.sin(spin * Math.PI) - 0.08 * spin;
    const rotZ = 0.16 * Math.sin(spin * Math.PI);

    const cosX = Math.cos(rotX), sinX = Math.sin(rotX);
    const cosY = Math.cos(rotY), sinY = Math.sin(rotY);
    const cosZ = Math.cos(rotZ), sinZ = Math.sin(rotZ);

    const cubePresence = smoothstep(T.cubeFormStart + 0.55, T.cubeFormEnd + 0.08, timeSec)
      * (1 - smoothstep(T.cubeSpinEnd - 0.06, T.cubeSpinEnd + 0.36, timeSec));

    if (cubePresence > 0.01) {
      const projected = CUBE_CORNERS.map((c) => {
        const r = rotate3D(c[0], c[1], c[2], cosX, sinX, cosY, sinY, cosZ, sinZ);
        const s = CAMERA_Z / (CAMERA_Z - r.z);
        return { x: cx + r.x * s * side, y: cy + r.y * s * side, z: r.z };
      });
      ctx.save();
      ctx.lineCap = 'round';
      ctx.lineWidth = Math.max(0.85, side * 0.0021);
      for (const [a, b] of CUBE_EDGES) {
        const zMid = (projected[a].z + projected[b].z) * 0.5;
        const depthShade = Math.max(0.22, Math.min(1, (zMid + 0.32) / 0.64));
        const lineAlpha = clamp01(cubePresence * 0.17 * depthShade);
        if (lineAlpha > 0.008) {
          ctx.strokeStyle = `rgba(${rodRGB[0]},${rodRGB[1]},${rodRGB[2]},${lineAlpha.toFixed(4)})`;
          ctx.beginPath();
          ctx.moveTo(projected[a].x, projected[a].y);
          ctx.lineTo(projected[b].x, projected[b].y);
          ctx.stroke();
        }
      }
      ctx.restore();
    }

    const logoSwirl = smoothstep(0, T.logoMorphDuration, morphTime);
    const minRadius = Math.max(0.55, side * 0.0020);
    const visible = [];

    for (let i = 0; i < particles.length; i++) {
      const p = particles[i];
      const appear = smoothstep(p.delay, p.delay + 0.28, timeSec);
      if (appear <= 0.01) continue;

      let x, y, z;
      if (timeSec < p.settleAt) {
        const elapsed = Math.max(0, timeSec - p.delay);
        const dx = p.originX + p.velX * elapsed;
        const dy = p.originY + p.velY * elapsed;
        const align = smoothstep(p.alignAt, p.settleAt, timeSec);
        x = dx + (p.planeX - dx) * align;
        y = dy + (p.planeY - dy) * align;
        z = p.originZ + (p.planeZ - p.originZ) * align;
      } else {
        x = p.planeX;
        y = p.planeY;
        z = p.planeZ;
      }

      const crest = Math.sin(p.wavePhase - waveOffset);
      if (wave > 0.001) {
        const ripple = Math.sin(2 * (p.wavePhase - waveOffset) - 0.55);
        const lift = wave * (0.068 * crest + 0.014 * ripple);
        x += lift * 0.18;
        y -= lift;
        z += lift * 0.72;
      }

      const faceDelay = p.faceIndex * 0.042 + p.variation * 0.055;
      const fold = smootherstep(T.cubeFormStart + faceDelay, T.cubeFormEnd + faceDelay * 0.35, timeSec);
      if (fold > 0.001) {
        const r = rotate3D(p.cubeX, p.cubeY, p.cubeZ, cosX, sinX, cosY, sinY, cosZ, sinZ);
        const arc = Math.sin(fold * Math.PI) * 0.045;
        x += (r.x - x) * fold;
        y += (r.y - y) * fold;
        z += (r.z + arc - z) * fold;
      }

      const pScale = CAMERA_Z / (CAMERA_Z - z);
      let projX = x * pScale;
      let projY = y * pScale;
      const depthNorm = clamp01((z + 0.34) / 0.68);

      const cubeHighlight = fold * (1 - logoSwirl);
      const edgeRadiusBoost = p.isCubeEdge ? 1 + 0.24 * cubeHighlight : 1 - 0.14 * cubeHighlight;
      const edgeAlphaBoost = p.isCubeEdge ? 1 + 0.52 * cubeHighlight : 1 - 0.22 * cubeHighlight;
      const depthAlpha = (1 - cubeHighlight) + cubeHighlight * (0.28 + 0.72 * depthNorm);
      const depthRadius = (1 - cubeHighlight) + cubeHighlight * (0.78 + 0.36 * depthNorm);

      let radius = Math.max(minRadius, (0.00175 + 0.00135 * p.variation) * side);
      radius *= (0.72 + 0.28 * appear) * (1 + 0.20 * wave * crest) * edgeRadiusBoost * depthRadius;

      let alpha = p.opacity * appear * (1 + 0.26 * wave * crest) * edgeAlphaBoost * depthAlpha;
      let warmth = 0;

      if (logoSwirl > 0.001) {
        const swirlAngle = (1 - logoSwirl) * logoSwirl * p.turn * 1.15;
        const cosS = Math.cos(swirlAngle);
        const sinS = Math.sin(swirlAngle);
        const dx = projX - NUCLEUS.x;
        const dy = projY - NUCLEUS.y;
        const contraction = 1 - 0.14 * logoSwirl;
        projX = NUCLEUS.x + contraction * (dx * cosS - dy * sinS);
        projY = NUCLEUS.y + contraction * (dx * sinS + dy * cosS);

        if (p.target) {
          const start = 0.16 + 0.18 * p.variation;
          const gather = smootherstep(start, start + 0.78, morphTime);
          projX += (p.target.x - projX) * gather;
          projY += (p.target.y - projY) * gather;
          const fadeIntoMark = 1 - smoothstep(0.92, T.logoMorphDuration, morphTime);
          alpha = (alpha + 0.38 * (1 - alpha) * gather) * fadeIntoMark;
          if (p.target.isRing) {
            warmth = 0.96 * smoothstep(0.14, 0.78, gather);
            radius *= 1 + 0.22 * warmth;
          }
        } else {
          const start = 0.24 + 0.16 * p.variation;
          const depart = smoothstep(start, start + 0.62, morphTime);
          alpha *= 1 - depart;
          radius *= 1 - 0.42 * depart;
        }
      }

      const edgeDist = Math.max(Math.abs(projX), Math.abs(projY));
      alpha *= 1 - smoothstep(0.45, 0.52, edgeDist);
      alpha = clamp01(alpha);

      if (alpha > 0.012) {
        visible.push({
          sx: cx + projX * side,
          sy: cy + projY * side,
          z,
          radius,
          alpha,
          warmth: clamp01(warmth),
        });
      }
    }

    visible.sort((a, b) => a.z - b.z);
    for (let i = 0; i < visible.length; i++) {
      const d = visible[i];
      const r = Math.round(rodRGB[0] + (ringRGB[0] - rodRGB[0]) * d.warmth);
      const g = Math.round(rodRGB[1] + (ringRGB[1] - rodRGB[1]) * d.warmth);
      const b = Math.round(rodRGB[2] + (ringRGB[2] - rodRGB[2]) * d.warmth);
      ctx.fillStyle = `rgba(${r},${g},${b},${d.alpha.toFixed(4)})`;
      ctx.beginPath();
      ctx.arc(d.sx, d.sy, d.radius, 0, Math.PI * 2);
      ctx.fill();
    }
  }

  const reveal = smoothstep(0.74, T.logoMorphDuration, morphTime);
  const fade = fadeOut ? 1 - smoothstep(T.stillEnd, T.loopDuration, timeSec) : 1;
  const markAlpha = clamp01(reveal * fade);
  if (markAlpha > 0.005) {
    const markSide = side * MARK_WIDTH;
    const motionTime = Math.max(0, Math.min(T.brandMotionDuration, timeSec - T.formationEnd));
    drawBrandMark(
      ctx,
      { x: (width - markSide) * 0.5, y: (height - markSide) * 0.5, width: markSide, height: markSide },
      motionTime,
      rodRGB,
      ringRGB,
      markAlpha
    );
  }
}

/**
 * Mounts the 5-act brand cube animation onto an HTMLCanvasElement with DPR scaling,
 * `prefers-reduced-motion`, and `visibilitychange` auto-pause.
 */
export function mountBrandCubeCanvas(canvas, initialOptions = {}) {
  const ctx = canvas.getContext('2d');
  const particles = createBrandCubeParticles();
  let opts = {
    theme: 'dark',
    background: 'transparent',
    mode: 'loop', // 'loop' | 'cold-launch'
    artworkScale: 1,
    fadeOut: true,
    autoplay: true,
    ...initialOptions,
  };

  const reduceQuery = typeof window !== 'undefined' && window.matchMedia
    ? window.matchMedia('(prefers-reduced-motion: reduce)')
    : null;

  let playing = Boolean(opts.autoplay);
  let timeSec = 0;
  let rafId = null;
  let lastTs = null;
  let destroyed = false;

  function resize() {
    const rect = canvas.getBoundingClientRect();
    const dpr = Math.min(typeof window !== 'undefined' ? (window.devicePixelRatio || 1) : 1, 3);
    const w = Math.max(1, Math.round(rect.width * dpr));
    const h = Math.max(1, Math.round(rect.height * dpr));
    if (canvas.width !== w || canvas.height !== h) {
      canvas.width = w;
      canvas.height = h;
    }
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    return { width: rect.width || canvas.width / dpr, height: rect.height || canvas.height / dpr };
  }

  function render() {
    if (destroyed) return;
    const { width, height } = resize();
    const reduced = Boolean(reduceQuery?.matches);
    const effectiveTime = reduced
      ? AIKDNA_CUBE_MOTION_TIMELINE.motionEnd
      : opts.mode === 'cold-launch'
        ? Math.min(AIKDNA_CUBE_MOTION_TIMELINE.formationEnd, timeSec * AIKDNA_CUBE_MOTION_TIMELINE.coldLaunchSpeedScale)
        : timeSec;

    drawBrandCubeFrame(ctx, width, height, effectiveTime, {
      theme: opts.theme,
      background: opts.background,
      rodColor: opts.rodColor,
      ringColor: opts.ringColor,
      artworkScale: opts.artworkScale,
      fadeOut: opts.mode === 'cold-launch' ? false : opts.fadeOut,
      particles,
    });
    if (typeof opts.onFrame === 'function') {
      opts.onFrame(effectiveTime);
    }
  }

  function step(ts) {
    if (destroyed || !playing) return;
    if (lastTs !== null) {
      const dt = Math.min(0.1, (ts - lastTs) / 1000);
      if (opts.mode === 'cold-launch') {
        timeSec = Math.min(AIKDNA_CUBE_MOTION_TIMELINE.coldLaunchTotalDuration, timeSec + dt);
      } else {
        timeSec = (timeSec + dt) % AIKDNA_CUBE_MOTION_TIMELINE.loopDuration;
      }
    }
    lastTs = ts;
    render();
    if (opts.mode === 'cold-launch' && timeSec >= AIKDNA_CUBE_MOTION_TIMELINE.coldLaunchTotalDuration) {
      playing = false;
      rafId = null;
      return;
    }
    rafId = requestAnimationFrame(step);
  }

  function onVisibility() {
    if (document.hidden) {
      lastTs = null;
    } else if (playing && rafId === null) {
      rafId = requestAnimationFrame(step);
    }
  }

  const ro = typeof ResizeObserver !== 'undefined' ? new ResizeObserver(() => render()) : null;
  ro?.observe(canvas);
  if (typeof document !== 'undefined') document.addEventListener('visibilitychange', onVisibility);
  reduceQuery?.addEventListener?.('change', render);

  render();
  if (playing && !reduceQuery?.matches) {
    rafId = requestAnimationFrame(step);
  }

  return {
    play() {
      if (destroyed) return;
      playing = true;
      lastTs = null;
      if (rafId === null) rafId = requestAnimationFrame(step);
    },
    pause() {
      playing = false;
      lastTs = null;
      if (rafId !== null) {
        cancelAnimationFrame(rafId);
        rafId = null;
      }
    },
    seek(seconds) {
      timeSec = Math.max(0, Number(seconds) || 0);
      render();
    },
    setOptions(patch) {
      opts = { ...opts, ...patch };
      render();
    },
    getTime() {
      return timeSec;
    },
    destroy() {
      destroyed = true;
      this.pause();
      ro?.disconnect();
      if (typeof document !== 'undefined') document.removeEventListener('visibilitychange', onVisibility);
      reduceQuery?.removeEventListener?.('change', render);
    },
  };
}
