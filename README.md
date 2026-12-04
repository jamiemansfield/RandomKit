RandomKit
=========

Deterministic random number generation, procedural noise, and interpolation utilities for Swift.

RandomKit provides seeded, reproducible `RandomNumberGenerator` implementations built for Swift 6 (`Sendable` by default), alongside companion `NoiseKit` and `InterpolationKit` modules for composable procedural noise and interpolation.

## Modules

- **`RandomKit`** — Deterministic pseudo-random number generators conforming to Swift's `RandomNumberGenerator` and `Sendable`:
  - `SplitMix` — 64-bit SplitMix64 generator ([reference](https://prng.di.unimi.it/splitmix.c))
  - `Xoshiro256PlusPlus` — 256-bit state xoshiro256++ generator, seeded via `SplitMix` ([reference](https://prng.di.unimi.it/xoshiro256plusplus.c))
- **`NoiseKit`** — Composable 3D procedural noise utilities (`Sendable`):
  - `Noise` — Core protocol for `Sendable` 3D noise sources (`get(_:_:_:)`)
  - `PerlinNoise` — 3D improved Perlin noise, supporting both Ken Perlin's original permutation table and custom seeded generators ([reference](https://cs.nyu.edu/~perlin/noise/))
  - `ScaledNoise` — Coordinate-scaling modifier (`scaled(by:)`)
  - `AmplifiedNoise` — Output-scaling modifier (`amplified(by:)`)
  - `FractalNoise` — Multi-octave fractal Brownian motion modifier (`fractal(octaves:lacunarity:gain:)`)
  - `MappedNoise` — Value-transforming modifier (`map(_:)`)
  - `SummedNoise` — Additive combination of two `Noise` sources (`+`)
- **`InterpolationKit`** — Interpolation functions and piecewise splines (`Sendable`):
  - `Interpolation` — Stateless interpolation helpers (`linear(from:to:at:)`) ([reference](https://paulbourke.net/miscellaneous/interpolation/))
  - `Spline` — Core protocol for `Sendable` 1D spline curves (`get(_:)`)
  - `LinearSpline` — Piecewise linear spline defined by `(x, y)` control points

## Requirements

- Swift 6.3+ (Swift 6 language mode)

## Installation

Add `RandomKit` to your `Package.swift` dependencies:

```swift
dependencies: [
    .package(url: "https://github.com/jamiemansfield/RandomKit", branch: "master"),
]
```

Then add the libraries you need to your target's dependencies:

```swift
.target(
    name: "YourTarget",
    dependencies: [
        .product(name: "RandomKit", package: "RandomKit"),
        .product(name: "NoiseKit", package: "RandomKit"),
        .product(name: "InterpolationKit", package: "RandomKit"),
    ]
),
```

## Usage

### Deterministic Random (`RandomKit`)

Both `Xoshiro256PlusPlus` and `SplitMix` conform to `RandomNumberGenerator`, so they work directly with the Swift standard library's `random(in:using:)`, `randomElement(using:)`, and `shuffled(using:)` APIs:

```swift
import RandomKit

var rng = Xoshiro256PlusPlus(seed: 42)

let roll = Int.random(in: 1...6, using: &rng)
let pick = ["a", "b", "c"].randomElement(using: &rng)
let rawBits = rng.next()
```

`SplitMix` can also be used directly when you want a minimal, fast 64-bit generator (or to seed other generators):

```swift
var splitMix = SplitMix(seed: 42)
let value = splitMix.next()
```

### Procedural Noise (`NoiseKit`)

Use `PerlinNoise()` for Ken Perlin's default permutation table, or `PerlinNoise(using:)` with any `RandomNumberGenerator` for deterministic seeded noise. Modifiers like `scaled(by:)`, `amplified(by:)`, `fractal(octaves:lacunarity:gain:)`, `map(_:)`, and `+` compose cleanly on top of any `Noise` source:

```swift
import NoiseKit
import RandomKit

// Default permutation table
let noise = PerlinNoise()
let value = noise.get(0.1, 0.2, 0.3)

// Seeded noise with fractal octaves, scaling, mapping, and layering
var rng = Xoshiro256PlusPlus(seed: 42)
let base = PerlinNoise(using: &rng)
let detail = PerlinNoise(using: &rng)

let terrain = base.fractal(octaves: 3).scaled(by: 0.01).map { $0 * $0 }.amplified(by: 64)
    + detail.fractal(octaves: 3).scaled(by: 0.05).amplified(by: 8)

let height = terrain.get(10, 0, 25)
```

### Interpolation & Splines (`InterpolationKit`)

Use `Interpolation` for direct interpolation between values, or `LinearSpline` to evaluate a piecewise linear curve across `(x, y)` control points:

```swift
import InterpolationKit

let mid = Interpolation.linear(from: 10, to: 20, at: 0.25) // 12.5

let spline = LinearSpline(points: [
    (0, 2),
    (10, 20),
    (20, 30),
])
let y = spline.get(5) // 11.0
```

## Licence

Licensed under the BSD 2-Clause License. See [LICENCE](LICENCE) for details.
