import '../models/bio_models.dart';

class FormulaItem {
  final BioSubject subject;
  final String chapter;
  final String title;
  final String formula;
  final String symbols;
  final String units;
  final String condition;
  final String example;

  const FormulaItem({
    required this.subject,
    required this.chapter,
    required this.title,
    required this.formula,
    required this.symbols,
    required this.units,
    required this.condition,
    required this.example,
  });
}

class MemoryTrickItem {
  final BioSubject subject;
  final String chapter;
  final String topic;
  final String title;
  final String mnemonic;
  final String explanation;

  const MemoryTrickItem({
    required this.subject,
    required this.chapter,
    required this.topic,
    required this.title,
    required this.mnemonic,
    required this.explanation,
  });
}

const List<FormulaItem> formulaBankItems = [
  // PHYSICS (Class 12)
  FormulaItem(
    subject: BioSubject.physics,
    chapter: 'Ch 1 · Electric Charges & Fields',
    title: 'Coulomb’s Law',
    formula: 'F = (1 / 4πε₀) · |q₁q₂| / r²',
    symbols: 'q₁, q₂ = point charges, r = separation, ε₀ = 8.854 × 10⁻¹² C²N⁻¹m⁻²',
    units: 'Newton (N)',
    condition: 'Valid for stationary point charges in vacuum/air.',
    example: 'Doubling distance r reduces electrostatic force to F / 4.',
  ),
  FormulaItem(
    subject: BioSubject.physics,
    chapter: 'Ch 1 · Electric Charges & Fields',
    title: 'Short Dipole Field (Axial & Equatorial)',
    formula: 'Eₐₓ = 2kp / r³   |   Eₑq = kp / r³',
    symbols: 'k = 1/4πε₀, p = q·2a (dipole moment), r = distance from centre',
    units: 'N C⁻¹ (or V m⁻¹)',
    condition: 'Short dipole approximation: r ≫ a.',
    example: 'Ratio Eₐₓ / Eₑq is always 2 : 1 at equal distance r.',
  ),
  FormulaItem(
    subject: BioSubject.physics,
    chapter: 'Ch 1 · Electric Charges & Fields',
    title: 'Gauss’s Law',
    formula: 'Φₑ = ∮ E · dA = qₑₙcₗ / ε₀',
    symbols: 'Φₑ = electric flux, qₑₙcₗ = net enclosed charge',
    units: 'N m² C⁻¹ (or V m)',
    condition: 'Applies to any closed Gaussian surface.',
    example: 'Inside a hollow charged conducting shell, qₑₙcₗ = 0 ⇒ E = 0.',
  ),
  FormulaItem(
    subject: BioSubject.physics,
    chapter: 'Ch 3 · Current Electricity',
    title: 'Drift Velocity & Current',
    formula: 'I = n e A v_d',
    symbols: 'n = electron density, e = 1.6×10⁻¹⁹ C, A = area, v_d = drift speed',
    units: 'Ampere (A)',
    condition: 'Uniform conductor carrying steady DC current.',
    example: 'Doubling cross-sectional area doubles current at constant v_d.',
  ),
  FormulaItem(
    subject: BioSubject.physics,
    chapter: 'Ch 3 · Current Electricity',
    title: 'Parallel Equivalent Resistance',
    formula: 'Rₑq = (R₁ · R₂) / (R₁ + R₂)',
    symbols: 'R₁, R₂ = resistances connected in parallel',
    units: 'Ohm (Ω)',
    condition: 'Valid for two resistors in parallel.',
    example: '6 Ω and 3 Ω in parallel give Rₑq = 18 / 9 = 2 Ω.',
  ),
  FormulaItem(
    subject: BioSubject.physics,
    chapter: 'Ch 9 · Ray Optics',
    title: 'Thin Lens Formula & Power',
    formula: '1/f = 1/v − 1/u   |   P = 1 / f(m)',
    symbols: 'f = focal length, v = image distance, u = object distance',
    units: 'f in m; P in Dioptre (D)',
    condition: 'Thin lens in air with Cartesian sign convention.',
    example: 'Convex lens with f = +25 cm (+0.25 m) has P = +4 D.',
  ),

  // CHEMISTRY (Class 12)
  FormulaItem(
    subject: BioSubject.chemistry,
    chapter: 'Ch 1 · Solutions',
    title: 'Molality (m)',
    formula: 'm = n_solute / w_solvent (kg)',
    symbols: 'n = moles of solute, w = mass of pure solvent in kg',
    units: 'mol kg⁻¹ (m)',
    condition: 'Temperature-independent concentration measure.',
    example: '2 mol solute in 500 g (0.5 kg) solvent ⇒ m = 4 m.',
  ),
  FormulaItem(
    subject: BioSubject.chemistry,
    chapter: 'Ch 1 · Solutions',
    title: 'Boiling Elevation & Freezing Depression',
    formula: 'ΔT_b = i · K_b · m   |   ΔT_f = i · K_f · m',
    symbols: 'i = van ’t Hoff factor, K_b/K_f = molal constants, m = molality',
    units: 'Kelvin (K) or °C',
    condition: 'Dilute solutions; i = 1 for non-electrolytes.',
    example: 'Al₂(SO₄)₃ dissociates into 5 ions (i ≈ 5), largest ΔT_b.',
  ),
  FormulaItem(
    subject: BioSubject.chemistry,
    chapter: 'Ch 1 · Solutions',
    title: 'Osmotic Pressure',
    formula: 'π = i · C · R · T',
    symbols: 'C = molarity (mol/L), R = 0.0821 L·atm·mol⁻¹·K⁻¹, T = temp (K)',
    units: 'atm (or Pa)',
    condition: 'Measured at room temp — best for proteins & polymers.',
    example: '0.1 M glucose at 300 K: π = 0.1 × 0.0821 × 300 = 2.46 atm.',
  ),
  FormulaItem(
    subject: BioSubject.chemistry,
    chapter: 'Ch 2 · Electrochemistry',
    title: 'Nernst Equation (298 K)',
    formula: 'E_cell = E°_cell − (0.0591 / n) · log₁₀ Q',
    symbols: 'n = moles of electrons transferred, Q = reaction quotient',
    units: 'Volt (V)',
    condition: 'Applies at T = 298 K (25 °C).',
    example: 'At equilibrium, E_cell = 0 and Q = K_c.',
  ),
  FormulaItem(
    subject: BioSubject.chemistry,
    chapter: 'Ch 2 · Electrochemistry',
    title: 'Standard Gibbs Free Energy',
    formula: 'ΔG° = −n · F · E°_cell',
    symbols: 'F = 96,500 C mol⁻¹, n = electrons transferred',
    units: 'J mol⁻¹ (divide by 1000 for kJ mol⁻¹)',
    condition: 'Spontaneous reaction requires E°_cell > 0 (ΔG° < 0).',
    example: 'For n = 2, E° = 1.1 V ⇒ ΔG° = −212.3 kJ mol⁻¹.',
  ),
  FormulaItem(
    subject: BioSubject.chemistry,
    chapter: 'Ch 5 · Coordination Compounds',
    title: 'Spin-Only Magnetic Moment',
    formula: 'μ = √(n · (n + 2))',
    symbols: 'n = number of unpaired d-electrons',
    units: 'Bohr Magneton (BM)',
    condition: 'First-row transition metal complexes.',
    example: 'n = 3 unpaired electrons ⇒ μ = √15 ≈ 3.87 BM.',
  ),

  // BIOLOGY (Class 12 Quantitative Concepts)
  FormulaItem(
    subject: BioSubject.biology,
    chapter: 'Ch 4 · Molecular Basis of Inheritance',
    title: 'Chargaff’s Rule (dsDNA)',
    formula: '[A] = [T]   &   [G] = [C]   ⇒   C% = 50% − A%',
    symbols: 'A, T, G, C = molar percentages of nitrogenous bases',
    units: 'Percentage (%)',
    condition: 'Strictly valid for double-stranded DNA only.',
    example: 'If Adenine = 20%, Thymine = 20%, so C = G = 30%.',
  ),
  FormulaItem(
    subject: BioSubject.biology,
    chapter: 'Ch 4 · Molecular Basis of Inheritance',
    title: 'mRNA Coding Length',
    formula: 'Nucleotides = (3 × amino acids) + 3',
    symbols: 'Each triplet codon codes 1 amino acid; +3 for stop codon',
    units: 'Number of bases / nucleotides',
    condition: 'Coding region including termination codon.',
    example: 'A 100-amino-acid polypeptide needs 303 mRNA nucleotides.',
  ),
  FormulaItem(
    subject: BioSubject.biology,
    chapter: 'Ch 9 · Biotechnology',
    title: 'PCR DNA Amplification',
    formula: 'N = N₀ · 2ⁿ',
    symbols: 'N₀ = starting DNA molecules, n = number of PCR cycles',
    units: 'DNA molecule count',
    condition: 'Ideal 100% doubling per cycle.',
    example: 'After 10 cycles from 1 template ⇒ 2¹⁰ = 1,024 copies.',
  ),
  FormulaItem(
    subject: BioSubject.biology,
    chapter: 'Ch 1 · Sexual Reproduction in Flowering Plants',
    title: 'Meiotic Divisions for Seeds',
    formula: 'Meioses = n (pollen) + n (eggs) ≈ 1.25 × seeds',
    symbols: '1 PMC → 4 pollen grains; 1 MMC → 1 functional embryo sac',
    units: 'Count of meiotic divisions',
    condition: 'Standard angiosperm gametogenesis.',
    example: '100 seeds need 25 (male) + 100 (female) = 125 meioses.',
  ),
];

const List<MemoryTrickItem> memoryTricksItems = [
  // BIOLOGY (Class 12)
  MemoryTrickItem(
    subject: BioSubject.biology,
    chapter: 'Ch 1 · Sexual Reproduction in Flowering Plants',
    topic: 'Microsporangium',
    title: 'Anther Wall Layers (Outer → Inner)',
    mnemonic: 'E – E – M – T',
    explanation: 'Epidermis → Endothecium → Middle layers → Tapetum (innermost nutritive layer).',
  ),
  MemoryTrickItem(
    subject: BioSubject.biology,
    chapter: 'Ch 4 · Molecular Basis of Inheritance',
    topic: 'Genetic Code',
    title: 'Three Stop Codons',
    mnemonic: 'U Are Away · U Are Gone · U Go Away',
    explanation: 'UAA, UAG, and UGA terminate translation without coding for any amino acid.',
  ),
  MemoryTrickItem(
    subject: BioSubject.biology,
    chapter: 'Ch 4 · Molecular Basis of Inheritance',
    topic: 'RNA Polymerases',
    title: 'Eukaryotic RNA Polymerases (I, II, III)',
    mnemonic: 'R – M – T  (1-2-3)',
    explanation: 'Pol I → rRNA · Pol II → mRNA (hnRNA) · Pol III → tRNA (plus 5S rRNA & snRNA).',
  ),
  MemoryTrickItem(
    subject: BioSubject.biology,
    chapter: 'Ch 9 · Biotechnology',
    topic: 'PCR',
    title: 'PCR Thermal Cycling Steps',
    mnemonic: 'D – A – E',
    explanation: 'Denaturation (94 °C) → Annealing (54 °C) → Extension (72 °C with Taq polymerase).',
  ),
  MemoryTrickItem(
    subject: BioSubject.biology,
    chapter: 'Ch 2 · Human Reproduction',
    topic: 'Pregnancy Hormones',
    title: 'Placenta-Specific Hormones',
    mnemonic: 'hCG · hPL · Relaxin',
    explanation: 'Produced only during pregnancy (hCG & hPL by placenta; Relaxin by ovary in late pregnancy).',
  ),

  // CHEMISTRY (Class 12)
  MemoryTrickItem(
    subject: BioSubject.chemistry,
    chapter: 'Ch 2 · Electrochemistry',
    topic: 'Galvanic Cell',
    title: 'Anode Sign & Process',
    mnemonic: 'L – O – A – N',
    explanation: 'Left · Oxidation · Anode · Negative electrode in a galvanic/voltaic cell.',
  ),
  MemoryTrickItem(
    subject: BioSubject.chemistry,
    chapter: 'Ch 1 · Solutions',
    topic: 'Colligative Properties',
    title: 'Four Colligative Properties',
    mnemonic: 'R – E – D – O',
    explanation: 'Relative lowering of VP, Elevation of BP, Depression of FP, Osmotic pressure.',
  ),
  MemoryTrickItem(
    subject: BioSubject.chemistry,
    chapter: 'Ch 5 · Coordination Compounds',
    topic: 'Ambidentate Ligands',
    title: 'Dual Donor Atoms',
    mnemonic: 'NO₂⁻ (N/O)  &  SCN⁻ (S/N)',
    explanation: 'Remember both cause linkage isomerism in coordination complexes.',
  ),

  // PHYSICS (Class 12)
  MemoryTrickItem(
    subject: BioSubject.physics,
    chapter: 'Ch 3 · Current Electricity',
    topic: 'Kirchhoff’s Rules',
    title: 'Conservation Laws',
    mnemonic: 'KCL = Charge  |  KVL = Energy',
    explanation: 'Junction Rule conserves charge; Loop Rule conserves electrical energy.',
  ),
  MemoryTrickItem(
    subject: BioSubject.physics,
    chapter: 'Ch 9 · Ray Optics',
    topic: 'Mirror vs Lens Formula',
    title: 'Sign Between 1/v and 1/u',
    mnemonic: 'Mirror (+) · Lens (−)',
    explanation: '1/f = 1/v + 1/u for mirrors; 1/f = 1/v − 1/u for thin lenses.',
  ),
  MemoryTrickItem(
    subject: BioSubject.physics,
    chapter: 'Ch 1 · Electric Charges & Fields',
    topic: 'Short Dipole Field',
    title: 'Axial vs Equatorial Ratio',
    mnemonic: 'A = 2E',
    explanation: 'Axial field (2kp/r³) is twice the equatorial field (kp/r³) at the same distance.',
  ),
];
