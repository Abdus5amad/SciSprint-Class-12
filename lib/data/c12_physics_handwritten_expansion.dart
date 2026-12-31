import 'c12_bio_handwritten_expansion.dart';

/// Extra rich, NCERT-based handwritten notebook study pages for all
/// **14 Class 12 Physics chapters** (Ch 01–14).
/// Covers derivations, solved numericals, SI units, dimensional formulas,
/// exam tips, and common mistakes.
const Map<String, List<ExtraNotebookPage>> physicsExtraNotebookPages = {
  'phy12_ch01': [
    ExtraNotebookPage(
      badge: '★ Coulomb & Field',
      title: 'Quantisation, Coulomb’s Law & Superposition',
      intro:
          'Electric charge is conserved, additive, and quantised in integer multiples of e = 1.6 × 10⁻¹⁹ C.',
      points: [
        'Quantisation: q = ±n e (minimum free charge on an electron or proton).',
        'Coulomb’s Law: F = (1 / 4πε₀) · |q1 q2| / r², where k = 1/(4πε₀) = 9 × 10⁹ N m² C⁻².',
        'In a dielectric medium of constant K: F_med = F_air / K.',
        'Electric field due to point charge: E = kq / r² (SI unit: N/C or V/m).',
        'Superposition principle: net force or field is the vector sum of individual contributions.',
      ],
      boxTitle: 'Solved Numerical (Charge Count)',
      boxLines: [
        '• How many electrons make 1 C of negative charge?',
        '  n = q / e = 1 / (1.6 × 10⁻¹⁹) = 6.25 × 10¹⁸ electrons.',
      ],
      examTip: 'Always state the SI unit (N m² C⁻² for k, C² N⁻¹ m⁻² for ε₀).',
    ),
    ExtraNotebookPage(
      badge: '★ Electric Dipole',
      title: 'Dipole Field, Torque & Potential Energy',
      intro:
          'An electric dipole consists of equal and opposite charges (+q, −q) separated by distance 2a.',
      points: [
        'Dipole moment p = q · 2a (vector directed from −q to +q); SI unit: C·m; dim: [M⁰L¹T¹A¹].',
        'Axial field (short dipole, r >> a): E_axial = 2kp / r³ (parallel to p).',
        'Equatorial field (short dipole, r >> a): E_eq = kp / r³ (antiparallel to p).',
        'Torque in uniform field: τ = p × E → τ = pE sinθ (maximum at 90°).',
        'Potential energy: U = −p · E = −pE cosθ (stable equilibrium at θ = 0°; unstable at 180°).',
      ],
      commonMistake: 'Electric field lines NEVER intersect and never form closed loops.',
    ),
    ExtraNotebookPage(
      badge: '★ Gauss’s Law',
      title: 'Gauss’s Law Applications (Board Derivations)',
      intro:
          'Electric flux through any closed Gaussian surface equals q_enclosed / ε₀.',
      points: [
        'Flux definition: ΦE = ∮ E · dA = E A cosθ (SI unit: N m² C⁻¹ or V·m).',
        'Infinite straight charged wire (linear density λ): E = λ / (2πε₀ r).',
        'Infinite plane sheet (surface density σ): E = σ / (2ε₀) — independent of distance r!',
        'Thin spherical shell of radius R: outside E = kq / r²; inside E = 0!',
      ],
      examTip: 'Inside a hollow charged conductor or shell, electric field is always identically zero (electrostatic shielding).',
    ),
  ],
  'phy12_ch02': [
    ExtraNotebookPage(
      badge: '★ Potential & Work',
      title: 'Electric Potential, Gradient & Dipole Potential',
      intro:
          'Electrostatic potential is a scalar quantity measuring work done per unit positive test charge.',
      points: [
        'Point charge potential: V = kq / r (SI unit: Volt = J/C).',
        'Relation between field and potential: E = −dV / dr (field points toward decreasing V).',
        'Dipole potential: V = kp cosθ / r² (zero on the equatorial plane θ = 90°!).',
        'Potential energy of 2 charges: U = k q1 q2 / r (positive for like charges, negative for unlike).',
      ],
      boxTitle: 'Solved Numerical (Work on Charge)',
      boxLines: [
        '• Work done moving 2 C from 10 V to 25 V:',
        '  W = q ΔV = 2 × (25 − 10) = 30 J.',
      ],
      examTip: 'Work done moving a charge anywhere on an equipotential surface is always zero.',
    ),
    ExtraNotebookPage(
      badge: '★ Capacitors',
      title: 'Parallel Plate Capacitor & Combinations',
      intro:
          'Capacitors store electrical energy in the uniform electric field between two conducting plates.',
      points: [
        'Parallel plate capacitor: C = ε₀ A / d (SI unit: Farad, F).',
        'With dielectric slab of thickness t (< d): C = ε₀ A / (d − t + t/K).',
        'Series combination: 1/Ceq = 1/C1 + 1/C2 (same charge Q on every capacitor).',
        'Parallel combination: Ceq = C1 + C2 (same voltage V across every capacitor).',
      ],
      commonMistake: 'Capacitor series/parallel formulas are the EXACT OPPOSITE of resistor formulas.',
    ),
    ExtraNotebookPage(
      badge: '★ Energy & Dielectrics',
      title: 'Energy Stored, Energy Density & Battery Cases',
      intro:
          'Board exams frequently ask what happens to Q, V, C, E, and U when a dielectric slab is inserted.',
      points: [
        'Energy stored: U = ½ CV² = Q² / (2C) = ½ QV.',
        'Energy density in vacuum: u = ½ ε₀ E² (J/m³).',
        'Battery DISCONNECTED: Q constant, C → KC, V → V/K, E → E/K, U → U/K.',
        'Battery CONNECTED: V constant, C → KC, Q → KQ, E unchanged, U → KU.',
      ],
      examTip: 'Always check first whether the battery remains CONNECTED (V constant) or DISCONNECTED (Q constant)!',
    ),
  ],
  'phy12_ch03': [
    ExtraNotebookPage(
      badge: '★ Drift & Ohm’s Law',
      title: 'Current, Drift Velocity & Mobility',
      intro:
          'Free electrons drift slowly opposite to the applied electric field, yet signals propagate near light speed.',
      points: [
        'Drift velocity: vd = (e E τ) / m (τ = relaxation time).',
        'Current relation: I = n e A vd; Current density: J = I / A = σ E.',
        'Mobility: μ = vd / E = e τ / m (SI unit: m² V⁻¹ s⁻¹).',
        'Resistivity ρ = m / (n e² τ) depends on material & temperature, NOT on wire dimensions!',
      ],
      boxTitle: 'Stretching a Wire Shortcut',
      boxLines: [
        '• If a wire is stretched to n times its length (constant volume):',
        '  New resistance R′ = n² R.',
      ],
      examTip: 'For metals, resistance rises with temperature (α > 0); for semiconductors, it drops (α < 0).',
    ),
    ExtraNotebookPage(
      badge: '★ Cells & EMF',
      title: 'Internal Resistance, EMF & Terminal Voltage',
      intro:
          'Real cells have internal resistance r that causes voltage drop inside the cell during current draw.',
      points: [
        'Discharging cell: V = E − I r (V < E). Charging cell: V = E + I r (V > E).',
        'Internal resistance formula: r = R (E/V − 1).',
        'Series cells (n identical): Eeq = nE, req = nr.',
        'Parallel cells (identical): Eeq = E, req = r / n.',
      ],
      commonMistake: 'Remember: terminal voltage V equals EMF E only when the cell is in an open circuit (I = 0).',
    ),
    ExtraNotebookPage(
      badge: '★ Kirchhoff & Bridge',
      title: 'Kirchhoff’s Laws & Wheatstone Bridge',
      intro:
          'Kirchhoff’s rules solve any multi-loop DC network systematically.',
      points: [
        'KCL (Junction Rule): ΣI_in = ΣI_out → based on conservation of CHARGE.',
        'KVL (Loop Rule): ΣΔV = 0 around any closed loop → based on conservation of ENERGY.',
        'Balanced Wheatstone bridge (Ig = 0): P / Q = R / S.',
        'Electric power: P = VI = I²R = V²/R (1 kWh = 3.6 × 10⁶ J).',
      ],
      examTip: 'Remember: KCL = charge conservation; KVL = energy conservation (classic 1-mark MCQ!).',
    ),
  ],
  'phy12_ch04': [
    ExtraNotebookPage(
      badge: '★ Lorentz Force',
      title: 'Magnetic Force on Moving Charge & Circular Path',
      intro:
          'A magnetic field exerts force perpendicular to velocity — it curves a charge’s path without changing speed.',
      points: [
        'Lorentz force: F = q(E + v × B). Magnetic force F_m = q v B sinθ.',
        'Work done by magnetic force is ZERO because F_m ⊥ v always (KE stays constant!).',
        'Circular path (θ = 90°): radius r = mv / (qB); time period T = 2πm / (qB).',
        'Frequency f = qB / (2πm) is completely independent of speed and radius!',
      ],
      boxTitle: 'Helical Path (0° < θ < 90°)',
      boxLines: [
        '• Radius r = mv sinθ / (qB)  |  Pitch = (v cosθ) × T.',
      ],
      examTip: 'If θ = 0° or 180°, magnetic force is zero and the charge moves undeflected in a straight line.',
    ),
    ExtraNotebookPage(
      badge: '★ Biot-Savart & Ampere',
      title: 'Magnetic Field Formulas (Wire, Loop, Solenoid)',
      intro:
          'Memorise these four standard Board formulas together to solve any numerical rapidly.',
      points: [
        'Biot-Savart law: dB = (μ₀ / 4π) · (I dl sinθ) / r² (μ₀/4π = 10⁻⁷ T·m/A).',
        'Centre of circular coil (N turns): B = (μ₀ N I) / (2R).',
        'Long straight wire at distance r: B = (μ₀ I) / (2π r).',
        'Inside ideal long solenoid: B = μ₀ n I (n = N/L turns per metre).',
      ],
      commonMistake: 'Field at the END of a long solenoid is HALF of the interior value: B_end = ½ μ₀ n I.',
    ),
    ExtraNotebookPage(
      badge: '★ Galvanometer',
      title: 'Parallel Currents & Galvanometer Conversion',
      intro:
          'Converting a sensitive moving coil galvanometer into an ammeter or voltmeter is a favourite derivation.',
      points: [
        'Force per unit length between parallel wires: F/L = (μ₀ I1 I2) / (2π d).',
        'Parallel currents ATTRACT; antiparallel currents REPEL.',
        'Ammeter: low shunt S in parallel → S = (Ig G) / (I − Ig).',
        'Voltmeter: high resistor R in series → R = (V / Ig) − G.',
      ],
      examTip: 'Ideal ammeter resistance = 0; ideal voltmeter resistance = ∞.',
    ),
  ],
  'phy12_ch05': [
    ExtraNotebookPage(
      badge: '★ Bar Magnet Dipole',
      title: 'Magnetic Dipole Moment & Torque',
      intro:
          'A bar magnet behaves analogously to an electric dipole, except isolated poles do not exist.',
      points: [
        'Magnetic dipole moment of current loop: m = N I A (SI unit: A·m² or J/T).',
        'Axial field of short bar magnet: B_axial = (μ₀ / 4π) · (2m / r³).',
        'Equatorial field: B_eq = (μ₀ / 4π) · (m / r³).',
        'Torque τ = mB sinθ; Potential energy U = −mB cosθ.',
      ],
      examTip: 'Magnetic field lines form CLOSED continuous loops (N→S outside, S→N inside).',
    ),
    ExtraNotebookPage(
      badge: '★ Gauss’s Law',
      title: 'Gauss’s Law for Magnetism & Magnetisation',
      intro:
          'Net magnetic flux through any closed surface is always zero because monopoles do not exist.',
      points: [
        'Gauss’s law: ∮ B · dA = 0.',
        'Magnetisation M = magnetic moment per unit volume (A/m).',
        'Magnetic intensity H = B₀ / μ₀ (A/m).',
        'Relation: B = μ₀ (H + M) and μr = 1 + χ (where χ = M / H).',
      ],
      commonMistake: 'Susceptibility χ is dimensionless — do not assign it a unit!',
    ),
    ExtraNotebookPage(
      badge: '★ Magnetic Materials',
      title: 'Diamagnetic vs Paramagnetic vs Ferromagnetic',
      intro:
          'Compare susceptibility, permeability, temperature response, and examples in one neat sheet.',
      points: [
        'Diamagnetic: −1 ≤ χ < 0, μr < 1, weakly repelled, temp-independent (Bi, Cu, Au, H2O, Si).',
        'Paramagnetic: 0 < χ small, μr > 1, weakly attracted, follows Curie’s Law χ = C/T (Al, Na, O2, Pt).',
        'Ferromagnetic: χ >> 1 (hundreds/thousands), strongly attracted, domains align (Fe, Co, Ni, Gd).',
        'Above Curie temperature, ferromagnetic material transforms into paramagnetic.',
      ],
      examTip: 'Superconductors are perfect diamagnets (χ = −1, μr = 0 — Meissner effect).',
    ),
  ],
  'phy12_ch06': [
    ExtraNotebookPage(
      badge: '★ Faraday & Lenz',
      title: 'Magnetic Flux, Faraday’s & Lenz’s Laws',
      intro:
          'Whenever magnetic flux linked with a circuit changes, an EMF is induced to oppose the change.',
      points: [
        'Magnetic flux: ΦB = B · A = B A cosθ (SI unit: Weber, Wb = T·m²).',
        'Faraday’s Law: e = −N (dΦB / dt).',
        'Induced charge: q = ΔΦ / R (independent of how fast the flux changes!).',
        'Lenz’s Law (minus sign) directly expresses conservation of ENERGY.',
      ],
      boxTitle: 'Solved Numerical (Induced EMF)',
      boxLines: [
        '• A 100-turn coil sees flux drop by 0.04 Wb in 0.2 s:',
        '  |e| = 100 × (0.04 / 0.2) = 20 V.',
      ],
      examTip: 'In ΦB = B A cosθ, θ is the angle between B and the NORMAL to the area.',
    ),
    ExtraNotebookPage(
      badge: '★ Motional EMF',
      title: 'Motional EMF & Rotating Rod Formula',
      intro:
          'Moving a conductor across magnetic field lines induces an EMF via the Lorentz force on free electrons.',
      points: [
        'Straight rod of length l moving at speed v ⊥ B: e = B l v.',
        'Induced current in closed loop of resistance R: I = B l v / R.',
        'Mechanical power required to pull rod: P = F v = (B² l² v²) / R.',
        'Rod rotating about one end with angular speed ω: e = ½ B ω l².',
      ],
      commonMistake: 'When a rod moves parallel to B (v ∥ B), motional EMF is identically zero.',
    ),
    ExtraNotebookPage(
      badge: '★ Inductance',
      title: 'Self-Inductance, Mutual Inductance & Energy',
      intro:
          'Inductors oppose rapid changes in current and store energy inside their magnetic field.',
      points: [
        'Self-inductance: Φ = L I; e = −L (dI/dt); SI unit: Henry (H).',
        'Long solenoid: L = μ₀ n² A l = (μ₀ N² A) / l.',
        'Mutual inductance of coaxial solenoids: M = μ₀ n1 n2 A l.',
        'Magnetic energy stored: U = ½ L I²; energy density u = B² / (2μ₀).',
      ],
      examTip: 'Inserting a soft iron core multiplies L by its relative permeability μr.',
    ),
  ],
  'phy12_ch07': [
    ExtraNotebookPage(
      badge: '★ RMS & Reactance',
      title: 'AC Signals, RMS Values & Pure Elements (R, L, C)',
      intro:
          'Alternating voltages and currents reverse periodically; RMS values determine heating power.',
      points: [
        'I = I₀ sin(ωt); V = V₀ sin(ωt); I_rms = I₀ / √2 ≈ 0.707 I₀; V_rms = V₀ / √2.',
        'Pure resistor (R): V and I are IN PHASE (φ = 0°).',
        'Pure inductor (L): XL = ωL = 2πfL; Voltage LEADS current by 90°.',
        'Pure capacitor (C): XC = 1/(ωC) = 1/(2πfC); Current LEADS voltage by 90°.',
      ],
      boxTitle: 'Indian Mains Supply',
      boxLines: [
        '• V_rms = 220 V, f = 50 Hz → Peak voltage V₀ = 220√2 ≈ 311 V.',
      ],
      examTip: 'For DC (f = 0): XL = 0 (inductor acts as short circuit), XC = ∞ (capacitor blocks DC).',
    ),
    ExtraNotebookPage(
      badge: '★ Series LCR',
      title: 'Impedance, Phase Angle, Resonance & Q-Factor',
      intro:
          'Phasor addition combines VR, VL, and VC to find total impedance and resonant tuning.',
      points: [
        'Impedance: Z = √(R² + (XL − XC)²).',
        'Phase angle: tanφ = (XL − XC) / R.',
        'Resonance condition: XL = XC → ω₀ = 1/√(LC) → f₀ = 1 / (2π√(LC)).',
        'At resonance: Z = R (minimum), I = I_max, φ = 0°, power factor cosφ = 1.',
        'Quality factor (sharpness): Q = (1/R) √(L/C) = ω₀L / R.',
      ],
      commonMistake: 'In a series LCR circuit, VL and VC individually can EXCEED the source voltage V at resonance.',
    ),
    ExtraNotebookPage(
      badge: '★ Power & Transformer',
      title: 'AC Power, Wattless Current & Transformers',
      intro:
          'Transformers step AC voltages up or down efficiently for long-distance power grids.',
      points: [
        'Average power: P = V_rms I_rms cosφ (power factor cosφ = R / Z).',
        'Pure L or C draws wattless current (φ = 90° → cosφ = 0 → P_avg = 0).',
        'Ideal transformer: Vs / Vp = Ns / Np = Ip / Is (works ONLY on AC!).',
        'Losses: flux leakage, copper loss (I²R), eddy currents (laminated core), hysteresis (soft iron core).',
      ],
      examTip: 'High-voltage transmission reduces I (since P = VI), slashing I²R line heat losses!',
    ),
  ],
  'phy12_ch08': [
    ExtraNotebookPage(
      badge: '★ Maxwell Equations',
      title: 'Displacement Current & Consistency of Ampere’s Law',
      intro:
          'Maxwell introduced displacement current to explain magnetic fields between charging capacitor plates.',
      points: [
        'Displacement current: Id = ε₀ (dΦE / dt).',
        'Inside charging capacitor: conduction current Ic = 0, yet Id = Ic of the outer wires!',
        'Modified Ampere-Maxwell law: ∮ B · dl = μ₀ (Ic + ε₀ dΦE/dt).',
      ],
      examTip: 'A changing electric field produces a magnetic field, just as a changing magnetic field produces an electric field.',
    ),
    ExtraNotebookPage(
      badge: '★ Wave Properties',
      title: 'Transverse Nature, Speed, Energy & Momentum',
      intro:
          'EM waves require no material medium and propagate at the speed of light c in vacuum.',
      points: [
        'E ⊥ B ⊥ propagation direction (direction = E × B).',
        'Speed in vacuum: c = 1 / √(μ₀ ε₀) = 3 × 10⁸ m/s.',
        'Field ratio: E₀ / B₀ = c. Speed in medium: v = c / √(μr εr).',
        'Average energy density shared equally: u_E = u_B; Momentum transferred p = U / c (total absorption).',
      ],
      commonMistake: 'EM waves are uncharged, so they are NOT deflected by electric or magnetic fields.',
    ),
    ExtraNotebookPage(
      badge: '★ EM Spectrum',
      title: 'Complete EM Spectrum & Uses Cheatsheet',
      intro:
          'Memorise exact wavelength order and one real-world application for every band.',
      points: [
        'Radio waves (>0.1 m): TV/AM/FM radio broadcasting.',
        'Microwaves (0.1 m – 1 mm): radar, microwave ovens (water resonance).',
        'Infrared (1 mm – 700 nm): heat therapy, TV remotes, greenhouse effect.',
        'Visible (700–400 nm) & UV (400–1 nm): UV used in LASIK & water purifiers (absorbed by ozone).',
        'X-rays (bone imaging) & Gamma rays (<10⁻³ nm, cancer radiotherapy).',
      ],
      examTip: 'Frequency increases & wavelength decreases from Radio → Gamma (c = νλ).',
    ),
  ],
  'phy12_ch09': [
    ExtraNotebookPage(
      badge: '★ Mirrors & Lenses',
      title: 'Mirror Formula, Lens Formula & Lens Maker’s Formula',
      intro:
          'Follow the New Cartesian sign convention strictly to avoid sign errors in Board numericals.',
      points: [
        'Mirror formula: 1/v + 1/u = 1/f; Magnification m = −v / u.',
        'Lens formula: 1/v − 1/u = 1/f; Magnification m = +v / u.',
        'Lens Maker’s formula: 1/f = (n − 1) (1/R1 − 1/R2).',
        'Power of lens: P = 1 / f(m) (SI unit: Dioptre, D); in contact: P = P1 + P2.',
      ],
      boxTitle: 'Solved Numerical (Convex Lens Power)',
      boxLines: [
        '• Focal length f = +25 cm = +0.25 m → P = 1 / 0.25 = +4 D.',
      ],
      examTip: 'Convex lens/mirror → f is POSITIVE; concave lens/mirror → f is NEGATIVE.',
    ),
    ExtraNotebookPage(
      badge: '★ Refraction & TIR',
      title: 'Snell’s Law, Total Internal Reflection & Prisms',
      intro:
          'Light travelling from denser to rarer medium reflects totally when angle of incidence exceeds ic.',
      points: [
        'Snell’s law: n1 sin i = n2 sin r; refractive index n = c / v.',
        'Critical angle: sin(ic) = 1 / n (conditions: denser → rarer AND i > ic).',
        'Applications of TIR: optical fibres, sparkling diamond, mirage, total reflecting prisms.',
        'Prism at minimum deviation: n = sin((A + Dm)/2) / sin(A/2).',
      ],
      commonMistake: 'TIR can NEVER occur when light travels from a rarer to a denser medium.',
    ),
    ExtraNotebookPage(
      badge: '★ Optical Instruments',
      title: 'Compound Microscope & Astronomical Telescope',
      intro:
          'Compare magnifying power formulas at normal adjustment (image at ∞) and near point (D = 25 cm).',
      points: [
        'Simple microscope: m = 1 + D/f (at D); m = D/f (at ∞).',
        'Compound microscope: m = (L / fo) × (D / fe) (objective has small fo & aperture).',
        'Astronomical telescope (normal adjustment): m = fo / fe; tube length L = fo + fe.',
        'Reflecting telescope (Cassegrain): eliminates chromatic & spherical aberration using parabolic mirror.',
      ],
      examTip: 'Telescope requires LARGE focal length objective (fo); microscope requires SMALL fo.',
    ),
  ],
  'phy12_ch10': [
    ExtraNotebookPage(
      badge: '★ Huygens Principle',
      title: 'Wavefronts & Laws of Reflection/Refraction',
      intro:
          'Every point on a primary wavefront acts as a source of secondary wavelets spreading at speed v.',
      points: [
        'Point source → spherical wavefront; Line source → cylindrical; Distant star → plane wavefront.',
        'Huygens principle proves both ∠i = ∠r and Snell’s law n2/n1 = v1/v2 = λ1/λ2.',
        'When light enters a denser medium, speed & wavelength decrease, but FREQUENCY stays unchanged!',
      ],
      examTip: 'Frequency is determined strictly by the source — it never changes across media.',
    ),
    ExtraNotebookPage(
      badge: '★ YDSE Interference',
      title: 'Young’s Double Slit Formula & Intensity',
      intro:
          'Coherent sources produce equally spaced bright and dark interference fringes on the screen.',
      points: [
        'Constructive (bright): Δx = nλ (φ = 2nπ). Destructive (dark): Δx = (2n+1)λ/2 (φ = (2n+1)π).',
        'Fringe width: β = λD / d (same for all bright & dark fringes).',
        'Resultant intensity: I = I1 + I2 + 2√(I1 I2) cosφ = 4I₀ cos²(φ/2) when I1 = I2 = I₀.',
        'Intensity ratio: I_max / I_min = (a1 + a2)² / (a1 − a2)².',
      ],
      commonMistake: 'Two independent filament bulbs can never produce sustained interference (incoherent).',
    ),
    ExtraNotebookPage(
      badge: '★ Diffraction & Polarisation',
      title: 'Single-Slit Diffraction vs Interference & Malus’s Law',
      intro:
          'Polarisation proves light waves are transverse electromagnetic vibrations.',
      points: [
        'Single-slit diffraction minima: a sinθ = nλ (n = ±1, ±2...).',
        'Central maximum width: W = 2λD / a (TWICE as wide as secondary maxima!).',
        'Malus’s law: I = I₀ cos²θ (unpolarised light through first polariser becomes I₀ / 2!).',
        'Brewster’s law: n = tan(ip) (reflected & refracted rays are perpendicular).',
      ],
      examTip: 'Sound waves are longitudinal — they show diffraction and interference, NEVER polarisation.',
    ),
  ],
  'phy12_ch11': [
    ExtraNotebookPage(
      badge: '★ Photon Properties',
      title: 'Einstein’s Quantum Picture of Light',
      intro:
          'Light energy arrives in discrete, massless, neutral quanta called photons.',
      points: [
        'Photon energy: E = hν = hc / λ (h = 6.63 × 10⁻³⁴ J·s).',
        'Shortcut formula: E (in eV) ≈ 1240 / λ(nm).',
        'Photon momentum: p = h / λ = E / c; rest mass = 0.',
        'Photons are unaffected by electric and magnetic fields.',
      ],
      examTip: '1 eV = 1.6 × 10⁻¹⁹ J.',
    ),
    ExtraNotebookPage(
      badge: '★ Photoelectric Laws',
      title: 'Einstein’s Equation & Experimental Observations',
      intro:
          'One photon ejects at most one photoelectron instantaneously with no classical time lag.',
      points: [
        'Equation: K_max = e V₀ = hν − Φ₀ (where Φ₀ = hν₀ is work function).',
        'Intensity ∝ photoelectric current (more photons → more electrons per second).',
        'Frequency ν controls K_max and stopping potential V₀ (linear graph!).',
        'Below threshold frequency ν₀, zero electrons escape regardless of brightness.',
      ],
      commonMistake: 'Increasing light intensity does NOT increase the maximum speed of emitted electrons.',
    ),
    ExtraNotebookPage(
      badge: '★ Matter Waves',
      title: 'de Broglie Wavelength & Numericals',
      intro:
          'Every moving particle possesses a wave-like wavelength inversely proportional to its momentum.',
      points: [
        'de Broglie formula: λ = h / p = h / (mv) = h / √(2mK).',
        'For charge q accelerated by V volts: λ = h / √(2mqV).',
        'Electron shortcut: λ (in Å) = 12.27 / √V (or 1.227 / √V nm).',
      ],
      boxTitle: 'Solved Numerical (Electron at 100 V)',
      boxLines: [
        '• λ = 1.227 / √100 = 1.227 / 10 = 0.1227 nm (1.23 Å).',
      ],
      examTip: 'If a proton and electron have the same KE, the lighter electron has the LONGER de Broglie wavelength.',
    ),
  ],
  'phy12_ch12': [
    ExtraNotebookPage(
      badge: '★ Alpha Scattering',
      title: 'Rutherford Model & Distance of Closest Approach',
      intro:
          'Geiger-Marsden gold-foil experiment revealed a tiny, dense, positively charged nucleus.',
      points: [
        'Most α-particles passed straight through → atom is mostly empty space.',
        'Tiny fraction (~1 in 8000) rebounded at ~180° → compact heavy positive core.',
        'Distance of closest approach: r₀ = (1/4πε₀) · (2 Z e²) / K.',
        'Impact parameter b = 0 corresponds to head-on collision (θ = 180°).',
      ],
      examTip: 'Rutherford could not explain why accelerating electrons do not spiral into the nucleus.',
    ),
    ExtraNotebookPage(
      badge: '★ Bohr Postulates',
      title: 'Radius, Velocity & Energy of Hydrogen Orbits',
      intro:
          'Quantised angular momentum restricts electrons to stable non-radiating stationary orbits.',
      points: [
        'Quantisation: L = mvr = n h / (2π) (n = 1, 2, 3...).',
        'Radius: rn = 0.53 n² Å (rn ∝ n²). Velocity: vn ∝ 1 / n.',
        'Total energy: En = −13.6 / n² eV (n=1: −13.6, n=2: −3.4, n=3: −1.51, n=4: −0.85 eV).',
        'Energy relation: KE = −E = +13.6/n² eV; PE = 2E = −27.2/n² eV.',
      ],
      commonMistake: 'Always check the sign: PE is negative and TWICE the magnitude of total energy E.',
    ),
    ExtraNotebookPage(
      badge: '★ Spectral Series',
      title: 'Hydrogen Emission Series & Rydberg Formula',
      intro:
          'Electrons jumping from higher n2 to lower n1 emit photons of exact discrete wavelengths.',
      points: [
        'Rydberg formula: 1 / λ = R (1/n1² − 1/n2²), R = 1.097 × 10⁷ m⁻¹.',
        'Lyman (n1=1): UV | Balmer (n1=2): Visible | Paschen (n1=3): IR.',
        'Brackett (n1=4) & Pfund (n1=5): Infrared region.',
        'Maximum emission lines from state n to ground = n(n − 1) / 2.',
      ],
      examTip: 'Shortest wavelength of any series comes from n2 = ∞; longest comes from n2 = n1 + 1.',
    ),
  ],
  'phy12_ch13': [
    ExtraNotebookPage(
      badge: '★ Size & Density',
      title: 'Nuclear Radius, Density & Isotopes/Isobars',
      intro:
          'Atomic nuclei pack almost all atomic mass into a femtometre-scale volume of constant density.',
      points: [
        'Nuclear radius: R = R₀ A^(1/3), where R₀ ≈ 1.2 fm (1 fm = 10⁻¹⁵ m).',
        'Nuclear density: ρ ≈ 2.3 × 10¹⁷ kg/m³ — INDEPENDENT of mass number A!',
        'Isotopes: same Z, different A. Isobars: same A, different Z. Isotones: same (A − Z).',
      ],
      boxTitle: 'Quick Ratio Formula',
      boxLines: [
        '• Radius ratio: R1 / R2 = (A1 / A2)^(1/3).  |  Density ratio: ρ1 / ρ2 = 1 : 1.',
      ],
      examTip: 'Because volume V ∝ R³ ∝ A and mass M ∝ A, A cancels out in density!',
    ),
    ExtraNotebookPage(
      badge: '★ Binding Energy',
      title: 'Mass Defect, Binding Energy & Stability Curve',
      intro:
          'The missing mass when nucleons bind converts directly into energy via E = Δm c².',
      points: [
        '1 u (atomic mass unit) = 1.66 × 10⁻²⁷ kg ≈ 931.5 MeV/c².',
        'Mass defect: Δm = [Z mp + (A − Z) mn] − M_nucleus.',
        'Total binding energy: BE = Δm × 931.5 MeV.',
        'BE/A peaks at ⁵⁶Fe (~8.75 MeV/nucleon) — highest nuclear stability!',
      ],
      commonMistake: 'Higher binding energy PER NUCLEON (not total BE) determines stability.',
    ),
    ExtraNotebookPage(
      badge: '★ Forces & Reactions',
      title: 'Strong Nuclear Force, Fission & Fusion',
      intro:
          'Both splitting heavy nuclei and fusing light nuclei move products closer to the ⁵⁶Fe stability peak.',
      points: [
        'Nuclear force: strongest in nature, short-range (~2 fm), charge-independent (p-p = p-n = n-n), saturates.',
        'Fission: heavy nucleus (²³⁵U) absorbs slow neutron → splits into medium nuclei + neutrons + ~200 MeV.',
        'Fusion: light nuclei (⁴H → ⁴He) fuse at ultra-high temperature (Sun & stars; thermonuclear).',
        'Q-value: Q = (m_reactants − m_products) × 931.5 MeV.',
      ],
      examTip: 'Fusion releases more energy per unit mass than fission and produces far less radioactive waste.',
    ),
  ],
  'phy12_ch14': [
    ExtraNotebookPage(
      badge: '★ Energy Bands',
      title: 'Conductors, Semiconductors & Insulators + Doping',
      intro:
          'The forbidden energy gap Eg between valence and conduction bands classifies all solids.',
      points: [
        'Conductors (metals): Eg ≈ 0 (overlapping bands).',
        'Semiconductors: Eg < 3 eV (Si = 1.1 eV, Ge = 0.7 eV). Insulators: Eg > 3 eV.',
        'Intrinsic pure semiconductor: ne = nh = ni; Mass-action law: ne · nh = ni².',
        'n-type: pentavalent donor (P, As, Sb) → electrons majority. p-type: trivalent acceptor (B, Al, In) → holes majority.',
      ],
      examTip: 'Both n-type and p-type semiconductors remain ELECTRICALLY NEUTRAL overall.',
    ),
    ExtraNotebookPage(
      badge: '★ p-n Junction',
      title: 'Depletion Region, Forward & Reverse Biasing',
      intro:
          'A p-n junction behaves as a one-way valve for electric current.',
      points: [
        'Depletion region contains immobile ions (positive on n-side, negative on p-side) creating barrier potential (~0.7 V Si, ~0.3 V Ge).',
        'Forward bias (p→+, n→−): lowers barrier, narrows depletion → large majority-carrier current.',
        'Reverse bias (p→−, n→+): raises barrier, widens depletion → tiny minority leakage current.',
      ],
      commonMistake: 'When temperature rises, semiconductor resistance DECREASES (more electron-hole pairs break free).',
    ),
    ExtraNotebookPage(
      badge: '★ Rectifiers',
      title: 'Half-Wave & Full-Wave Rectifiers',
      intro:
          'Diode rectifiers convert bidirectional AC into unidirectional pulsating DC.',
      points: [
        'Half-wave rectifier (1 diode): conducts only positive half-cycles → output ripple frequency = f.',
        'Full-wave rectifier (2 diodes + centre-tap transformer): conducts both half-cycles → output frequency = 2f.',
        'Capacitor filter connected in parallel smooths pulsating DC into steady DC.',
      ],
      boxTitle: 'Quick Frequency Check',
      boxLines: [
        '• Input AC = 50 Hz → Half-wave output = 50 Hz | Full-wave output = 100 Hz.',
      ],
      examTip: 'Always sketch both input AC sine wave and output rectified waveforms neatly for full marks.',
    ),
  ],
};
