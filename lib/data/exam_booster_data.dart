import '../models/bio_models.dart';

/// 100% Class 12 CBSE / NCERT PCB comparisons, summaries, and practice Q&As.
/// Zero Class 10 items. Clearly tagged as NCERT-based practice questions
/// (never fabricated PYQ exam years).
const List<DifferencePair> importantDifferences = [
  // BIOLOGY
  DifferencePair(
    subject: BioSubject.biology,
    title: 'Syngamy vs Triple Fusion',
    leftHeader: 'Syngamy',
    rightHeader: 'Triple Fusion',
    chapterId: 'bio12_ch01',
    rows: [
      ('Male gamete (n) + Egg cell (n)', 'Male gamete (n) + 2 Polar nuclei (n+n)'),
      ('Forms diploid Zygote (2n)', 'Forms triploid PEN (3n)'),
      ('Develops into Embryo', 'Develops into Endosperm'),
    ],
  ),
  DifferencePair(
    subject: BioSubject.biology,
    title: 'Euchromatin vs Heterochromatin',
    leftHeader: 'Euchromatin',
    rightHeader: 'Heterochromatin',
    chapterId: 'bio12_ch04',
    rows: [
      ('Loosely packed chromatin', 'Densely packed chromatin'),
      ('Stains lightly', 'Stains darkly'),
      ('Transcriptionally active', 'Transcriptionally inactive'),
    ],
  ),
  DifferencePair(
    subject: BioSubject.biology,
    title: 'Albuminous vs Non-Albuminous Seeds',
    leftHeader: 'Albuminous',
    rightHeader: 'Non-Albuminous',
    chapterId: 'bio12_ch01',
    rows: [
      ('Retain residual endosperm', 'Endosperm completely consumed'),
      ('Examples: Wheat, maize, castor', 'Examples: Pea, groundnut, beans'),
    ],
  ),
  // CHEMISTRY
  DifferencePair(
    subject: BioSubject.chemistry,
    title: 'Molarity vs Molality',
    leftHeader: 'Molarity (M)',
    rightHeader: 'Molality (m)',
    chapterId: 'chem12_ch01',
    rows: [
      ('Moles of solute per litre of solution', 'Moles of solute per kg of solvent'),
      ('Depends on temperature', 'Independent of temperature'),
      ('Unit: mol L⁻¹', 'Unit: mol kg⁻¹'),
    ],
  ),
  DifferencePair(
    subject: BioSubject.chemistry,
    title: 'Ideal vs Non-Ideal Solutions',
    leftHeader: 'Ideal Solution',
    rightHeader: 'Non-Ideal Solution',
    chapterId: 'chem12_ch01',
    rows: [
      ('Obeys Raoult’s law at all compositions', 'Shows +ve or −ve deviation'),
      ('ΔH_mix = 0 and ΔV_mix = 0', 'ΔH_mix ≠ 0 and ΔV_mix ≠ 0'),
      ('Example: n-hexane + n-heptane', 'Example: ethanol + acetone'),
    ],
  ),
  // PHYSICS
  DifferencePair(
    subject: BioSubject.physics,
    title: 'Kirchhoff’s Junction Rule vs Loop Rule',
    leftHeader: 'KCL (Junction)',
    rightHeader: 'KVL (Loop)',
    chapterId: 'phy12_ch03',
    rows: [
      ('ΣI = 0 at any junction', 'ΣΔV = 0 around any closed loop'),
      ('Conservation of charge', 'Conservation of energy'),
    ],
  ),
  DifferencePair(
    subject: BioSubject.physics,
    title: 'Convex Lens vs Concave Lens',
    leftHeader: 'Convex (Converging)',
    rightHeader: 'Concave (Diverging)',
    chapterId: 'phy12_ch09',
    rows: [
      ('Thicker in the middle', 'Thinner in the middle'),
      ('Positive focal length & power (+D)', 'Negative focal length & power (−D)'),
      ('Forms real & virtual images', 'Forms virtual, erect, diminished images'),
    ],
  ),
];

const List<ExamQA> examBoosterQAs = [
  // BIOLOGY (Class 12)
  ExamQA(
    subject: BioSubject.biology,
    chapterTitle: 'Sexual Reproduction in Flowering Plants',
    topic: 'Microsporogenesis & Pollen',
    concept: 'Sporopollenin & Tapetum',
    examNote: 'Common 2-mark board concept: differentiate exine vs intine.',
    difficulty: Difficulty.easy,
    isLongAnswer: false,
    question: 'Why are pollen grains well preserved as fossils for millions of years?',
    answer: 'The outer wall (exine) of pollen grains is made of sporopollenin, one of the most resistant organic materials known. It withstands high temperatures, strong acids, and alkali, and no enzyme is known to degrade it.',
  ),
  ExamQA(
    subject: BioSubject.biology,
    chapterTitle: 'Sexual Reproduction in Flowering Plants',
    topic: 'Double Fertilisation',
    concept: 'Syngamy + Triple Fusion',
    examNote: 'Always mention exact ploidy: Zygote (2n) and PEN (3n).',
    difficulty: Difficulty.medium,
    isLongAnswer: true,
    question: 'Explain double fertilisation in angiosperms and state why endosperm develops before the embryo.',
    answer: 'Inside the embryo sac, one haploid male gamete fuses with the egg cell (syngamy) to form a diploid zygote (2n). The second haploid male gamete fuses with two polar nuclei in the central cell (triple fusion) to form a triploid Primary Endosperm Nucleus (PEN, 3n).\n\nEndosperm develops first so that an assured supply of nutrition is ready for the dividing embryo.',
  ),
  ExamQA(
    subject: BioSubject.biology,
    chapterTitle: 'Human Reproduction',
    topic: 'Menstrual Cycle',
    concept: 'LH Surge & Corpus Luteum',
    examNote: 'Match phase days with peak pituitary/ovarian hormones.',
    difficulty: Difficulty.easy,
    isLongAnswer: false,
    question: 'What is the LH surge and what happens immediately after it during the menstrual cycle?',
    answer: 'Rapid secretion of Luteinising Hormone (LH) reaches its maximum level around Day 14 of a 28-day cycle (LH surge). It induces rupture of the Graafian follicle, releasing the secondary oocyte (ovulation).',
  ),
  ExamQA(
    subject: BioSubject.biology,
    chapterTitle: 'Molecular Basis of Inheritance',
    topic: 'DNA Replication',
    concept: 'Antiparallel Polarity & Okazaki Fragments',
    examNote: 'DNA polymerase only synthesises 5′ → 3′.',
    difficulty: Difficulty.medium,
    isLongAnswer: true,
    question: 'Why is DNA replication continuous on one strand and discontinuous on the other?',
    answer: 'DNA-dependent DNA polymerase catalyses polymerisation in only one direction (5′ → 3′). Since the two parental strands are antiparallel, the strand with 3′ → 5′ polarity serves as a template for continuous synthesis, while the 5′ → 3′ strand is synthesised in short discontinuous Okazaki fragments joined later by DNA ligase.',
  ),
  ExamQA(
    subject: BioSubject.biology,
    chapterTitle: 'Biotechnology: Principles & Processes',
    topic: 'PCR',
    concept: 'Taq Polymerase & Thermal Cycling',
    examNote: 'Memorise exact order: Denaturation → Annealing → Extension.',
    difficulty: Difficulty.easy,
    isLongAnswer: false,
    question: 'Name the bacterium from which Taq polymerase is isolated and state why it is essential in PCR.',
    answer: 'Taq polymerase is isolated from Thermus aquaticus. It remains thermally stable at the high temperatures (~94 °C) required for DNA denaturation, allowing repeated PCR cycles without adding fresh enzyme.',
  ),

  // CHEMISTRY (Class 12)
  ExamQA(
    subject: BioSubject.chemistry,
    chapterTitle: 'Solutions',
    topic: 'Colligative Properties',
    concept: 'Osmotic Pressure (π = iCRT)',
    examNote: 'Frequent conceptual reasoning question.',
    difficulty: Difficulty.easy,
    isLongAnswer: false,
    question: 'Why is osmotic pressure preferred over other colligative properties to determine the molar mass of proteins and polymers?',
    answer: 'Osmotic pressure is measured at room temperature (avoiding thermal denaturation of proteins) and uses molarity instead of molality. Even very dilute macromolecular solutions produce a large, accurately measurable osmotic pressure.',
  ),
  ExamQA(
    subject: BioSubject.chemistry,
    chapterTitle: 'Electrochemistry',
    topic: 'Conductance',
    concept: 'Specific (κ) vs Molar Conductivity (Λ_m)',
    examNote: 'Always distinguish ions per unit volume vs total volume.',
    difficulty: Difficulty.medium,
    isLongAnswer: false,
    question: 'Why does conductivity (κ) decrease while molar conductivity (Λ_m) increases on dilution of an electrolyte solution?',
    answer: 'On dilution, the number of current-carrying ions per unit volume decreases, so specific conductivity (κ) drops. However, the total volume containing one mole of electrolyte increases sharply (Λ_m = κ · V), outweighing the drop in κ, so Λ_m increases.',
  ),
  ExamQA(
    subject: BioSubject.chemistry,
    chapterTitle: 'Coordination Compounds',
    topic: 'Ligands & Isomerism',
    concept: 'Ambidentate Ligands',
    examNote: 'Common examples: NO₂⁻ and SCN⁻.',
    difficulty: Difficulty.easy,
    isLongAnswer: false,
    question: 'Define an ambidentate ligand and give two examples.',
    answer: 'An ambidentate ligand is a unidentate ligand that can coordinate to the central metal atom through either of two different donor atoms. Examples: NO₂⁻ (via N or O) and SCN⁻ (via S or N).',
  ),

  // PHYSICS (Class 12)
  ExamQA(
    subject: BioSubject.physics,
    chapterTitle: 'Electric Charges & Fields',
    topic: 'Electric Field Lines',
    concept: 'Uniqueness of Electric Field Direction',
    examNote: 'Standard 1- or 2-mark board justification.',
    difficulty: Difficulty.easy,
    isLongAnswer: false,
    question: 'Why can two electric field lines never cross each other?',
    answer: 'If two electric field lines intersected at a point, there would be two different tangents drawn at that point, implying two distinct directions of the electric field simultaneously — which is physically impossible.',
  ),
  ExamQA(
    subject: BioSubject.physics,
    chapterTitle: 'Current Electricity',
    topic: 'Resistivity vs Temperature',
    concept: 'ρ = m / (n e² τ)',
    examNote: 'Contrast carrier density (n) and relaxation time (τ).',
    difficulty: Difficulty.medium,
    isLongAnswer: false,
    question: 'Why does the resistivity of a semiconductor decrease with increasing temperature while that of a metal increases?',
    answer: 'In metals, rising temperature increases lattice vibrations and collisions, lowering relaxation time (τ) while n stays nearly constant, so ρ increases. In semiconductors, rising temperature breaks covalent bonds and exponentially increases charge carrier density (n), which dominates over the drop in τ, so ρ decreases.',
  ),
  ExamQA(
    subject: BioSubject.physics,
    chapterTitle: 'Ray Optics & Optical Instruments',
    topic: 'Total Internal Reflection',
    concept: 'Optical Fibres',
    examNote: 'Always state BOTH necessary conditions for TIR.',
    difficulty: Difficulty.easy,
    isLongAnswer: true,
    question: 'State the two essential conditions for Total Internal Reflection (TIR) and explain one practical application.',
    answer: '1. Light must travel from an optically denser medium to an optically rarer medium.\n2. The angle of incidence in the denser medium must exceed the critical angle (i > i_c, where sin i_c = 1/μ).\n\nApplication: Optical fibres trap light pulses inside a high-refractive-index glass core through repeated TIR, transmitting broadband data over long distances with minimal signal loss.',
  ),
];

const List<String> frequentlyTestedConcepts = [
  'Biology: Anther wall layers, sporopollenin & double fertilisation (Ch 1)',
  'Biology: LH surge, corpus luteum & progesterone in menstrual cycle (Ch 2)',
  'Biology: Chargaff’s rule, antiparallel polarity & lac operon (Ch 4)',
  'Biology: EcoRI palindrome, gel electrophoresis & PCR steps (Ch 9)',
  'Chemistry: Molality vs molarity & van ’t Hoff factor i in colligative properties (Ch 1)',
  'Chemistry: Nernst equation, ΔG° = −nFE° & Kohlrausch’s Law (Ch 2)',
  'Chemistry: Ambidentate ligands, chelate effect & spin-only moment (Ch 5)',
  'Physics: Short dipole ratio (2:1) & Gauss’s law flux (Ch 1)',
  'Physics: Drift velocity, KCL/KVL conservation & Wheatstone bridge (Ch 3)',
  'Physics: TIR conditions, lens formula & lens power in dioptres (Ch 9)',
];
