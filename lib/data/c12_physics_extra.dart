import '../models/bio_models.dart';

/// Remaining Class 12 NCERT/CBSE rationalised Physics chapters
/// (Ch 2, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14).
const List<BioChapter> class12PhysicsExtraChapters = [
  BioChapter(
    id: 'phy12_ch02',
    subject: BioSubject.physics,
    ncertNumber: 2,
    unitLabel: 'Unit I · Electrostatics',
    title: 'Electrostatic Potential and Capacitance',
    subtitle: 'Potential, Equipotential Surfaces, Capacitors & Dielectric Energy',
    iconName: 'battery_charging_full',
    accentColorValue: 0xFFA855F7,
    onePageSummary: [
      'Potential due to point charge: V = kq / r (scalar). Relation with field: E = −dV / dr.',
      'Dipole potential: V = kp cosθ / r² (zero on equatorial plane!).',
      'Parallel plate capacitor: C = ε0 A / d; with dielectric constant K: C\' = K C.',
      'Series: 1/Ceq = 1/C1 + 1/C2; Parallel: Ceq = C1 + C2.',
      'Energy stored: U = ½ CV² = Q² / (2C) = ½ QV; energy density u = ½ ε0 E².',
    ],
    topics: [
      BioTopic(
        id: 'phy12_ch02_t01',
        chapterId: 'phy12_ch02',
        subject: BioSubject.physics,
        number: 1,
        title: 'Potential, Equipotential Surfaces & Capacitors',
        intro:
            'Electrostatic potential quantifies work done per unit positive test charge, while capacitors store energy inside electric fields.',
        learningObjectives: [
          'Relate electric field and potential gradient (E = −dV/dr).',
          'Calculate capacitance and stored energy with and without dielectrics.',
        ],
        quickNotes: [
          'Work done moving a charge along an equipotential surface is always zero.',
          'Electric field lines are always perpendicular to equipotential surfaces and point from high V to low V.',
          'Inserting a dielectric slab with battery DISCONNECTED: Q constant, C increases (K times), V decreases (1/K), U decreases (1/K).',
          'Inserting a dielectric slab with battery CONNECTED: V constant, C increases (K times), Q increases (K times), U increases (K times).',
        ],
        coreConcept:
            'Two equipotential surfaces can never intersect, because at the point of intersection there would be two different values of electric potential.',
        definitions: [
          BioDefinition('Equipotential Surface', 'Surface on which electrostatic potential has the same value at every point.'),
          BioDefinition('Capacitance', 'Ratio of charge stored on a conductor to the rise in its potential: C = Q / V (SI unit: Farad).'),
        ],
        examPoints: [
          'Electrostatic potential on the equatorial line of a dipole is ZERO, though E ≠ 0.',
        ],
        commonMistakes: [
          'Reversing series/parallel capacitor formulas with resistor formulas.',
        ],
        questions: [
          BioQuestion(
            id: 'q_p12_2_1',
            topicId: 'phy12_ch02_t01',
            chapterId: 'phy12_ch02',
            subject: BioSubject.physics,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'The electrostatic potential on the equatorial plane of an electric dipole is:',
            options: ['kp/r²', '2kp/r²', 'Zero', 'Infinite'],
            correctIndex: 2,
            answer: 'Zero',
            explanation: 'Since θ = 90°, V = kp cos(90°)/r² = 0.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_p12_2_1',
            topicId: 'phy12_ch02_t01',
            chapterId: 'phy12_ch02',
            subject: BioSubject.physics,
            front: 'Write three expressions for energy stored in a capacitor.',
            back: 'U = ½ CV² = Q² / (2C) = ½ QV',
          ),
        ],
        estimatedMinutes: 8,
      ),
    ],
  ),
  BioChapter(
    id: 'phy12_ch04',
    subject: BioSubject.physics,
    ncertNumber: 4,
    unitLabel: 'Unit III · Magnetism',
    title: 'Moving Charges and Magnetism',
    subtitle: 'Biot-Savart, Ampere\'s Law, Lorentz Force & Galvanometer',
    iconName: 'explore',
    accentColorValue: 0xFFA855F7,
    onePageSummary: [
      'Lorentz force: F = q(E + v × B). Magnetic force does NO work on a moving charge (F ⊥ v).',
      'Biot-Savart law: dB = (μ0 / 4π) · (I dl sinθ) / r².',
      'Field at centre of circular loop: B = μ0 I / (2R). Inside long solenoid: B = μ0 n I.',
      'Ampere\'s circuital law: ∮ B · dl = μ0 I_enclosed.',
      'Galvanometer → Ammeter (small shunt S in parallel); Galvanometer → Voltmeter (large R in series).',
    ],
    topics: [
      BioTopic(
        id: 'phy12_ch04_t01',
        chapterId: 'phy12_ch04',
        subject: BioSubject.physics,
        number: 1,
        title: 'Biot-Savart Law, Lorentz Force & Galvanometer Conversion',
        intro:
            'Moving charges and electric currents generate magnetic fields governed by Biot-Savart and Ampere\'s laws.',
        learningObjectives: [
          'Calculate force between two parallel current-carrying conductors.',
          'Convert a moving coil galvanometer into an ammeter or voltmeter.',
        ],
        quickNotes: [
          'Force per unit length between parallel currents: F/L = (μ0 I1 I2) / (2π d) — parallel currents ATTRACT, antiparallel REPEL.',
          'Torque on a current loop in uniform B: τ = N B I A sinθ.',
          'Radius of circular path in uniform B: r = mv / (qB); frequency f = qB / (2πm) (independent of speed!).',
          'Shunt resistance for ammeter: S = Ig G / (I − Ig); series resistance for voltmeter: R = (V / Ig) − G.',
        ],
        coreConcept:
            'An ideal ammeter has zero resistance, while an ideal voltmeter has infinite resistance.',
        definitions: [
          BioDefinition('1 Ampere', 'Constant current that produces a force of 2 × 10⁻⁷ N/m between two infinitely long parallel wires 1 m apart in vacuum.'),
        ],
        examPoints: [
          'Parallel currents attract; antiparallel currents repel (opposite to like charges!).',
        ],
        commonMistakes: [
          'Forgetting that magnetic field cannot change the speed or kinetic energy of a charged particle.',
        ],
        questions: [
          BioQuestion(
            id: 'q_p12_4_1',
            topicId: 'phy12_ch04_t01',
            chapterId: 'phy12_ch04',
            subject: BioSubject.physics,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'To convert a galvanometer into an ammeter, we connect:',
            options: [
              'Low resistance in parallel',
              'High resistance in series',
              'Low resistance in series',
              'High resistance in parallel',
            ],
            correctIndex: 0,
            answer: 'Low resistance in parallel',
            explanation: 'A small shunt resistor S in parallel bypasses excess current and lowers total meter resistance.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_p12_4_1',
            topicId: 'phy12_ch04_t01',
            chapterId: 'phy12_ch04',
            subject: BioSubject.physics,
            front: 'Write the magnetic field inside an ideal long solenoid.',
            back: 'B = μ0 n I  (n = turns per unit length)',
          ),
        ],
        estimatedMinutes: 8,
      ),
    ],
  ),
  BioChapter(
    id: 'phy12_ch05',
    subject: BioSubject.physics,
    ncertNumber: 5,
    unitLabel: 'Unit III · Magnetism',
    title: 'Magnetism and Matter',
    subtitle: 'Bar Magnet Dipole, Gauss\'s Law & Dia/Para/Ferromagnetism',
    iconName: 'compass_calibration',
    accentColorValue: 0xFFA855F7,
    onePageSummary: [
      'Magnetic field lines form CLOSED continuous loops (no magnetic monopoles exist!).',
      'Gauss\'s law for magnetism: ∮ B · dA = 0.',
      'Torque on bar magnet: τ = mB sinθ; potential energy U = −mB cosθ.',
      'Relative permeability & susceptibility: μr = 1 + χ.',
      'Diamagnetic (χ < 0, Bi, Cu, water); Paramagnetic (0 < χ small, Al, O2, Na); Ferromagnetic (χ >> 1, Fe, Co, Ni).',
    ],
    topics: [
      BioTopic(
        id: 'phy12_ch05_t01',
        chapterId: 'phy12_ch05',
        subject: BioSubject.physics,
        number: 1,
        title: 'Magnetic Materials & Dipole Properties',
        intro:
            'Matter responds differently to external magnetic fields depending on unpaired electron spins and domain alignment.',
        learningObjectives: [
          'Compare diamagnetic, paramagnetic, and ferromagnetic substances.',
          'Apply Gauss\'s law for magnetism.',
        ],
        quickNotes: [
          'Diamagnetic substances are weakly repelled by magnets and are temperature-independent.',
          'Paramagnetic susceptibility follows Curie\'s Law: χ = C / T.',
          'Ferromagnetic materials form magnetic domains and become paramagnetic above the Curie temperature.',
        ],
        coreConcept:
            'Because isolated magnetic poles do not exist, the net magnetic flux through any closed surface is always identically zero.',
        definitions: [
          BioDefinition('Magnetic Susceptibility (χ)', 'Dimensionless ratio of magnetisation intensity (M) to magnetising field (H): χ = M / H.'),
        ],
        examPoints: [
          'Know χ sign and one example each for Dia, Para, and Ferromagnetic materials.',
        ],
        commonMistakes: [
          'Saying magnetic field lines start at North and end at South — inside the magnet they run from South to North, forming closed loops.',
        ],
        questions: [
          BioQuestion(
            id: 'q_p12_5_1',
            topicId: 'phy12_ch05_t01',
            chapterId: 'phy12_ch05',
            subject: BioSubject.physics,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Magnetic susceptibility χ is NEGATIVE for which material?',
            options: ['Diamagnetic', 'Paramagnetic', 'Ferromagnetic', 'Superparamagnetic'],
            correctIndex: 0,
            answer: 'Diamagnetic',
            explanation: 'Diamagnetic substances oppose the applied field slightly, so χ < 0 (μr < 1).',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_p12_5_1',
            topicId: 'phy12_ch05_t01',
            chapterId: 'phy12_ch05',
            subject: BioSubject.physics,
            front: 'State Gauss\'s law for magnetism.',
            back: '∮ B · dA = 0  (no isolated magnetic monopoles).',
          ),
        ],
        estimatedMinutes: 6,
      ),
    ],
  ),
  BioChapter(
    id: 'phy12_ch06',
    subject: BioSubject.physics,
    ncertNumber: 6,
    unitLabel: 'Unit IV · EMI & AC',
    title: 'Electromagnetic Induction',
    subtitle: 'Faraday\'s Law, Lenz\'s Law, Motional EMF & Inductance',
    iconName: 'electric_bolt',
    accentColorValue: 0xFFA855F7,
    onePageSummary: [
      'Faraday\'s Law: e = −N (dΦB / dt). Negative sign expresses Lenz\'s law.',
      'Lenz\'s Law is a direct consequence of conservation of energy.',
      'Motional EMF of rod moving perpendicular to B: e = B l v.',
      'Self-inductance: Φ = L I, e = −L (dI/dt), solenoid L = μ0 n² A l, energy U = ½ L I².',
      'AC Generator output: e = N B A ω sin(ωt) = e0 sin(ωt).',
    ],
    topics: [
      BioTopic(
        id: 'phy12_ch06_t01',
        chapterId: 'phy12_ch06',
        subject: BioSubject.physics,
        number: 1,
        title: 'Faraday-Lenz Laws, Motional EMF & Inductance',
        intro:
            'Changing magnetic flux through a circuit induces an electromotive force that opposes the very change causing it.',
        learningObjectives: [
          'Determine induced current direction using Lenz\'s law.',
          'Compute self-inductance energy U = ½ LI² and motional EMF.',
        ],
        quickNotes: [
          'Magnetic flux ΦB = B · A = B A cosθ (SI unit: Weber, Wb).',
          'SI unit of self- and mutual inductance: Henry (H = Wb/A).',
          'Mutual inductance of two long coaxial solenoids: M = μ0 n1 n2 A l.',
        ],
        coreConcept:
            'Lenz\'s law ensures we cannot obtain free electrical energy without doing mechanical work against the opposing magnetic force.',
        definitions: [
          BioDefinition('Lenz\'s Law', 'Polarity of induced EMF tends to produce a current that opposes the change in magnetic flux producing it.'),
        ],
        examPoints: [
          'Always state "conservation of energy" when asked for the physical basis of Lenz\'s law.',
        ],
        commonMistakes: [
          'Forgetting the cosine factor cosθ between B and area normal A in ΦB = B A cosθ.',
        ],
        questions: [
          BioQuestion(
            id: 'q_p12_6_1',
            topicId: 'phy12_ch06_t01',
            chapterId: 'phy12_ch06',
            subject: BioSubject.physics,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Lenz\'s law is a consequence of the law of conservation of:',
            options: ['Charge', 'Momentum', 'Energy', 'Mass'],
            correctIndex: 2,
            answer: 'Energy',
            explanation: 'Mechanical work done against the opposing magnetic force converts into electrical energy.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_p12_6_1',
            topicId: 'phy12_ch06_t01',
            chapterId: 'phy12_ch06',
            subject: BioSubject.physics,
            front: 'Write the formula for energy stored in an inductor of inductance L carrying current I.',
            back: 'U = ½ L I²',
          ),
        ],
        estimatedMinutes: 7,
      ),
    ],
  ),
  BioChapter(
    id: 'phy12_ch07',
    subject: BioSubject.physics,
    ncertNumber: 7,
    unitLabel: 'Unit IV · EMI & AC',
    title: 'Alternating Current',
    subtitle: 'RMS Values, LCR Resonance, Power Factor & Transformers',
    iconName: 'waves',
    accentColorValue: 0xFFA855F7,
    onePageSummary: [
      'RMS values: Irms = I0 / √2 ≈ 0.707 I0; Vrms = V0 / √2 ≈ 0.707 V0.',
      'Reactance: XL = ωL (inductor, voltage leads I by 90°); XC = 1/(ωC) (capacitor, current leads V by 90°).',
      'Series LCR Impedance: Z = √(R² + (XL − XC)²). Resonance when XL = XC → ω0 = 1/√(LC).',
      'Average power: P = Vrms Irms cosφ, where power factor cosφ = R / Z.',
      'Transformer (AC only!): Vs / Vp = Ns / Np = Ip / Is (ideal transformer).',
    ],
    topics: [
      BioTopic(
        id: 'phy12_ch07_t01',
        chapterId: 'phy12_ch07',
        subject: BioSubject.physics,
        number: 1,
        title: 'LCR Series Circuit, Resonance & Transformers',
        intro:
            'Alternating currents vary sinusoidally, allowing efficient high-voltage power transmission via transformers.',
        learningObjectives: [
          'Calculate impedance Z, resonant frequency ω0, and power factor cosφ.',
          'List main energy losses in a practical transformer.',
        ],
        quickNotes: [
          'Pure inductor or pure capacitor consumes ZERO average power (φ = 90°, cosφ = 0 — wattless current).',
          'At resonance: Z = R (minimum), current is maximum, phase difference φ = 0, cosφ = 1.',
          'Quality factor (sharpness of resonance): Q = (1/R) √(L/C).',
          'Transformer energy losses: flux leakage, copper loss (I²R), eddy current loss (minimised by laminated core), hysteresis loss.',
        ],
        coreConcept:
            'Transformers cannot work on DC because steady direct current produces zero change in magnetic flux (dΦ/dt = 0).',
        definitions: [
          BioDefinition('Power Factor', 'Ratio of resistance to impedance (cosφ = R/Z) measuring the fraction of apparent power converted to useful power.'),
        ],
        examPoints: [
          'India domestic supply: 220 V (RMS), 50 Hz → peak voltage V0 = 220√2 ≈ 311 V.',
        ],
        commonMistakes: [
          'Using peak voltage V0 instead of RMS voltage Vrms in P = Vrms Irms cosφ.',
        ],
        questions: [
          BioQuestion(
            id: 'q_p12_7_1',
            topicId: 'phy12_ch07_t01',
            chapterId: 'phy12_ch07',
            subject: BioSubject.physics,
            type: QuestionType.mcq,
            difficulty: Difficulty.medium,
            prompt: 'At resonance in a series LCR circuit, the power factor cosφ equals:',
            options: ['0', '0.5', '1', '∞'],
            correctIndex: 2,
            answer: '1',
            explanation: 'At resonance XL = XC, so Z = R and cosφ = R/Z = 1.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_p12_7_1',
            topicId: 'phy12_ch07_t01',
            chapterId: 'phy12_ch07',
            subject: BioSubject.physics,
            front: 'Write the resonant angular frequency ω0 of a series LCR circuit.',
            back: 'ω0 = 1 / √(LC)',
          ),
        ],
        estimatedMinutes: 7,
      ),
    ],
  ),
  BioChapter(
    id: 'phy12_ch08',
    subject: BioSubject.physics,
    ncertNumber: 8,
    unitLabel: 'Unit V · EM Waves',
    title: 'Electromagnetic Waves',
    subtitle: 'Displacement Current, Wave Properties & EM Spectrum',
    iconName: 'wifi_tethering',
    accentColorValue: 0xFFA855F7,
    onePageSummary: [
      'Displacement current: Id = ε0 (dΦE / dt).',
      'EM waves are transverse: E ⊥ B ⊥ direction of propagation (E × B gives direction).',
      'Speed in vacuum: c = 1 / √(μ0 ε0) = 3 × 10⁸ m/s; ratio E0 / B0 = c.',
      'EM spectrum (increasing frequency / decreasing λ): Radio → Micro → Infrared → Visible → UV → X-rays → Gamma.',
      'EM waves carry both energy and linear momentum (p = U / c for complete absorption).',
    ],
    topics: [
      BioTopic(
        id: 'phy12_ch08_t01',
        chapterId: 'phy12_ch08',
        subject: BioSubject.physics,
        number: 1,
        title: 'EM Wave Properties & Spectrum Applications',
        intro:
            'Maxwell unified electricity and magnetism by showing oscillating electric and magnetic fields propagate together at speed c.',
        learningObjectives: [
          'Order the seven regions of the EM spectrum by wavelength and frequency.',
          'Recall practical uses of microwaves, IR, UV, X-rays, and gamma rays.',
        ],
        quickNotes: [
          'Microwaves: radar & microwave ovens (match resonant frequency of water molecules).',
          'Infrared: heat waves, TV remotes, physiotherapy, night vision.',
          'UV rays: LASIK eye surgery, water purification; absorbed by ozone layer.',
          'X-rays: medical imaging; Gamma rays: cancer radiotherapy & nuclear reactions.',
        ],
        coreConcept:
            'Electric and magnetic fields in an EM wave oscillate in phase and equally share the total wave energy.',
        definitions: [
          BioDefinition('Displacement Current', 'Current arising from a time-varying electric flux: Id = ε0 dΦE/dt.'),
        ],
        examPoints: [
          'E0 = c B0 and wave direction = direction of E × B.',
        ],
        commonMistakes: [
          'Thinking EM waves need a material medium or are deflected by electric/magnetic fields (they are uncharged!).',
        ],
        questions: [
          BioQuestion(
            id: 'q_p12_8_1',
            topicId: 'phy12_ch08_t01',
            chapterId: 'phy12_ch08',
            subject: BioSubject.physics,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Which EM wave has the HIGHEST frequency?',
            options: ['Microwaves', 'Infrared', 'X-rays', 'Gamma rays'],
            correctIndex: 3,
            answer: 'Gamma rays',
            explanation: 'Gamma rays have the shortest wavelength and highest frequency in the EM spectrum.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_p12_8_1',
            topicId: 'phy12_ch08_t01',
            chapterId: 'phy12_ch08',
            subject: BioSubject.physics,
            front: 'Write Maxwell\'s formula for the speed of EM waves in vacuum.',
            back: 'c = 1 / √(μ0 ε0) = E0 / B0',
          ),
        ],
        estimatedMinutes: 6,
      ),
    ],
  ),
  BioChapter(
    id: 'phy12_ch10',
    subject: BioSubject.physics,
    ncertNumber: 10,
    unitLabel: 'Unit VI · Optics',
    title: 'Wave Optics',
    subtitle: 'Huygens Principle, YDSE Interference, Diffraction & Polarisation',
    iconName: 'blur_linear',
    accentColorValue: 0xFFA855F7,
    onePageSummary: [
      'Young\'s Double Slit (YDSE): fringe width β = λD / d (independent of order n).',
      'Constructive interference: path diff Δx = nλ; Destructive: Δx = (2n + 1)λ/2.',
      'Intensity formula: I = I1 + I2 + 2√(I1 I2) cosφ = 4 I0 cos²(φ/2) when I1 = I2 = I0.',
      'Single-slit diffraction: central maximum width = 2λD / a (twice the width of secondary maxima).',
      'Malus\'s law (polarisation): I = I0 cos²θ.',
    ],
    topics: [
      BioTopic(
        id: 'phy12_ch10_t01',
        chapterId: 'phy12_ch10',
        subject: BioSubject.physics,
        number: 1,
        title: 'YDSE Interference, Diffraction & Polarisation',
        intro:
            'Wave optics explains phenomena where light bends, overlaps, and vibrates in a preferred plane.',
        learningObjectives: [
          'Use β = λD/d to find fringe width changes in water or with different wavelengths.',
          'Contrast YDSE interference fringes with single-slit diffraction fringes.',
        ],
        quickNotes: [
          'When YDSE is immersed in a liquid of refractive index n, wavelength becomes λ\' = λ/n, so fringe width β\' = β/n decreases.',
          'Two independent bulbs CANNOT form a stable interference pattern because they are incoherent.',
          'Polarisation proves light waves are transverse (sound waves cannot be polarised).',
        ],
        coreConcept:
            'Coherent sources emit light waves of identical frequency with a constant phase difference.',
        definitions: [
          BioDefinition('Wavefront', 'Locus of all particles of a medium vibrating in the same phase at a given instant.'),
        ],
        examPoints: [
          'Ratio of max to min intensity: Imax / Imin = (a1 + a2)² / (a1 − a2)².',
        ],
        commonMistakes: [
          'Forgetting the factor of 2 in the width of the central diffraction maximum (2λD/a).',
        ],
        questions: [
          BioQuestion(
            id: 'q_p12_10_1',
            topicId: 'phy12_ch10_t01',
            chapterId: 'phy12_ch10',
            subject: BioSubject.physics,
            type: QuestionType.mcq,
            difficulty: Difficulty.medium,
            prompt: 'If a YDSE setup is immersed in water (n = 4/3), fringe width β becomes:',
            options: ['4β/3', '3β/4', 'β', '9β/16'],
            correctIndex: 1,
            answer: '3β/4',
            explanation: 'Since λ\' = λ/n, fringe width β\' = β/n = 3β/4.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_p12_10_1',
            topicId: 'phy12_ch10_t01',
            chapterId: 'phy12_ch10',
            subject: BioSubject.physics,
            front: 'Compare YDSE fringe width vs single-slit central maximum width.',
            back: 'YDSE fringe width: β = λD / d\nCentral diffraction max: W = 2λD / a',
          ),
        ],
        estimatedMinutes: 7,
      ),
    ],
  ),
  BioChapter(
    id: 'phy12_ch11',
    subject: BioSubject.physics,
    ncertNumber: 11,
    unitLabel: 'Unit VII · Dual Nature',
    title: 'Dual Nature of Radiation and Matter',
    subtitle: 'Photoelectric Effect, Einstein Equation & de Broglie Wavelength',
    iconName: 'wb_sunny',
    accentColorValue: 0xFFA855F7,
    onePageSummary: [
      'Photon energy: E = hν = hc / λ ≈ 1240 eV·nm / λ(nm).',
      'Einstein\'s photoelectric equation: Kmax = eV0 = hν − Φ0 (where work function Φ0 = hν0).',
      'Intensity controls photoelectric current (# of electrons); frequency controls Kmax & stopping potential V0.',
      'de Broglie wavelength: λ = h / p = h / (mv) = h / √(2mK).',
      'For an electron accelerated through V volts: λ ≈ 1.227 / √V nm.',
    ],
    topics: [
      BioTopic(
        id: 'phy12_ch11_t01',
        chapterId: 'phy12_ch11',
        subject: BioSubject.physics,
        number: 1,
        title: 'Photoelectric Effect & de Broglie Matter Waves',
        intro:
            'Light ejects electrons instantaneously as energy packets (photons), while moving particles exhibit wave-like wavelengths.',
        learningObjectives: [
          'Interpret slope (h/e) and intercept (−Φ0/e) of V0 vs ν graphs.',
          'Calculate de Broglie wavelength for accelerated particles.',
        ],
        quickNotes: [
          'Threshold frequency ν0: minimum frequency needed to eject photoelectrons regardless of intensity.',
          'Below ν0, NO electrons are emitted even with infinitely bright light.',
          'Slope of V0 vs ν graph is h/e — identical for ALL metals!',
        ],
        coreConcept:
            'The photoelectric effect disproves the classical wave theory of light because energy transfer occurs one-photon-to-one-electron instantaneously.',
        definitions: [
          BioDefinition('Work Function (Φ0)', 'Minimum energy required by an electron to just escape from a metal surface.'),
        ],
        examPoints: [
          'Stopping potential V0 depends linearly on frequency ν, NOT on intensity.',
        ],
        commonMistakes: [
          'Thinking higher intensity increases maximum kinetic energy of emitted photoelectrons.',
        ],
        questions: [
          BioQuestion(
            id: 'q_p12_11_1',
            topicId: 'phy12_ch11_t01',
            chapterId: 'phy12_ch11',
            subject: BioSubject.physics,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'The slope of the stopping potential (V0) vs frequency (ν) graph equals:',
            options: ['h', 'h / e', 'e / h', 'Φ0 / e'],
            correctIndex: 1,
            answer: 'h / e',
            explanation: 'From V0 = (h/e)ν − Φ0/e, the slope is h/e (universal constant).',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_p12_11_1',
            topicId: 'phy12_ch11_t01',
            chapterId: 'phy12_ch11',
            subject: BioSubject.physics,
            front: 'Write Einstein\'s photoelectric equation.',
            back: 'Kmax = eV0 = hν − Φ0',
          ),
        ],
        estimatedMinutes: 7,
      ),
    ],
  ),
  BioChapter(
    id: 'phy12_ch12',
    subject: BioSubject.physics,
    ncertNumber: 12,
    unitLabel: 'Unit VIII · Atoms & Nuclei',
    title: 'Atoms',
    subtitle: 'Rutherford Model, Bohr Postulates & Hydrogen Spectral Series',
    iconName: 'atom',
    accentColorValue: 0xFFA855F7,
    onePageSummary: [
      'Bohr quantisation of angular momentum: L = mvr = n h / (2π).',
      'Hydrogen orbit radius: rn = 0.53 n² Å; Energy: En = −13.6 / n² eV.',
      'Ground state energy (n = 1) = −13.6 eV; ionisation energy of H = +13.6 eV.',
      'Spectral series: Lyman (UV, n1=1), Balmer (Visible, n1=2), Paschen (IR, n1=3), Brackett (IR, n1=4), Pfund (IR, n1=5).',
      'Maximum spectral lines from excited level n down to ground state = n(n − 1) / 2.',
    ],
    topics: [
      BioTopic(
        id: 'phy12_ch12_t01',
        chapterId: 'phy12_ch12',
        subject: BioSubject.physics,
        number: 1,
        title: 'Bohr Model & Hydrogen Spectrum',
        intro:
            'Bohr introduced quantised stationary orbits to explain the stability of atoms and the discrete line spectrum of hydrogen.',
        learningObjectives: [
          'Calculate orbit energy En = −13.6/n² eV and transition photon energies.',
          'Identify the spectral region for Lyman, Balmer, and Paschen series.',
        ],
        quickNotes: [
          'Total energy E = −K = U / 2 (so K = +13.6/n² eV and U = −27.2/n² eV).',
          'Rydberg formula: 1/λ = R (1/n1² − 1/n2²), where R ≈ 1.097 × 10⁷ m⁻¹.',
          'Shortest wavelength (series limit) corresponds to transition from n2 = ∞.',
        ],
        coreConcept:
            'Negative total energy means the electron is bound to the nucleus; zero energy corresponds to an ionised free electron at infinity.',
        definitions: [
          BioDefinition('Bohr Radius (a0)', 'Radius of the innermost (n = 1) orbit of hydrogen atom: 0.53 Å (5.29 × 10⁻¹¹ m).'),
        ],
        examPoints: [
          'Lyman = UV, Balmer = Visible, Paschen/Brackett/Pfund = Infrared.',
        ],
        commonMistakes: [
          'Using U = −E instead of U = +2E (potential energy is twice the magnitude of total energy).',
        ],
        questions: [
          BioQuestion(
            id: 'q_p12_12_1',
            topicId: 'phy12_ch12_t01',
            chapterId: 'phy12_ch12',
            subject: BioSubject.physics,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Which spectral series of hydrogen lies in the VISIBLE region?',
            options: ['Lyman', 'Balmer', 'Paschen', 'Brackett'],
            correctIndex: 1,
            answer: 'Balmer',
            explanation: 'Transitions terminating at n = 2 form the Balmer series in the visible spectrum.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_p12_12_1',
            topicId: 'phy12_ch12_t01',
            chapterId: 'phy12_ch12',
            subject: BioSubject.physics,
            front: 'Give Bohr\'s hydrogen energy formula and ground-state energy.',
            back: 'En = −13.6 / n² eV  (n = 1 gives −13.6 eV)',
          ),
        ],
        estimatedMinutes: 6,
      ),
    ],
  ),
  BioChapter(
    id: 'phy12_ch13',
    subject: BioSubject.physics,
    ncertNumber: 13,
    unitLabel: 'Unit VIII · Atoms & Nuclei',
    title: 'Nuclei',
    subtitle: 'Nuclear Radius, Mass Defect, Binding Energy, Fission & Fusion',
    iconName: 'hub',
    accentColorValue: 0xFFA855F7,
    onePageSummary: [
      'Nuclear radius: R = R0 A^(1/3), where R0 ≈ 1.2 fm. Nuclear density is CONSTANT (independent of mass number A!).',
      '1 atomic mass unit (1 u) ≈ 931.5 MeV/c².',
      'Mass defect: Δm = [Z mp + (A − Z) mn] − M_nucleus; Binding Energy = Δm × 931.5 MeV.',
      'BE/A peaks around A = 56 (⁵⁶Fe ≈ 8.75 MeV/nucleon) — most stable nucleus.',
      'Fission splits heavy nuclei (e.g., ²³⁵U); Fusion joins light nuclei (powers the Sun & stars).',
    ],
    topics: [
      BioTopic(
        id: 'phy12_ch13_t01',
        chapterId: 'phy12_ch13',
        subject: BioSubject.physics,
        number: 1,
        title: 'Nuclear Density, Binding Energy & Reactions',
        intro:
            'The short-range, charge-independent strong nuclear force binds nucleons together with millions of electron-volts per nucleon.',
        learningObjectives: [
          'Explain why nuclear density is identical for all nuclei.',
          'Compute mass defect and binding energy from atomic masses.',
        ],
        quickNotes: [
          'Since volume V ∝ R³ ∝ A and mass M ∝ A, nuclear density ρ = M/V ≈ 2.3 × 10¹⁷ kg/m³ is constant.',
          'Both nuclear fission (heavy → medium) and fusion (light → medium) release energy because products have higher BE/A.',
          'Nuclear force is short-range, strongest in nature, charge-independent, and saturates quickly.',
        ],
        coreConcept:
            'Every nuclear reaction releases energy Q = (m_reactants − m_products) × 931.5 MeV.',
        definitions: [
          BioDefinition('Mass Defect (Δm)', 'Difference between total mass of constituent nucleons and actual mass of the nucleus.'),
        ],
        examPoints: [
          'Ratio of nuclear radii R1 / R2 = (A1 / A2)^(1/3); ratio of densities = 1 : 1.',
        ],
        commonMistakes: [
          'Thinking heavier nuclei have higher density — density is independent of A.',
        ],
        questions: [
          BioQuestion(
            id: 'q_p12_13_1',
            topicId: 'phy12_ch13_t01',
            chapterId: 'phy12_ch13',
            subject: BioSubject.physics,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'The ratio of nuclear densities of two nuclei with mass numbers 8 and 27 is:',
            options: ['2 : 3', '8 : 27', '1 : 1', '4 : 9'],
            correctIndex: 2,
            answer: '1 : 1',
            explanation: 'Nuclear density is independent of mass number A, so it is the same for all nuclei.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_p12_13_1',
            topicId: 'phy12_ch13_t01',
            chapterId: 'phy12_ch13',
            subject: BioSubject.physics,
            front: 'What is the energy equivalent of 1 atomic mass unit (1 u)?',
            back: '1 u ≈ 931.5 MeV/c²',
          ),
        ],
        estimatedMinutes: 6,
      ),
    ],
  ),
  BioChapter(
    id: 'phy12_ch14',
    subject: BioSubject.physics,
    ncertNumber: 14,
    unitLabel: 'Unit IX · Electronic Devices',
    title: 'Semiconductor Electronics: Materials, Devices and Simple Circuits',
    subtitle: 'p-n Junction, Doping, Rectifiers & Band Theory',
    iconName: 'memory',
    accentColorValue: 0xFFA855F7,
    onePageSummary: [
      'Intrinsic semiconductors (pure Si, Ge): ne = nh = ni; mass-action law: ne · nh = ni².',
      'n-type doping: pentavalent (P, As, Sb) → electrons majority. p-type doping: trivalent (B, Al, In) → holes majority.',
      'Forward bias lowers depletion barrier (conducts); Reverse bias widens depletion barrier (blocks current).',
      'Half-wave rectifier output frequency = f; Full-wave rectifier output frequency = 2f.',
      'Energy band gap: Metals Eg ≈ 0; Semiconductors Eg < 3 eV (Si = 1.1 eV, Ge = 0.7 eV); Insulators Eg > 3 eV.',
    ],
    topics: [
      BioTopic(
        id: 'phy12_ch14_t01',
        chapterId: 'phy12_ch14',
        subject: BioSubject.physics,
        number: 1,
        title: 'Doping, p-n Junction Diode & Rectification',
        intro:
            'Controlling conductivity through trace doping makes p-n junctions the building blocks of all modern electronics.',
        learningObjectives: [
          'Distinguish n-type and p-type semiconductors and charge neutrality.',
          'Compare half-wave and full-wave rectifier outputs.',
        ],
        quickNotes: [
          'Both n-type and p-type semiconductors are ELECTRICALLY NEUTRAL overall.',
          'As temperature rises, semiconductor resistance DECREASES (negative temperature coefficient).',
          'Depletion region contains immobile ions (positive on n-side, negative on p-side) creating the built-in barrier potential.',
        ],
        coreConcept:
            'Rectification converts bidirectional AC into unidirectional pulsating DC using the one-way conduction property of a p-n junction diode.',
        definitions: [
          BioDefinition('Depletion Region', 'Space-charge zone around a p-n junction depleted of mobile charge carriers.'),
          BioDefinition('Doping', 'Deliberate addition of controlled impurity atoms to a pure semiconductor to boost conductivity.'),
        ],
        examPoints: [
          'Half-wave frequency = f; Full-wave frequency = 2f.',
        ],
        commonMistakes: [
          'Calling an n-type semiconductor negatively charged — it is electrically neutral.',
        ],
        questions: [
          BioQuestion(
            id: 'q_p12_14_1',
            topicId: 'phy12_ch14_t01',
            chapterId: 'phy12_ch14',
            subject: BioSubject.physics,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Which element produces a p-type semiconductor when doped into pure silicon?',
            options: ['Phosphorus', 'Arsenic', 'Boron', 'Antimony'],
            correctIndex: 2,
            answer: 'Boron',
            explanation: 'Boron is trivalent (Group 13), creating electron vacancies (holes) in silicon.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_p12_14_1',
            topicId: 'phy12_ch14_t01',
            chapterId: 'phy12_ch14',
            subject: BioSubject.physics,
            front: 'If input AC is 50 Hz, what is the output ripple frequency of a full-wave rectifier?',
            back: '100 Hz (2 × input frequency).',
          ),
        ],
        estimatedMinutes: 7,
      ),
    ],
  ),
];
