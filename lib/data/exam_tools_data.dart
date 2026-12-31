import '../models/bio_models.dart';

class FormulaItem {
  final BioSubject subject;
  final String title;
  final String formula;
  final String note;
  const FormulaItem(this.subject, this.title, this.formula, this.note);
}

class MemoryTrickItem {
  final BioSubject subject;
  final String title;
  final String mnemonic;
  final String explanation;
  const MemoryTrickItem(this.subject, this.title, this.mnemonic, this.explanation);
}

const List<FormulaItem> formulaBankItems = [
  FormulaItem(BioSubject.physics, 'Coulomb’s Law', 'F = (1/4πε₀) · |q₁q₂| / r²', 'Inverse-square electrostatic force between two point charges.'),
  FormulaItem(BioSubject.physics, 'Gauss’s Law', 'Φ = ∮ E · dA = q_encl / ε₀', 'Net electric flux depends only on enclosed charge.'),
  FormulaItem(BioSubject.physics, 'Ohm’s Law & Current', 'I = V / R  |  I = n e A v_d', 'Relates current to voltage, resistance, and drift velocity.'),
  FormulaItem(BioSubject.physics, 'Parallel Resistance', 'R_eq = (R₁ · R₂) / (R₁ + R₂)', 'Equivalent resistance is always less than the smallest resistor.'),
  FormulaItem(BioSubject.physics, 'Lens & Mirror Formula', '1/f = 1/v − 1/u  (Lens)  |  + (Mirror)', 'Power P = 1/f (in metres), SI unit: Dioptre (D).'),
  FormulaItem(BioSubject.chemistry, 'Molality (m)', 'm = moles of solute / mass of solvent (kg)', 'Temperature-independent concentration term.'),
  FormulaItem(BioSubject.chemistry, 'Osmotic Pressure', 'π = i · C · R · T', 'R = 0.0821 L·atm·mol⁻¹·K⁻¹; ideal for polymer molar masses.'),
  FormulaItem(BioSubject.chemistry, 'Nernst Equation (298 K)', 'E = E° − (0.0591 / n) log Q', 'Computes cell potential at non-standard concentrations.'),
  FormulaItem(BioSubject.chemistry, 'Gibbs Free Energy', 'ΔG° = −n F E°_cell', 'F ≈ 96,500 C/mol; positive E° gives negative ΔG°.'),
  FormulaItem(BioSubject.chemistry, 'Faraday’s Charge Law', 'Q = I × t  |  w = Z · I · t', 'Total charge in coulombs = amperes × seconds.'),
  FormulaItem(BioSubject.chemistry, 'Spin-Only Magnetic Moment', 'μ = √(n(n + 2)) BM', 'n = number of unpaired d-electrons.'),
  FormulaItem(BioSubject.biology, 'Chargaff’s Rule (dsDNA)', '[A] = [T]  &  [G] = [C]', 'Hence C% = 50% − A% in any double-stranded DNA.'),
  FormulaItem(BioSubject.biology, 'PCR Copy Amplification', 'Copies = 2ⁿ', 'Each thermal cycle doubles the target DNA templates.'),
  FormulaItem(BioSubject.biology, 'Codon Length', 'Nucleotides = (3 × amino acids) + 3', 'Add 3 bases for the terminating stop codon.'),
  FormulaItem(BioSubject.biology, '10% Energy Law', 'E_next = 0.10 × E_prev', '90% of energy is lost as heat at every trophic level.'),
];

const List<MemoryTrickItem> memoryTricksItems = [
  MemoryTrickItem(BioSubject.biology, 'Anther Wall Layers (Outer → Inner)', 'E – E – M – T', 'Epidermis → Endothecium → Middle layers → Tapetum (nourishes pollen).'),
  MemoryTrickItem(BioSubject.biology, 'Stop Codons', 'U Are Away · U Are Gone · U Go Away', 'UAA, UAG, UGA terminate protein translation.'),
  MemoryTrickItem(BioSubject.biology, 'PCR Steps Order', 'D – A – E', 'Denaturation (94 °C) → Annealing (54 °C) → Extension (72 °C).'),
  MemoryTrickItem(BioSubject.biology, 'Monohybrid vs Dihybrid F₂', '3:1 & 1:2:1  vs  9:3:3:1', 'Phenotype vs Genotype for single trait; 4 phenotypes for two traits.'),
  MemoryTrickItem(BioSubject.chemistry, 'Galvanic Cell Polarity', 'L – O – A – N', 'Left · Oxidation · Anode · Negative electrode.'),
  MemoryTrickItem(BioSubject.chemistry, 'Colligative Properties', 'R – E – D – O', 'Relative lowering of VP, Elevation of BP, Depression of FP, Osmotic pressure.'),
  MemoryTrickItem(BioSubject.physics, 'Kirchhoff’s Laws', 'KCL = Charge  |  KVL = Energy', 'Current/Junction rule conserves charge; Loop rule conserves energy.'),
  MemoryTrickItem(BioSubject.physics, 'Mirror vs Lens Sign', 'Mirror (+), Lens (−)', '1/f = 1/v + 1/u for mirrors; 1/f = 1/v − 1/u for lenses.'),
];
