import AVFoundation
import CoreGraphics
import Foundation

// AIKDNA Official 5-Act Brand Cube Motion — Native macOS 4K Alpha Renderer
//
// Zero external dependencies (pure Apple CoreGraphics + AVAssetWriter).
// Compiles cleanly with:
//   swiftc -O render-4k-alpha.swift -o /tmp/aikdna-brand-render
//
// Supported output formats:
//   hevc-alpha  -> .mov (HEVC with Alpha / muxa, hardware-accelerated, true transparency)
//   prores4444  -> .mov (Apple ProRes 4444 / ap4h, broadcast alpha mastering)
//   mp4         -> .mp4 (H.264 on solid dark or light background, no alpha channel)

struct Vec3 {
    var x: Double
    var y: Double
    var z: Double
}

struct RodSpec {
    let startX: Double
    let startY: Double
    let endX: Double
    let endY: Double
    let inset: Double
}

struct LogoTarget {
    let x: Double
    let y: Double
    let isRing: Bool
}

struct Particle {
    let plane: Vec3
    let cube: Vec3
    let faceIndex: Int
    let isCubeEdge: Bool
    let origin: Vec3
    let velX: Double
    let velY: Double
    let delay: Double
    let alignAt: Double
    let settleAt: Double
    let wavePhase: Double
    let turn: Double
    let variation: Double
    let opacity: Double
    let target: LogoTarget?
}

struct ProjectedDot {
    var sx: Double
    var sy: Double
    var z: Double
    var radius: Double
    var alpha: Double
    var warmth: Double
}

struct RGB {
    let r: CGFloat
    let g: CGFloat
    let b: CGFloat
}

enum BrandSpec {
    static let viewBoxX = 170.0
    static let viewBoxY = 165.0
    static let viewBoxSize = 665.0
    static let centerX = 330.0
    static let centerY = 520.0
    static let ringRadius = 62.0
    static let ringStroke = 26.0
    static let rodStroke = 70.0

    static let rods: [RodSpec] = [
        RodSpec(startX: 280.31332, startY: 362.65886, endX: 240, endY: 235, inset: 165),
        RodSpec(startX: 473.78780, startY: 427.44694, endX: 765, endY: 240, inset: 171),
        RodSpec(startX: 477.57547, startY: 606.38564, endX: 740, endY: 760, inset: 171),
    ]

    static let waveStart = 1.44
    static let waveDuration = 1.28
    static let waveEnd = waveStart + waveDuration                 // 2.72
    static let cubeFormStart = 2.52
    static let cubeFormDuration = 1.04
    static let cubeFormEnd = cubeFormStart + cubeFormDuration     // 3.56
    static let cubeSpinDuration = 1.44
    static let cubeSpinEnd = cubeFormEnd + cubeSpinDuration       // 5.00
    static let logoMorphDuration = 1.32
    static let formationEnd = cubeSpinEnd + logoMorphDuration     // 6.32
    static let brandMotionDuration = 4.60
    static let motionEnd = formationEnd + brandMotionDuration     // 10.92
    static let stillEnd = motionEnd + 1.35                        // 12.27
    static let loopDuration = stillEnd + 0.55                     // 12.82

    static let markWidth = 0.51
    static let cubeHalf = 0.195
    static let cameraZ = 2.60

    static let cubeCorners: [Vec3] = [
        Vec3(x: -cubeHalf, y: -cubeHalf, z: -cubeHalf),
        Vec3(x:  cubeHalf, y: -cubeHalf, z: -cubeHalf),
        Vec3(x:  cubeHalf, y:  cubeHalf, z: -cubeHalf),
        Vec3(x: -cubeHalf, y:  cubeHalf, z: -cubeHalf),
        Vec3(x: -cubeHalf, y: -cubeHalf, z:  cubeHalf),
        Vec3(x:  cubeHalf, y: -cubeHalf, z:  cubeHalf),
        Vec3(x:  cubeHalf, y:  cubeHalf, z:  cubeHalf),
        Vec3(x: -cubeHalf, y:  cubeHalf, z:  cubeHalf),
    ]

    static let cubeEdges: [(Int, Int)] = [
        (0, 1), (1, 2), (2, 3), (3, 0),
        (4, 5), (5, 6), (6, 7), (7, 4),
        (0, 4), (1, 5), (2, 6), (3, 7),
    ]

    static func markPoint(_ x: Double, _ y: Double) -> (Double, Double) {
        let scale = markWidth / viewBoxSize
        let midX = viewBoxX + viewBoxSize * 0.5
        let midY = viewBoxY + viewBoxSize * 0.5
        return ((x - midX) * scale, (y - midY) * scale)
    }

    static let nucleus = markPoint(centerX, centerY)

    static func smoothstep(_ start: Double, _ end: Double, _ value: Double) -> Double {
        guard end > start else { return value >= end ? 1 : 0 }
        let f = max(0, min(1, (value - start) / (end - start)))
        return f * f * (3 - 2 * f)
    }

    static func smootherstep(_ start: Double, _ end: Double, _ value: Double) -> Double {
        guard end > start else { return value >= end ? 1 : 0 }
        let f = max(0, min(1, (value - start) / (end - start)))
        return f * f * f * (f * (f * 6 - 15) + 10)
    }

    static func noise(_ index: Int, salt: Int) -> Double {
        let v = sin(Double(index + salt) * 12.9898) * 43_758.5453
        return v - floor(v)
    }

    static func rotate3D(
        _ v: Vec3,
        cosX: Double, sinX: Double,
        cosY: Double, sinY: Double,
        cosZ: Double, sinZ: Double
    ) -> Vec3 {
        let x1 = v.x * cosY + v.z * sinY
        let z1 = -v.x * sinY + v.z * cosY
        let y2 = v.y * cosX - z1 * sinX
        let z2 = v.y * sinX + z1 * cosX
        let x3 = x1 * cosZ - y2 * sinZ
        let y3 = x1 * sinZ + y2 * cosZ
        return Vec3(x: x3, y: y3, z: z2)
    }

    static func makeParticles() -> [Particle] {
        var targets: [LogoTarget] = []
        for rod in rods {
            let dx = rod.endX - rod.startX
            let dy = rod.endY - rod.startY
            let length = hypot(dx, dy)
            let count = max(1, Int(length / 4.2))
            for i in 0..<count {
                let progress = (Double(i) + 0.5) / Double(count)
                let spread = (noise(i, salt: 89) - 0.5) * rodStroke * 0.72
                let pt = markPoint(
                    rod.startX + dx * progress - dy * spread / length,
                    rod.startY + dy * progress + dx * spread / length
                )
                targets.append(LogoTarget(x: pt.0, y: pt.1, isRing: false))
            }
        }
        for i in 0..<72 {
            let angle = Double(i) * (2.0 * .pi / 72.0)
            let spread = (noise(i, salt: 47) - 0.5) * ringStroke * 0.76
            let r = ringRadius + spread
            let pt = markPoint(centerX + r * cos(angle), centerY + r * sin(angle))
            targets.append(LogoTarget(x: pt.0, y: pt.1, isRing: true))
        }

        let cols = 27
        let rows = 18
        let count = cols * rows
        let h = cubeHalf
        var out: [Particle] = []
        out.reserveCapacity(count)

        for index in 0..<count {
            let col = index % cols
            let row = index / cols
            let nx = Double(col) / Double(cols - 1) - 0.5
            let ny = Double(row) / Double(rows - 1) - 0.5

            let plane = Vec3(
                x: 0.72 * nx + 0.09 * ny + 0.006 * (noise(index, salt: 5) - 0.5),
                y: 0.48 * ny - 0.10 * nx + 0.006 * (noise(index, salt: 8) - 0.5),
                z: 0.28 * ny - 0.06 * nx
            )

            let tileX = col / 9
            let tileY = row / 9
            let faceIndex = tileY * 3 + tileX
            let localC = col % 9
            let localR = row % 9
            let u = (Double(localC) / 8.0) * 2.0 - 1.0
            let v = (Double(localR) / 8.0) * 2.0 - 1.0
            let isEdge = localC == 0 || localC == 8 || localR == 0 || localR == 8

            let cube: Vec3
            switch faceIndex {
            case 0:  cube = Vec3(x:  u * h, y:  v * h, z:  h)
            case 1:  cube = Vec3(x:  h,     y:  v * h, z: -u * h)
            case 2:  cube = Vec3(x: -u * h, y:  v * h, z: -h)
            case 3:  cube = Vec3(x: -h,     y:  v * h, z:  u * h)
            case 4:  cube = Vec3(x:  u * h, y: -h,     z:  v * h)
            default: cube = Vec3(x:  u * h, y:  h,     z: -v * h)
            }

            let variation = noise(index, salt: 19)
            let seed = index * 137
            let origin = Vec3(
                x: 1.02 * (noise(seed, salt: 13) - 0.5),
                y: 1.02 * (noise(seed, salt: 43) - 0.5),
                z: 0.55 * (noise(seed, salt: 71) - 0.5)
            )
            let bearing = 2.0 * .pi * noise(seed, salt: 67)
            let speed = 0.14 + 0.18 * noise(seed, salt: 97)
            let offset = hypot(plane.x - nucleus.0, plane.y - nucleus.1)
            let edgeFade = 1.0 - 0.24 * smoothstep(0.38, 0.52, max(abs(nx), abs(ny)))
            let destination = (157 * index + 39) % count

            out.append(Particle(
                plane: plane,
                cube: cube,
                faceIndex: faceIndex,
                isCubeEdge: isEdge,
                origin: origin,
                velX: speed * cos(bearing),
                velY: speed * sin(bearing),
                delay: 0.04 + 0.58 * pow(noise(seed, salt: 31), 0.75),
                alignAt: 0.52 + 0.22 * noise(seed, salt: 101),
                settleAt: 1.08 + 0.30 * noise(seed, salt: 127),
                wavePhase: 6.2 * (0.72 * nx + 0.84 * ny),
                turn: 1.85 - 0.85 * min(1.0, offset / 0.66),
                variation: variation,
                opacity: edgeFade * (0.36 + 0.44 * noise(index, salt: 53)),
                target: destination < targets.count ? targets[destination] : nil
            ))
        }
        return out
    }
}

func drawBrandMark(
    ctx: CGContext,
    frame: CGRect,
    elapsedSec: Double,
    rodRGB: RGB,
    ringRGB: RGB,
    alpha: Double
) {
    guard alpha > 0.004 else { return }
    let elapsedMs = max(0, min(BrandSpec.brandMotionDuration, elapsedSec)) * 1000.0
    let scattered = elapsedMs > 0
        ? BrandSpec.smoothstep(120, 620, elapsedMs) * (1.0 - BrandSpec.smoothstep(3300, 4020, elapsedMs))
        : 0.0
    let shift = elapsedMs > 0
        ? (60.0 * BrandSpec.smoothstep(380, 1460, elapsedMs)
           - 102.0 * BrandSpec.smoothstep(1460, 2800, elapsedMs)
           + 42.0 * BrandSpec.smoothstep(2800, 3780, elapsedMs))
        : 0.0

    let scale = min(Double(frame.width), Double(frame.height)) / BrandSpec.viewBoxSize
    let ox = Double(frame.minX) + (Double(frame.width) - BrandSpec.viewBoxSize * scale) * 0.5
    let oy = Double(frame.minY) + (Double(frame.height) - BrandSpec.viewBoxSize * scale) * 0.5
    func pt(_ x: Double, _ y: Double) -> CGPoint {
        CGPoint(x: ox + (x - BrandSpec.viewBoxX) * scale, y: oy + (y - BrandSpec.viewBoxY) * scale)
    }

    let cx = BrandSpec.centerX + shift
    let cy = BrandSpec.centerY

    ctx.saveGState()
    ctx.setLineCap(.round)
    ctx.setLineJoin(.round)
    ctx.setLineWidth(CGFloat(BrandSpec.rodStroke * scale))
    ctx.setStrokeColor(red: rodRGB.r, green: rodRGB.g, blue: rodRGB.b, alpha: CGFloat(alpha))
    for rod in BrandSpec.rods {
        let sx: Double
        let sy: Double
        if abs(shift) > 0.0001 {
            let dx = rod.endX - cx
            let dy = rod.endY - cy
            let len = max(1.0, hypot(dx, dy))
            sx = cx + dx * rod.inset / len
            sy = cy + dy * rod.inset / len
        } else {
            sx = rod.startX
            sy = rod.startY
        }
        ctx.move(to: pt(sx, sy))
        ctx.addLine(to: pt(rod.endX, rod.endY))
    }
    ctx.strokePath()

    let ringAlpha = (1.0 - scattered) * alpha
    if ringAlpha > 0.004 {
        let c = pt(cx, cy)
        let r = CGFloat(BrandSpec.ringRadius * scale)
        ctx.setLineWidth(CGFloat(BrandSpec.ringStroke * scale))
        ctx.setStrokeColor(red: ringRGB.r, green: ringRGB.g, blue: ringRGB.b, alpha: CGFloat(ringAlpha))
        ctx.strokeEllipse(in: CGRect(x: c.x - r, y: c.y - r, width: r * 2, height: r * 2))
    }

    if scattered > 0.004 {
        let phase = elapsedMs * 2.0 * .pi / 2300.0
        let sizeScale = 0.74 + 0.26 * scattered
        ctx.setFillColor(red: ringRGB.r, green: ringRGB.g, blue: ringRGB.b, alpha: CGFloat(scattered * alpha))
        for i in 0..<12 {
            let angle = Double(i) * (.pi / 6.0)
            let c = pt(cx + BrandSpec.ringRadius * cos(angle), cy + BrandSpec.ringRadius * sin(angle))
            let r = CGFloat((7.5 + 2.7 * cos(angle - phase)) * sizeScale * scale)
            ctx.fillEllipse(in: CGRect(x: c.x - r, y: c.y - r, width: r * 2, height: r * 2))
        }
    }
    ctx.restoreGState()
}

func renderFrame(
    ctx: CGContext,
    width: Int,
    height: Int,
    timeSec: Double,
    particles: [Particle],
    rodRGB: RGB,
    ringRGB: RGB,
    solidBackground: RGB?,
    artworkScale: Double,
    fadeOut: Bool
) {
    let w = Double(width)
    let h = Double(height)

    ctx.saveGState()
    // Flip CoreGraphics origin to top-left (+Y down) so geometry matches iOS / Android / Web 1:1
    ctx.translateBy(x: 0, y: CGFloat(height))
    ctx.scaleBy(x: 1, y: -1)
    ctx.setAllowsAntialiasing(true)
    ctx.setShouldAntialias(true)

    let bounds = CGRect(x: 0, y: 0, width: w, height: h)
    ctx.clear(bounds)
    if let bg = solidBackground {
        ctx.setFillColor(red: bg.r, green: bg.g, blue: bg.b, alpha: 1.0)
        ctx.fill(bounds)
    }

    let side = min(w, h) * artworkScale
    let cx = w * 0.5
    let cy = h * 0.5
    let morphTime = timeSec - BrandSpec.cubeSpinEnd

    if timeSec > 0.04 && timeSec < BrandSpec.formationEnd {
        let waveTime = timeSec - BrandSpec.waveStart
        let wave = BrandSpec.smoothstep(0, 0.24, waveTime) * (1.0 - BrandSpec.smoothstep(0.84, BrandSpec.waveDuration, waveTime))
        let waveOffset = waveTime * 7.6

        let cubeGlobal = BrandSpec.smootherstep(BrandSpec.cubeFormStart, BrandSpec.cubeSpinEnd + 0.55, timeSec)
        let spin = BrandSpec.smootherstep(BrandSpec.cubeFormEnd - 0.18, BrandSpec.cubeSpinEnd + 0.45, timeSec)
        let rotY = -0.56 + 0.22 * cubeGlobal + 3.55 * spin
        let rotX = 0.44 + 0.22 * sin(spin * .pi) - 0.08 * spin
        let rotZ = 0.16 * sin(spin * .pi)

        let cosX = cos(rotX), sinX = sin(rotX)
        let cosY = cos(rotY), sinY = sin(rotY)
        let cosZ = cos(rotZ), sinZ = sin(rotZ)

        let cubePresence = BrandSpec.smoothstep(BrandSpec.cubeFormStart + 0.55, BrandSpec.cubeFormEnd + 0.08, timeSec)
            * (1.0 - BrandSpec.smoothstep(BrandSpec.cubeSpinEnd - 0.06, BrandSpec.cubeSpinEnd + 0.36, timeSec))

        if cubePresence > 0.01 {
            var proj: [(CGPoint, Double)] = []
            proj.reserveCapacity(8)
            for c in BrandSpec.cubeCorners {
                let r = BrandSpec.rotate3D(c, cosX: cosX, sinX: sinX, cosY: cosY, sinY: sinY, cosZ: cosZ, sinZ: sinZ)
                let s = BrandSpec.cameraZ / (BrandSpec.cameraZ - r.z)
                proj.append((CGPoint(x: cx + r.x * s * side, y: cy + r.y * s * side), r.z))
            }
            ctx.saveGState()
            ctx.setLineCap(.round)
            ctx.setLineWidth(CGFloat(max(1.2, side * 0.0021)))
            for (a, b) in BrandSpec.cubeEdges {
                let zMid = (proj[a].1 + proj[b].1) * 0.5
                let depthShade = max(0.22, min(1.0, (zMid + 0.32) / 0.64))
                let lineAlpha = cubePresence * 0.17 * depthShade
                if lineAlpha > 0.008 {
                    ctx.setStrokeColor(red: rodRGB.r, green: rodRGB.g, blue: rodRGB.b, alpha: CGFloat(lineAlpha))
                    ctx.move(to: proj[a].0)
                    ctx.addLine(to: proj[b].0)
                    ctx.strokePath()
                }
            }
            ctx.restoreGState()
        }

        let logoSwirl = BrandSpec.smoothstep(0, BrandSpec.logoMorphDuration, morphTime)
        let minRadius = max(1.0, side * 0.0020)
        var dots: [ProjectedDot] = []
        dots.reserveCapacity(particles.count)

        for p in particles {
            let appear = BrandSpec.smoothstep(p.delay, p.delay + 0.28, timeSec)
            guard appear > 0.01 else { continue }

            var pos: Vec3
            if timeSec < p.settleAt {
                let elapsed = max(0, timeSec - p.delay)
                let dx = p.origin.x + p.velX * elapsed
                let dy = p.origin.y + p.velY * elapsed
                let align = BrandSpec.smoothstep(p.alignAt, p.settleAt, timeSec)
                pos = Vec3(
                    x: dx + (p.plane.x - dx) * align,
                    y: dy + (p.plane.y - dy) * align,
                    z: p.origin.z + (p.plane.z - p.origin.z) * align
                )
            } else {
                pos = p.plane
            }

            let crest = sin(p.wavePhase - waveOffset)
            if wave > 0.001 {
                let ripple = sin(2.0 * (p.wavePhase - waveOffset) - 0.55)
                let lift = wave * (0.068 * crest + 0.014 * ripple)
                pos.x += lift * 0.18
                pos.y -= lift
                pos.z += lift * 0.72
            }

            let faceDelay = Double(p.faceIndex) * 0.042 + p.variation * 0.055
            let fold = BrandSpec.smootherstep(BrandSpec.cubeFormStart + faceDelay, BrandSpec.cubeFormEnd + faceDelay * 0.35, timeSec)
            if fold > 0.001 {
                let target = BrandSpec.rotate3D(p.cube, cosX: cosX, sinX: sinX, cosY: cosY, sinY: sinY, cosZ: cosZ, sinZ: sinZ)
                let arc = sin(fold * .pi) * 0.045
                pos.x += (target.x - pos.x) * fold
                pos.y += (target.y - pos.y) * fold
                pos.z += (target.z + arc - pos.z) * fold
            }

            let pScale = BrandSpec.cameraZ / (BrandSpec.cameraZ - pos.z)
            var projX = pos.x * pScale
            var projY = pos.y * pScale
            let depthNorm = max(0.0, min(1.0, (pos.z + 0.34) / 0.68))

            let cubeHighlight = fold * (1.0 - logoSwirl)
            let edgeRadiusBoost = p.isCubeEdge ? (1.0 + 0.24 * cubeHighlight) : (1.0 - 0.14 * cubeHighlight)
            let edgeAlphaBoost = p.isCubeEdge ? (1.0 + 0.52 * cubeHighlight) : (1.0 - 0.22 * cubeHighlight)
            let depthAlpha = (1.0 - cubeHighlight) + cubeHighlight * (0.28 + 0.72 * depthNorm)
            let depthRadius = (1.0 - cubeHighlight) + cubeHighlight * (0.78 + 0.36 * depthNorm)

            var radius = max(minRadius, (0.00175 + 0.00135 * p.variation) * side)
            radius *= (0.72 + 0.28 * appear) * (1.0 + 0.20 * wave * crest) * edgeRadiusBoost * depthRadius

            var alpha = p.opacity * appear * (1.0 + 0.26 * wave * crest) * edgeAlphaBoost * depthAlpha
            var warmth = 0.0

            if logoSwirl > 0.001 {
                let swirlAngle = (1.0 - logoSwirl) * logoSwirl * p.turn * 1.15
                let cosS = cos(swirlAngle), sinS = sin(swirlAngle)
                let dx = projX - BrandSpec.nucleus.0
                let dy = projY - BrandSpec.nucleus.1
                let contraction = 1.0 - 0.14 * logoSwirl
                projX = BrandSpec.nucleus.0 + contraction * (dx * cosS - dy * sinS)
                projY = BrandSpec.nucleus.1 + contraction * (dx * sinS + dy * cosS)

                if let target = p.target {
                    let start = 0.16 + 0.18 * p.variation
                    let gather = BrandSpec.smootherstep(start, start + 0.78, morphTime)
                    projX += (target.x - projX) * gather
                    projY += (target.y - projY) * gather
                    let fadeIntoMark = 1.0 - BrandSpec.smoothstep(0.92, BrandSpec.logoMorphDuration, morphTime)
                    alpha = (alpha + 0.38 * (1.0 - alpha) * gather) * fadeIntoMark
                    if target.isRing {
                        warmth = 0.96 * BrandSpec.smoothstep(0.14, 0.78, gather)
                        radius *= (1.0 + 0.22 * warmth)
                    }
                } else {
                    let start = 0.24 + 0.16 * p.variation
                    let depart = BrandSpec.smoothstep(start, start + 0.62, morphTime)
                    alpha *= (1.0 - depart)
                    radius *= (1.0 - 0.42 * depart)
                }
            }

            let edgeDist = max(abs(projX), abs(projY))
            alpha *= (1.0 - BrandSpec.smoothstep(0.45, 0.52, edgeDist))
            alpha = max(0.0, min(1.0, alpha))

            if alpha > 0.012 {
                dots.append(ProjectedDot(
                    sx: cx + projX * side,
                    sy: cy + projY * side,
                    z: pos.z,
                    radius: radius,
                    alpha: alpha,
                    warmth: max(0.0, min(1.0, warmth))
                ))
            }
        }

        dots.sort { $0.z < $1.z }
        for d in dots {
            let r = rodRGB.r + (ringRGB.r - rodRGB.r) * CGFloat(d.warmth)
            let g = rodRGB.g + (ringRGB.g - rodRGB.g) * CGFloat(d.warmth)
            let b = rodRGB.b + (ringRGB.b - rodRGB.b) * CGFloat(d.warmth)
            ctx.setFillColor(red: r, green: g, blue: b, alpha: CGFloat(d.alpha))
            let rad = CGFloat(d.radius)
            ctx.fillEllipse(in: CGRect(x: CGFloat(d.sx) - rad, y: CGFloat(d.sy) - rad, width: rad * 2, height: rad * 2))
        }
    }

    let reveal = BrandSpec.smoothstep(0.74, BrandSpec.logoMorphDuration, morphTime)
    let fade = fadeOut ? (1.0 - BrandSpec.smoothstep(BrandSpec.stillEnd, BrandSpec.loopDuration, timeSec)) : 1.0
    let markAlpha = max(0.0, min(1.0, reveal * fade))
    if markAlpha > 0.005 {
        let markSide = side * BrandSpec.markWidth
        let motionTime = max(0.0, min(BrandSpec.brandMotionDuration, timeSec - BrandSpec.formationEnd))
        let frame = CGRect(x: (w - markSide) * 0.5, y: (h - markSide) * 0.5, width: markSide, height: markSide)
        drawBrandMark(ctx: ctx, frame: frame, elapsedSec: motionTime, rodRGB: rodRGB, ringRGB: ringRGB, alpha: markAlpha)
    }

    ctx.restoreGState()
}

// MARK: - CLI

var width = 3840
var height = 2160
var fps = 60
var theme = "dark"          // "dark" (light ink for dark bg) | "light" (dark ink for light bg)
var format = "hevc-alpha"   // "hevc-alpha" | "prores4444" | "mp4"
var artworkScale = 0.88
var fadeOut = true
var outPath = ""

let args = CommandLine.arguments
var i = 1
while i < args.count {
    switch args[i] {
    case "--width":        i += 1; width = Int(args[i]) ?? width
    case "--height":       i += 1; height = Int(args[i]) ?? height
    case "--fps":          i += 1; fps = Int(args[i]) ?? fps
    case "--theme":        i += 1; theme = args[i]
    case "--format":       i += 1; format = args[i]
    case "--scale":        i += 1; artworkScale = Double(args[i]) ?? artworkScale
    case "--hold-end":     fadeOut = false
    case "--out":          i += 1; outPath = args[i]
    default: break
    }
    i += 1
}

guard !outPath.isEmpty else {
    fputs("Usage: aikdna-brand-render --out <path> [--format hevc-alpha|prores4444|mp4] [--theme dark|light] [--width 3840] [--height 2160] [--fps 60] [--scale 0.88] [--hold-end]\n", stderr)
    exit(2)
}

let isLightInk = (theme != "light")
// Official canonical tokens from open/kdna-assets/brand/README.md
let rodRGB  = isLightInk ? RGB(r: 241/255.0, g: 242/255.0, b: 244/255.0) : RGB(r: 23/255.0, g: 25/255.0, b: 28/255.0)
let ringRGB = isLightInk ? RGB(r: 255/255.0, g: 154/255.0, b:  97/255.0) : RGB(r: 220/255.0, g: 102/255.0, b: 40/255.0)
let solidBG: RGB? = (format == "mp4")
    ? (isLightInk ? RGB(r: 20/255.0, g: 22/255.0, b: 26/255.0) : RGB(r: 255/255.0, g: 255/255.0, b: 255/255.0))
    : nil

let duration = fadeOut ? BrandSpec.loopDuration : BrandSpec.stillEnd
let totalFrames = Int((duration * Double(fps)).rounded())
let outURL = URL(fileURLWithPath: outPath)
try? FileManager.default.removeItem(at: outURL)

let fileType: AVFileType = (format == "mp4") ? .mp4 : .mov
var videoSettings: [String: Any] = [
    AVVideoWidthKey: width,
    AVVideoHeightKey: height,
]
switch format {
case "hevc-alpha":
    videoSettings[AVVideoCodecKey] = AVVideoCodecType.hevcWithAlpha
    videoSettings[AVVideoCompressionPropertiesKey] = [
        AVVideoAverageBitRateKey: 32_000_000,
        AVVideoExpectedSourceFrameRateKey: fps,
    ]
case "prores4444":
    videoSettings[AVVideoCodecKey] = AVVideoCodecType.proRes4444
case "mp4":
    videoSettings[AVVideoCodecKey] = AVVideoCodecType.h264
    videoSettings[AVVideoCompressionPropertiesKey] = [
        AVVideoAverageBitRateKey: 35_000_000,
        AVVideoProfileLevelKey: AVVideoProfileLevelH264HighAutoLevel,
        AVVideoExpectedSourceFrameRateKey: fps,
    ]
default:
    fputs("Unsupported --format: \(format)\n", stderr)
    exit(2)
}

let writer = try AVAssetWriter(outputURL: outURL, fileType: fileType)
let input = AVAssetWriterInput(mediaType: .video, outputSettings: videoSettings)
input.expectsMediaDataInRealTime = false

let pixelFormat = kCVPixelFormatType_32BGRA
let adaptor = AVAssetWriterInputPixelBufferAdaptor(
    assetWriterInput: input,
    sourcePixelBufferAttributes: [
        kCVPixelBufferPixelFormatTypeKey as String: pixelFormat,
        kCVPixelBufferWidthKey as String: width,
        kCVPixelBufferHeightKey as String: height,
        kCVPixelBufferCGImageCompatibilityKey as String: true,
        kCVPixelBufferCGBitmapContextCompatibilityKey as String: true,
    ]
)

writer.add(input)
guard writer.startWriting() else {
    fputs("startWriting failed: \(writer.error?.localizedDescription ?? "unknown")\n", stderr)
    exit(1)
}
writer.startSession(atSourceTime: .zero)

let particles = BrandSpec.makeParticles()
let colorSpace = CGColorSpace(name: CGColorSpace.sRGB) ?? CGColorSpaceCreateDeviceRGB()
let bitmapInfo = CGBitmapInfo.byteOrder32Little.rawValue | CGImageAlphaInfo.premultipliedFirst.rawValue
let tStart = CFAbsoluteTimeGetCurrent()

for frameIdx in 0..<totalFrames {
    autoreleasepool {
        while !input.isReadyForMoreMediaData {
            Thread.sleep(forTimeInterval: 0.002)
        }
        guard let pool = adaptor.pixelBufferPool else {
            fputs("Missing pixelBufferPool\n", stderr)
            exit(1)
        }
        var pbOpt: CVPixelBuffer?
        let status = CVPixelBufferPoolCreatePixelBuffer(nil, pool, &pbOpt)
        guard status == kCVReturnSuccess, let pb = pbOpt else {
            fputs("CVPixelBufferPoolCreatePixelBuffer failed: \(status)\n", stderr)
            exit(1)
        }
        CVPixelBufferLockBaseAddress(pb, [])
        if let base = CVPixelBufferGetBaseAddress(pb),
           let ctx = CGContext(
               data: base,
               width: width,
               height: height,
               bitsPerComponent: 8,
               bytesPerRow: CVPixelBufferGetBytesPerRow(pb),
               space: colorSpace,
               bitmapInfo: bitmapInfo
           ) {
            let timeSec = Double(frameIdx) / Double(fps)
            renderFrame(
                ctx: ctx,
                width: width,
                height: height,
                timeSec: timeSec,
                particles: particles,
                rodRGB: rodRGB,
                ringRGB: ringRGB,
                solidBackground: solidBG,
                artworkScale: artworkScale,
                fadeOut: fadeOut
            )
        }
        CVPixelBufferUnlockBaseAddress(pb, [])
        let pts = CMTime(value: CMTimeValue(frameIdx), timescale: CMTimeScale(fps))
        if !adaptor.append(pb, withPresentationTime: pts) {
            fputs("append failed at frame \(frameIdx): \(writer.error?.localizedDescription ?? "unknown")\n", stderr)
            exit(1)
        }
    }
}

input.markAsFinished()
let sem = DispatchSemaphore(value: 0)
writer.finishWriting { sem.signal() }
sem.wait()

guard writer.status == .completed else {
    fputs("finishWriting failed: \(writer.error?.localizedDescription ?? "unknown")\n", stderr)
    exit(1)
}

let elapsed = CFAbsoluteTimeGetCurrent() - tStart
let sizeBytes = (try? FileManager.default.attributesOfItem(atPath: outURL.path)[.size] as? Int) ?? 0
print(String(format: "RENDERED %@ (%dx%d @ %dfps, %d frames, %.2fs, %d bytes, %.1fs wall)",
             outURL.lastPathComponent, width, height, fps, totalFrames, duration, sizeBytes, elapsed))
