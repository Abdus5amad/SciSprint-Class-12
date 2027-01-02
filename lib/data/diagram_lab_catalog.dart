import '../models/bio_models.dart';

/// Metadata for an individual tappable component inside an interactive
/// NCERT Class 12 diagram / simulation.
class SimComponentInfo {
  final String name;
  final String description;

  const SimComponentInfo({required this.name, required this.description});
}

/// Interactive control descriptor shown in the simulation player panel.
class SimSliderSpec {
  final String key;
  final String label;
  final String unit;
  final double min;
  final double max;
  final double initial;
  final int divisions;

  const SimSliderSpec({
    required this.key,
    required this.label,
    required this.unit,
    required this.min,
    required this.max,
    required this.initial,
    this.divisions = 20,
  });
}

class SimToggleSpec {
  final String key;
  final String label;
  final String onLabel;
  final String offLabel;
  final bool initial;

  const SimToggleSpec({
    required this.key,
    required this.label,
    required this.onLabel,
    required this.offLabel,
    this.initial = false,
  });
}

/// Full specification for an interactive, animated Class 12 NCERT simulation.
class SimulationSpec {
  final String id;
  final BioSubject subject;
  final int ncertChapter;
  final String chapterTitle;
  final String title;
  final String category;
  final String summary;
  final String equationOrRule;
  final List<SimComponentInfo> components;
  final List<String> steps;
  final List<String> examPoints;
  final List<String> terminology;
  final List<SimSliderSpec> sliders;
  final List<SimToggleSpec> toggles;
  final List<String> modeChoices; // e.g. ['Energy', 'Biomass', 'Numbers']
  final bool hasAnimation;

  const SimulationSpec({
    required this.id,
    required this.subject,
    required this.ncertChapter,
    required this.chapterTitle,
    required this.title,
    required this.category,
    required this.summary,
    required this.equationOrRule,
    required this.components,
    required this.steps,
    required this.examPoints,
    required this.terminology,
    this.sliders = const [],
    this.toggles = const [],
    this.modeChoices = const [],
    this.hasAnimation = true,
  });
}

/// Complete Class 12 PCB Interactive Simulation Catalogue (21 native
/// animated simulations: 7 Biology + 6 Chemistry + 8 Physics).
/// Strictly aligned to rationalised Class 12 NCERT syllabus.
const List<SimulationSpec> allSimulations = [
  // ─────────────────────────────── BIOLOGY (7) ───────────────────────────────
  SimulationSpec(
    id: 'bio_double_fert',
    subject: BioSubject.biology,
    ncertChapter: 1,
    chapterTitle: 'Sexual Reproduction in Flowering Plants',
    title: 'Double Fertilisation',
    category: 'Reproduction',
    summary:
        'Animate pollen tube growth down the style into a synergid, releasing two male gametes for syngamy and triple fusion.',
    equationOrRule: 'Syngamy: n + n → 2n (Zygote)  |  Triple fusion: n + 2n → 3n (PEN)',
    components: [
      SimComponentInfo(
        name: 'Pollen Tube',
        description: 'Grows through style guided by chemotropic signals from filiform apparatus of synergids.',
      ),
      SimComponentInfo(
        name: 'Egg Cell (n)',
        description: 'Fuses with first male gamete (syngamy) to form the diploid zygote (2n).',
      ),
      SimComponentInfo(
        name: 'Polar Nuclei (n + n)',
        description: 'Central cell nuclei fuse with second male gamete (triple fusion) to form triploid PEN (3n).',
      ),
      SimComponentInfo(
        name: 'Antipodals & Synergids',
        description: 'Degenerate after fertilisation; synergids initially guide pollen tube entry.',
      ),
    ],
    steps: [
      'Pollen grain lands on receptive stigma and germinates.',
      'Pollen tube grows through the style carrying two haploid male gametes.',
      'Tube enters ovule via micropyle into one synergid guided by filiform apparatus.',
      'Syngamy: 1st male gamete (n) + Egg (n) → Zygote (2n) → Embryo.',
      'Triple fusion: 2nd male gamete (n) + 2 polar nuclei (2n) → PEN (3n) → Endosperm.',
    ],
    examPoints: [
      'Double fertilisation is unique to angiosperms (flowering plants).',
      'Endosperm is triploid (3n) and nourishes the developing embryo.',
    ],
    terminology: ['Syngamy', 'Triple fusion', 'PEN', 'Filiform apparatus', 'Micropyle'],
  ),
  SimulationSpec(
    id: 'bio_menstrual',
    subject: BioSubject.biology,
    ncertChapter: 2,
    chapterTitle: 'Human Reproduction',
    title: 'Menstrual Cycle & Hormones',
    category: 'Human Physiology',
    summary:
        'Explore live pituitary (LH, FSH) and ovarian (Estrogen, Progesterone) hormone curves synced with uterine endometrial thickness across days 1–28.',
    equationOrRule: 'Day 14: LH Surge → Ovulation  |  Corpus luteum → Progesterone',
    sliders: [
      SimSliderSpec(
        key: 'day',
        label: 'Cycle Day',
        unit: 'Day',
        min: 1,
        max: 28,
        initial: 14,
        divisions: 27,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'LH Surge',
        description: 'Peaks around day 14, triggering rupture of Graafian follicle and release of secondary oocyte.',
      ),
      SimComponentInfo(
        name: 'FSH',
        description: 'Stimulates growth and maturation of ovarian follicles during follicular phase.',
      ),
      SimComponentInfo(
        name: 'Estrogen',
        description: 'Secreted by growing follicles; rebuilds the uterine endometrium.',
      ),
      SimComponentInfo(
        name: 'Progesterone',
        description: 'Secreted by corpus luteum; essential for maintaining endometrium for implantation.',
      ),
    ],
    steps: [
      'Days 1–5 (Menstrual phase): Shedding of endometrium as progesterone falls.',
      'Days 6–13 (Follicular phase): FSH matures follicle; estrogen rises.',
      'Day 14 (Ovulatory phase): Rapid LH surge triggers ovulation.',
      'Days 15–28 (Luteal phase): Corpus luteum secretes progesterone; endometrium thickens.',
    ],
    examPoints: [
      'Both LH and FSH attain a peak level in the middle of the cycle (~day 14).',
      'Corpus luteum degenerates into corpus albicans if fertilisation does not occur.',
    ],
    terminology: ['Menarche', 'Menopause', 'Graafian follicle', 'Corpus luteum', 'Endometrium'],
  ),
  SimulationSpec(
    id: 'bio_dna_rep',
    subject: BioSubject.biology,
    ncertChapter: 5,
    chapterTitle: 'Molecular Basis of Inheritance',
    title: 'DNA Replication Fork',
    category: 'Molecular Genetics',
    summary:
        'Animate helicase unwinding the double helix with continuous leading-strand (5′→3′) and discontinuous lagging-strand (Okazaki fragments) synthesis.',
    equationOrRule: 'DNA Polymerase III: polymerises strictly 5′ → 3′ direction',
    components: [
      SimComponentInfo(
        name: 'DNA Helicase',
        description: 'Unwinds the two antiparallel parental DNA strands at the replication fork.',
      ),
      SimComponentInfo(
        name: 'Leading Strand',
        description: 'Synthesised continuously toward the fork on the 3′→5′ template strand.',
      ),
      SimComponentInfo(
        name: 'Lagging Strand',
        description: 'Synthesised discontinuously as Okazaki fragments away from the fork on the 5′→3′ template.',
      ),
      SimComponentInfo(
        name: 'DNA Ligase',
        description: 'Joins Okazaki fragments covalently into a continuous strand.',
      ),
    ],
    steps: [
      'Initiation begins at origin of replication (ori).',
      'Helicase breaks hydrogen bonds to create the Y-shaped replication fork.',
      'DNA-dependent DNA polymerase adds dNTPs strictly in the 5′→3′ direction.',
      'Leading strand grows continuously; lagging strand forms Okazaki fragments.',
      'DNA ligase seals the nicks between Okazaki fragments.',
    ],
    examPoints: [
      'DNA replication is semi-conservative (proved by Meselson and Stahl, 1958).',
      'dNTPs serve dual purpose: act as substrates and provide energy for polymerisation.',
    ],
    terminology: ['Semi-conservative', 'Okazaki fragments', 'Helicase', 'DNA ligase', 'ori'],
  ),
  SimulationSpec(
    id: 'bio_transcription',
    subject: BioSubject.biology,
    ncertChapter: 5,
    chapterTitle: 'Molecular Basis of Inheritance',
    title: 'Transcription (DNA → mRNA)',
    category: 'Molecular Genetics',
    summary:
        'Watch RNA polymerase traverse the 3′→5′ template strand to synthesise complementary mRNA in the 5′→3′ direction with Uracil pairing Adenine.',
    equationOrRule: 'Template (3′→5′)  ⇒  mRNA (5′→3′): A↔U, T↔A, G↔C, C↔G',
    components: [
      SimComponentInfo(
        name: 'RNA Polymerase',
        description: 'Catalyses 5′→3′ RNA polymerisation using ribonucleoside triphosphates (NTPs).',
      ),
      SimComponentInfo(
        name: 'Template Strand (3′→5′)',
        description: 'Strand read by RNA polymerase to determine the mRNA base sequence.',
      ),
      SimComponentInfo(
        name: 'Coding Strand (5′→3′)',
        description: 'Has the same sequence as mRNA except thymine (T) instead of uracil (U).',
      ),
      SimComponentInfo(
        name: 'Nascent mRNA',
        description: 'Single-stranded RNA transcript synthesised in the 5′→3′ direction.',
      ),
    ],
    steps: [
      'Initiation: Sigma (σ) factor guides RNA polymerase to the promoter.',
      'Elongation: Double helix opens locally; RNA nucleotides pair with template.',
      'Base rule: Adenine pairs with Uracil (U), Guanine with Cytosine (C).',
      'Termination: Rho (ρ) factor triggers release of RNA transcript and polymerase.',
    ],
    examPoints: [
      'In eukaryotes, RNA Pol II transcribes hnRNA which undergoes capping, tailing & splicing.',
      'Only one strand is copied so two complementary RNA molecules do not form dsRNA.',
    ],
    terminology: ['Promoter', 'Terminator', 'Sigma factor', 'Rho factor', 'Splicing'],
  ),
  SimulationSpec(
    id: 'bio_lac_operon',
    subject: BioSubject.biology,
    ncertChapter: 5,
    chapterTitle: 'Molecular Basis of Inheritance',
    title: 'Lac Operon (Gene Regulation)',
    category: 'Molecular Genetics',
    summary:
        'Toggle Lactose ON/OFF to observe repressor binding at the operator versus allolactose induction enabling lacZ, lacY, and lacA transcription.',
    equationOrRule: 'Lactose OFF → Repressor ON → Genes OFF  |  Lactose ON → Inducer binds → Genes ON',
    toggles: [
      SimToggleSpec(
        key: 'lactose',
        label: 'Lactose (Inducer)',
        onLabel: 'PRESENT (ON)',
        offLabel: 'ABSENT (OFF)',
        initial: true,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'Regulator Gene (i)',
        description: 'Constitutively codes for the active lac repressor protein.',
      ),
      SimComponentInfo(
        name: 'Operator (o)',
        description: 'Switch site where active repressor binds to block RNA polymerase.',
      ),
      SimComponentInfo(
        name: 'lacZ (β-galactosidase)',
        description: 'Hydrolyses lactose into glucose and galactose.',
      ),
      SimComponentInfo(
        name: 'lacY & lacA',
        description: 'lacY codes permease (entry of lactose); lacA codes transacetylase.',
      ),
    ],
    steps: [
      'i gene constitutively synthesises repressor mRNA and active repressor protein.',
      'When lactose is absent, repressor binds the operator, blocking RNA polymerase.',
      'When lactose (allolactose) is present, it binds and inactivates the repressor.',
      'RNA polymerase transcribes polycistronic lacZ, lacY, and lacA mRNA.',
    ],
    examPoints: [
      'Lac operon is a classic example of negative regulation (Jacob & Monod, 1961).',
      'Always remember: i gene stands for inhibitor, NOT inducer.',
    ],
    terminology: ['Operon', 'Polycistronic', 'Repressor', 'Permease', 'β-galactosidase'],
  ),
  SimulationSpec(
    id: 'bio_pcr',
    subject: BioSubject.biology,
    ncertChapter: 9,
    chapterTitle: 'Biotechnology: Principles and Processes',
    title: 'PCR Thermal Cycling',
    category: 'Biotechnology',
    summary:
        'Animate Denaturation (94°C), Annealing (54°C), and Extension (72°C) with thermostable Taq polymerase and live exponential 2ⁿ amplification.',
    equationOrRule: 'DNA Copies after n cycles = 2ⁿ  (30 cycles ≈ 1 billion copies)',
    sliders: [
      SimSliderSpec(
        key: 'cycles',
        label: 'PCR Cycles (n)',
        unit: '',
        min: 1,
        max: 12,
        initial: 4,
        divisions: 11,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'Denaturation (~94°C)',
        description: 'High heat breaks hydrogen bonds, separating dsDNA into two single strands.',
      ),
      SimComponentInfo(
        name: 'Annealing (~54°C)',
        description: 'Two oligonucleotide primers bind specifically to the 3′ ends of templates.',
      ),
      SimComponentInfo(
        name: 'Extension (~72°C)',
        description: 'Thermostable Taq polymerase extends primers using dNTPs to form new strands.',
      ),
    ],
    steps: [
      'Heat reaction to ~94°C to denature double-stranded target DNA.',
      'Cool to ~54°C so forward and reverse primers anneal to target ends.',
      'Warm to ~72°C for Taq polymerase to synthesise complementary strands.',
      'Repeat cycle n times to amplify target DNA exponentially (2ⁿ copies).',
    ],
    examPoints: [
      'Taq polymerase is isolated from the thermophilic bacterium Thermus aquaticus.',
      'PCR was invented by Kary Mullis.',
    ],
    terminology: ['Denaturation', 'Annealing', 'Extension', 'Taq polymerase', 'Primers'],
  ),
  SimulationSpec(
    id: 'bio_eco_pyramid',
    subject: BioSubject.biology,
    ncertChapter: 12,
    chapterTitle: 'Ecosystem',
    title: 'Ecological Pyramids & 10% Law',
    category: 'Ecology',
    summary:
        'Switch interactively between Energy, Biomass, and Numbers pyramids and inspect Lindeman’s 10% energy transfer across trophic levels.',
    equationOrRule: 'E(n+1) = 0.10 × E(n)  (Energy pyramid is ALWAYS upright)',
    modeChoices: ['Energy', 'Biomass', 'Numbers'],
    sliders: [
      SimSliderSpec(
        key: 'producerE',
        label: 'Producer Energy',
        unit: 'J',
        min: 1000,
        max: 10000,
        initial: 10000,
        divisions: 9,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'Producers (T1)',
        description: 'Autotrophs capturing ~1–5% of PAR; base of the ecological pyramid.',
      ),
      SimComponentInfo(
        name: 'Primary Consumers (T2)',
        description: 'Herbivores receiving only ~10% of energy stored in producers.',
      ),
      SimComponentInfo(
        name: 'Secondary Consumers (T3)',
        description: 'Carnivores receiving ~10% of T2 energy (~1% of producer energy).',
      ),
      SimComponentInfo(
        name: 'Tertiary Consumers (T4)',
        description: 'Top carnivores receiving only ~0.1% of original producer energy.',
      ),
    ],
    steps: [
      'Select Energy, Biomass, or Numbers mode above the pyramid.',
      'Adjust Producer Energy to compute exact 10% energy transfer to T2, T3, T4.',
      'Observe why energy pyramids can never be inverted (heat loss at each step).',
    ],
    examPoints: [
      'Pyramid of biomass in the sea is generally inverted (small phytoplankton biomass supports larger zooplankton).',
      'Energy lost at each trophic transfer is dissipated as metabolic heat.',
    ],
    terminology: ['Trophic level', '10% law', 'Standing crop', 'Biomass', 'PAR'],
  ),

  // ────────────────────────────── CHEMISTRY (6) ──────────────────────────────
  SimulationSpec(
    id: 'chem_colligative',
    subject: BioSubject.chemistry,
    ncertChapter: 1,
    chapterTitle: 'Solutions',
    title: 'Colligative Properties',
    category: 'Physical Chemistry',
    summary:
        'Adjust non-volatile solute molality and van’t Hoff factor to visualise Raoult’s vapour pressure lowering, ΔTb elevation, and ΔTf depression live.',
    equationOrRule: 'ΔTb = i · Kb · m   |   ΔTf = i · Kf · m',
    sliders: [
      SimSliderSpec(
        key: 'molality',
        label: 'Molality (m)',
        unit: 'mol/kg',
        min: 0.0,
        max: 4.0,
        initial: 1.5,
        divisions: 40,
      ),
      SimSliderSpec(
        key: 'iFactor',
        label: "van't Hoff (i)",
        unit: '',
        min: 1.0,
        max: 3.0,
        initial: 1.0,
        divisions: 2,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'Pure Solvent Curve',
        description: 'Higher vapour pressure at every temperature compared to the solution.',
      ),
      SimComponentInfo(
        name: 'Solution Curve',
        description: 'Lowered vapour pressure shifts freezing point down (ΔTf) and boiling point up (ΔTb).',
      ),
      SimComponentInfo(
        name: 'van’t Hoff Factor (i)',
        description: '1 for glucose/urea, ~2 for NaCl, ~3 for BaCl₂ (complete dissociation).',
      ),
    ],
    steps: [
      'Start at m = 0 to compare pure water (Tb = 373.15 K, Tf = 273.15 K).',
      'Increase molality (m) and observe vapour pressure drop.',
      'Increase i from 1 to 2 or 3 to simulate ionic electrolytes like NaCl / BaCl₂.',
    ],
    examPoints: [
      'Colligative properties depend only on number of solute particles, NOT their nature.',
      'For water: Kb = 0.52 K kg mol⁻¹ and Kf = 1.86 K kg mol⁻¹.',
    ],
    terminology: ['Raoult’s law', 'Ebullioscopic constant', 'Cryoscopic constant', 'Molality'],
  ),
  SimulationSpec(
    id: 'chem_daniell',
    subject: BioSubject.chemistry,
    ncertChapter: 2,
    chapterTitle: 'Electrochemistry',
    title: 'Daniell Cell (Galvanic)',
    category: 'Electrochemistry',
    summary:
        'Animate electrons flowing from Zn anode to Cu cathode, K⁺/Cl⁻ ion migration through the salt bridge, and live oxidation/reduction reactions.',
    equationOrRule: 'Zn | Zn²⁺(1M) || Cu²⁺(1M) | Cu   |   E°cell = +1.10 V',
    components: [
      SimComponentInfo(
        name: 'Zn Anode (−)',
        description: 'Oxidation occurs: Zn(s) → Zn²⁺(aq) + 2e⁻. Mass of Zn rod decreases.',
      ),
      SimComponentInfo(
        name: 'Cu Cathode (+)',
        description: 'Reduction occurs: Cu²⁺(aq) + 2e⁻ → Cu(s). Copper deposits on rod.',
      ),
      SimComponentInfo(
        name: 'Salt Bridge (KCl)',
        description: 'Maintains electrical neutrality by migrating Cl⁻ to anode and K⁺ to cathode.',
      ),
      SimComponentInfo(
        name: 'External Wire',
        description: 'Carries electrons from anode (Zn) to cathode (Cu); conventional current flows opposite.',
      ),
    ],
    steps: [
      'Zn oxidises at the negative anode releasing two electrons.',
      'Electrons travel through the external circuit toward the Cu cathode.',
      'Cu²⁺ ions in solution gain electrons and plate as metallic Cu.',
      'K⁺ and Cl⁻ ions migrate out of the salt bridge to prevent charge build-up.',
    ],
    examPoints: [
      'E°cell = E°cathode − E°anode = +0.34 − (−0.76) = +1.10 V.',
      'Remember LOAN: Left, Oxidation, Anode, Negative.',
    ],
    terminology: ['Anode', 'Cathode', 'Salt bridge', 'Electrode potential', 'Oxidation'],
  ),
  SimulationSpec(
    id: 'chem_kinetics',
    subject: BioSubject.chemistry,
    ncertChapter: 3,
    chapterTitle: 'Chemical Kinetics',
    title: 'Order of Reaction & Half-Life',
    category: 'Physical Chemistry',
    summary:
        'Switch between Zero, First, and Second order reactions, tune rate constant k, and compare real [R] vs time decay curves and t½ formulas.',
    equationOrRule: 'Zero: t½ = [R]₀/2k   |   First: t½ = 0.693/k   |   Second: t½ = 1/(k[R]₀)',
    modeChoices: ['Zero Order', 'First Order', 'Second Order'],
    sliders: [
      SimSliderSpec(
        key: 'k',
        label: 'Rate Constant k',
        unit: '',
        min: 0.2,
        max: 2.0,
        initial: 0.8,
        divisions: 18,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'Zero Order',
        description: 'Linear drop in concentration [R] = [R]₀ − kt; t½ depends on [R]₀.',
      ),
      SimComponentInfo(
        name: 'First Order',
        description: 'Exponential decay [R] = [R]₀ e⁻ᵏᵗ; half-life t½ = 0.693/k is independent of [R]₀.',
      ),
      SimComponentInfo(
        name: 'Second Order',
        description: 'Steeper initial drop then long tail: 1/[R] = 1/[R]₀ + kt.',
      ),
    ],
    steps: [
      'Toggle between Zero, First, and Second order curves.',
      'Increase rate constant k to speed up reactant consumption.',
      'Observe the marked half-life point where [R] reaches 0.5 [R]₀.',
    ],
    examPoints: [
      'All radioactive decays follow first-order kinetics.',
      'For first-order reactions, t99.9% ≈ 10 × t50%.',
    ],
    terminology: ['Rate constant', 'Half-life', 'Integrated rate law', 'Order of reaction'],
  ),
  SimulationSpec(
    id: 'chem_arrhenius',
    subject: BioSubject.chemistry,
    ncertChapter: 3,
    chapterTitle: 'Chemical Kinetics',
    title: 'Arrhenius & Catalyst Curve',
    category: 'Physical Chemistry',
    summary:
        'Toggle a catalyst ON/OFF to visualise the lowered activation energy (Ea) barrier while ΔH (enthalpy change) stays completely unchanged.',
    equationOrRule: 'k = A · e^(−Ea / RT)',
    toggles: [
      SimToggleSpec(
        key: 'catalyst',
        label: 'Catalyst',
        onLabel: 'WITH CATALYST',
        offLabel: 'UNCATALYSED',
        initial: true,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'Activation Energy (Ea)',
        description: 'Minimum energy barrier required for effective collisions to form products.',
      ),
      SimComponentInfo(
        name: 'Transition State Peak',
        description: 'High-energy activated complex at the peak of the potential energy curve.',
      ),
      SimComponentInfo(
        name: 'ΔH (Enthalpy Change)',
        description: 'Difference E(products) − E(reactants); unaltered by catalyst.',
      ),
    ],
    steps: [
      'Inspect the higher uncatalysed pathway peak.',
      'Toggle Catalyst ON to observe the alternate lower-Ea pathway.',
      'Confirm that reactant and product energy levels (ΔH) do not change.',
    ],
    examPoints: [
      'A catalyst lowers Ea equally for both forward and reverse reactions.',
      'It does NOT alter the equilibrium constant K or Gibbs energy ΔG.',
    ],
    terminology: ['Activation energy', 'Activated complex', 'Catalyst', 'Enthalpy'],
  ),
  SimulationSpec(
    id: 'chem_coord_geom',
    subject: BioSubject.chemistry,
    ncertChapter: 5,
    chapterTitle: 'Coordination Compounds',
    title: '3D Complex Geometries',
    category: 'Inorganic Chemistry',
    summary:
        'Rotate real 3D projections of Octahedral (sp³d²/d²sp³), Tetrahedral (sp³), and Square Planar (dsp²) coordination geometries.',
    equationOrRule: 'CN=6: Octahedral (90°)  |  CN=4: Tetrahedral (109.5°) or Sq. Planar (90°)',
    modeChoices: ['Octahedral', 'Tetrahedral', 'Square Planar'],
    sliders: [
      SimSliderSpec(
        key: 'rotY',
        label: 'Rotate Angle',
        unit: '°',
        min: 0,
        max: 360,
        initial: 35,
        divisions: 72,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'Central Metal Ion (M)',
        description: 'Lewis acid accepting lone pairs from surrounding donor ligands.',
      ),
      SimComponentInfo(
        name: 'Ligands (L)',
        description: 'Lewis bases coordinated to the metal at fixed geometric bond angles.',
      ),
      SimComponentInfo(
        name: 'Bond Angle',
        description: '90° in octahedral/square planar; 109.5° in tetrahedral complexes.',
      ),
    ],
    steps: [
      'Switch between Octahedral, Tetrahedral, and Square Planar complexes.',
      'Drag the Rotate Angle slider or press Play to orbit smoothly in 3D.',
      'Verify ligand coordination numbers and symmetrical bond angles.',
    ],
    examPoints: [
      '[Ni(CN)₄]²⁻ is diamagnetic and square planar (dsp²).',
      '[NiCl₄]²⁻ is paramagnetic with 2 unpaired e⁻ and tetrahedral (sp³).',
    ],
    terminology: ['Coordination number', 'Ligand', 'Hybridisation', 'Chelate'],
  ),
  SimulationSpec(
    id: 'chem_sn1_sn2',
    subject: BioSubject.chemistry,
    ncertChapter: 6,
    chapterTitle: 'Haloalkanes and Haloarenes',
    title: 'SN1 vs SN2 Mechanisms',
    category: 'Organic Chemistry',
    summary:
        'Compare concerted SN2 backside attack (Walden inversion) against two-step SN1 planar carbocation formation and racemisation.',
    equationOrRule: 'SN2: Rate = k[RX][Nu⁻] (Inversion)  |  SN1: Rate = k[RX] (Racemisation)',
    modeChoices: ['SN2 (1-Step)', 'SN1 (2-Step)'],
    components: [
      SimComponentInfo(
        name: 'Nucleophile (OH⁻)',
        description: 'Attacks electrophilic carbon from the backside in SN2, or either face in SN1.',
      ),
      SimComponentInfo(
        name: 'Leaving Group (X⁻)',
        description: 'Departs with bonding electron pair to form halide ion (I⁻ > Br⁻ > Cl⁻ > F⁻).',
      ),
      SimComponentInfo(
        name: 'Carbocation Intermediate',
        description: 'Planar sp² intermediate formed in SN1; stability order 3° > 2° > 1°.',
      ),
    ],
    steps: [
      'Choose SN2 (1-Step) to observe backside attack and umbrella inversion.',
      'Choose SN1 (2-Step) to observe leaving group loss forming planar carbocation.',
      'Play slowly to compare bond making vs bond breaking timing.',
    ],
    examPoints: [
      'SN2 reactivity: Methyl > 1° > 2° > 3° (steric hindrance dominates).',
      'SN1 reactivity: 3° > 2° > 1° > Methyl (carbocation stability dominates).',
    ],
    terminology: ['Walden inversion', 'Racemisation', 'Carbocation', 'Nucleophile'],
  ),

  // ─────────────────────────────── PHYSICS (8) ───────────────────────────────
  SimulationSpec(
    id: 'phy_dipole',
    subject: BioSubject.physics,
    ncertChapter: 1,
    chapterTitle: 'Electric Charges and Fields',
    title: 'Electric Dipole & Field Lines',
    category: 'Electrostatics',
    summary:
        'Visualise real vector-sum electric field lines around an equal and opposite dipole (+q, −q) and adjust charge separation 2a dynamically.',
    equationOrRule: 'p = q · 2a   |   E(axial) = 2kp/r³   |   E(equatorial) = kp/r³',
    sliders: [
      SimSliderSpec(
        key: 'sep',
        label: 'Separation (2a)',
        unit: 'cm',
        min: 2,
        max: 12,
        initial: 6,
        divisions: 20,
      ),
    ],
    components: [
      SimComponentInfo(
        name: '+q Positive Charge',
        description: 'Source where electric field lines originate radially outward.',
      ),
      SimComponentInfo(
        name: '−q Negative Charge',
        description: 'Sink where electric field lines terminate radially inward.',
      ),
      SimComponentInfo(
        name: 'Dipole Moment (p)',
        description: 'Vector pointing from −q to +q with magnitude p = q × 2a (SI unit: C·m).',
      ),
    ],
    steps: [
      'Trace field lines starting at +q and curving smoothly into −q.',
      'Increase separation (2a) to observe dipole moment p growing proportionally.',
      'Notice field lines are densest between charges and never intersect.',
    ],
    examPoints: [
      'For short dipoles, E(axial) = 2 × E(equatorial) at equal large distance r.',
      'Potential at every point on the equatorial plane of a dipole is ZERO.',
    ],
    terminology: ['Dipole moment', 'Axial line', 'Equatorial plane', 'Field line'],
  ),
  SimulationSpec(
    id: 'phy_capacitor',
    subject: BioSubject.physics,
    ncertChapter: 2,
    chapterTitle: 'Electrostatic Potential and Capacitance',
    title: 'Parallel Plate Capacitor',
    category: 'Electrostatics',
    summary:
        'Vary plate area A, separation d, and dielectric constant κ to compute real capacitance C = κε₀A/d in picofarads and visualise stored field.',
    equationOrRule: 'C = κ · ε₀ · A / d   (ε₀ = 8.85 × 10⁻¹² F/m)',
    sliders: [
      SimSliderSpec(
        key: 'area',
        label: 'Plate Area (A)',
        unit: 'cm²',
        min: 10,
        max: 100,
        initial: 50,
        divisions: 18,
      ),
      SimSliderSpec(
        key: 'dist',
        label: 'Separation (d)',
        unit: 'mm',
        min: 1,
        max: 10,
        initial: 2,
        divisions: 18,
      ),
      SimSliderSpec(
        key: 'kappa',
        label: 'Dielectric (κ)',
        unit: '',
        min: 1,
        max: 6,
        initial: 1,
        divisions: 5,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'Parallel Plates (+Q, −Q)',
        description: 'Equal and opposite charges create a nearly uniform field E = σ/ε₀ between plates.',
      ),
      SimComponentInfo(
        name: 'Dielectric Medium (κ)',
        description: 'Insulator polarises to oppose the field, increasing capacitance by factor κ.',
      ),
    ],
    steps: [
      'Increase Plate Area (A) to verify C increases linearly with A.',
      'Decrease Plate Separation (d) to watch capacitance surge (C ∝ 1/d).',
      'Raise dielectric κ > 1 to observe polarisation reducing net internal field.',
    ],
    examPoints: [
      'Energy stored: U = ½CV² = Q²/(2C) = ½QV.',
      'Uniform electric field between plates ignores small edge fringing.',
    ],
    terminology: ['Capacitance', 'Dielectric constant', 'Permittivity', 'Energy density'],
  ),
  SimulationSpec(
    id: 'phy_ohms',
    subject: BioSubject.physics,
    ncertChapter: 3,
    chapterTitle: 'Current Electricity',
    title: "Ohm's Law & Electron Drift",
    category: 'Current Electricity',
    summary:
        'Adjust voltage V and resistance R to drive real-time current I = V/R, power P = VI, and animated electron drift velocity inside the circuit.',
    equationOrRule: 'I = V / R   |   P = V · I = I²R',
    sliders: [
      SimSliderSpec(
        key: 'voltage',
        label: 'Voltage (V)',
        unit: 'V',
        min: 1,
        max: 24,
        initial: 12,
        divisions: 23,
      ),
      SimSliderSpec(
        key: 'resistance',
        label: 'Resistance (R)',
        unit: 'Ω',
        min: 2,
        max: 20,
        initial: 6,
        divisions: 18,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'DC Source (V)',
        description: 'Maintains potential difference across the resistor.',
      ),
      SimComponentInfo(
        name: 'Resistor (R)',
        description: 'Opposes electron flow via lattice collisions, dissipating heat P = I²R.',
      ),
      SimComponentInfo(
        name: 'Drift Electrons',
        description: 'Move from negative to positive terminal; speed increases with current I.',
      ),
    ],
    steps: [
      'Increase Voltage (V) at fixed R to see current I rise linearly.',
      'Increase Resistance (R) at fixed V to see current drop and electrons slow down.',
      'Compare live power dissipation P = V × I in watts.',
    ],
    examPoints: [
      'Conventional current flows opposite to the direction of electron drift.',
      'Ohm’s law holds strictly at constant temperature for ohmic conductors.',
    ],
    terminology: ['Drift velocity', 'Resistivity', 'Ohmic conductor', 'Joule heating'],
  ),
  SimulationSpec(
    id: 'phy_emi',
    subject: BioSubject.physics,
    ncertChapter: 6,
    chapterTitle: 'Electromagnetic Induction',
    title: "Faraday's Law & Lenz's Law",
    category: 'Magnetism & EMI',
    summary:
        'Move a bar magnet through a solenoid coil and watch live magnetic flux change, induced current direction, and galvanometer needle deflection.',
    equationOrRule: 'ε = −N · (dΦB / dt)',
    components: [
      SimComponentInfo(
        name: 'Bar Magnet (N–S)',
        description: 'Moving magnet changes magnetic flux ΦB linked with the coil.',
      ),
      SimComponentInfo(
        name: 'Solenoid Coil (N turns)',
        description: 'Produces induced EMF opposing the change in magnetic flux.',
      ),
      SimComponentInfo(
        name: 'Centre-Zero Galvanometer',
        description: 'Deflects left or right depending on the direction of induced current.',
      ),
    ],
    steps: [
      'Magnet moves toward the coil: flux increases, galvanometer deflects one way.',
      'Magnet stops briefly inside coil: dΦ/dt = 0 so induced current is ZERO.',
      'Magnet pulls away: flux decreases, galvanometer deflects the opposite way.',
    ],
    examPoints: [
      'The negative sign in ε = −N(dΦ/dt) expresses Lenz’s law (conservation of energy).',
      'Faster magnet motion produces a larger induced EMF.',
    ],
    terminology: ['Magnetic flux', 'Lenz’s law', 'Induced EMF', 'Galvanometer'],
  ),
  SimulationSpec(
    id: 'phy_ac_gen',
    subject: BioSubject.physics,
    ncertChapter: 7,
    chapterTitle: 'Alternating Current',
    title: 'AC Generator & Sine Wave',
    category: 'AC & EM Waves',
    summary:
        'Rotate an armature coil in a uniform magnetic field synced in real time with the live sinusoidal output ε(t) = ε₀ sin(ωt).',
    equationOrRule: 'ε(t) = N · B · A · ω · sin(ωt) = ε₀ sin(ωt)',
    sliders: [
      SimSliderSpec(
        key: 'freq',
        label: 'Speed (ω)',
        unit: 'x',
        min: 0.5,
        max: 2.5,
        initial: 1.0,
        divisions: 8,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'Rotating Armature',
        description: 'Rectangular coil rotated mechanically in a uniform magnetic field B.',
      ),
      SimComponentInfo(
        name: 'Slip Rings & Brushes',
        description: 'Maintain sliding electrical contact delivering alternating current.',
      ),
      SimComponentInfo(
        name: 'Sinusoidal EMF',
        description: 'Reverses polarity every half-revolution (max when coil plane ∥ B).',
      ),
    ],
    steps: [
      'When coil plane is perpendicular to B (θ = 0°), flux is max but EMF is ZERO.',
      'When coil plane is parallel to B (θ = 90°), flux is zero but EMF is MAXIMUM (+ε₀).',
      'After 180°, induced EMF reverses direction (−ε₀), forming alternating current.',
    ],
    examPoints: [
      'In India, domestic AC frequency is f = 50 Hz (angular speed ω = 100π rad/s).',
      'Vrms = V₀ / √2 ≈ 0.707 V₀.',
    ],
    terminology: ['Armature', 'Slip rings', 'Peak EMF', 'RMS value', 'Phase'],
  ),
  SimulationSpec(
    id: 'phy_optics',
    subject: BioSubject.physics,
    ncertChapter: 9,
    chapterTitle: 'Ray Optics and Optical Instruments',
    title: 'Convex Lens Ray Tracing',
    category: 'Optics',
    summary:
        'Drag object distance u past 2F, F, and inside F to trace principal rays live and solve image distance v and magnification m using 1/f = 1/v − 1/u.',
    equationOrRule: '1/f = 1/v − 1/u   |   m = v / u',
    sliders: [
      SimSliderSpec(
        key: 'u',
        label: 'Object Distance |u|',
        unit: 'cm',
        min: 6,
        max: 45,
        initial: 28,
        divisions: 39,
      ),
      SimSliderSpec(
        key: 'f',
        label: 'Focal Length f',
        unit: 'cm',
        min: 8,
        max: 16,
        initial: 10,
        divisions: 8,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'Parallel Ray',
        description: 'Enters parallel to principal axis and refracts through second focus F₂.',
      ),
      SimComponentInfo(
        name: 'Optical Centre Ray',
        description: 'Passes straight through optical centre O without deviation.',
      ),
      SimComponentInfo(
        name: 'Formed Image',
        description: 'Real & inverted for |u| > f; virtual, erect & magnified for |u| < f.',
      ),
    ],
    steps: [
      'Place object beyond 2F: image is real, inverted, diminished between F and 2F.',
      'Place object at 2F: image forms at 2F with exact same size (m = −1).',
      'Move object inside F: rays diverge to form a virtual, erect, magnified image.',
    ],
    examPoints: [
      'Lens power P = 1 / f(m) in Dioptre (D); convex lens has positive power.',
      'Use Cartesian sign convention strictly: u is negative for real objects.',
    ],
    terminology: ['Principal focus', 'Optical centre', 'Magnification', 'Dioptre'],
  ),
  SimulationSpec(
    id: 'phy_ydse',
    subject: BioSubject.physics,
    ncertChapter: 10,
    chapterTitle: 'Wave Optics',
    title: "Young's Double-Slit (YDSE)",
    category: 'Optics',
    summary:
        'Adjust wavelength λ and slit separation d to render the real interference intensity pattern I = 4I₀ cos²(δ/2) and live fringe width β = λD/d.',
    equationOrRule: 'Fringe Width  β = λ · D / d',
    sliders: [
      SimSliderSpec(
        key: 'wavelength',
        label: 'Wavelength (λ)',
        unit: 'nm',
        min: 400,
        max: 700,
        initial: 550,
        divisions: 30,
      ),
      SimSliderSpec(
        key: 'slitD',
        label: 'Slit Gap (d)',
        unit: 'mm',
        min: 0.2,
        max: 1.0,
        initial: 0.5,
        divisions: 16,
      ),
    ],
    components: [
      SimComponentInfo(
        name: 'Coherent Slits (S₁, S₂)',
        description: 'Emit monochromatic waves with constant phase difference.',
      ),
      SimComponentInfo(
        name: 'Bright Fringes (Maxima)',
        description: 'Constructive interference where path difference Δx = nλ.',
      ),
      SimComponentInfo(
        name: 'Dark Fringes (Minima)',
        description: 'Destructive interference where path difference Δx = (2n+1)λ/2.',
      ),
    ],
    steps: [
      'Move wavelength λ from violet (400 nm) to red (700 nm): colour & fringe width widen.',
      'Decrease slit separation d: fringes spread further apart (β ∝ 1/d).',
      'Inspect equal-width bright and dark intensity bands on the screen.',
    ],
    examPoints: [
      'YDSE proves the wave nature of light via superposition.',
      'Fringe width is independent of order n for small angles.',
    ],
    terminology: ['Coherent sources', 'Path difference', 'Fringe width', 'Superposition'],
  ),
  SimulationSpec(
    id: 'phy_logic_gates',
    subject: BioSubject.physics,
    ncertChapter: 14,
    chapterTitle: 'Semiconductor Electronics: Materials, Devices and Simple Circuits',
    title: 'Logic Gates & Truth Table',
    category: 'Electronics',
    summary:
        'Toggle inputs A and B and switch between AND, OR, NOT, NAND, NOR, and XOR gates with live glowing signal flow and highlighted truth table rows.',
    equationOrRule: 'Universal Gates: NAND & NOR can construct any Boolean function',
    modeChoices: ['AND', 'OR', 'NAND', 'NOR', 'XOR', 'NOT'],
    toggles: [
      SimToggleSpec(
        key: 'inA',
        label: 'Input A',
        onLabel: 'HIGH (1)',
        offLabel: 'LOW (0)',
        initial: true,
      ),
      SimToggleSpec(
        key: 'inB',
        label: 'Input B',
        onLabel: 'HIGH (1)',
        offLabel: 'LOW (0)',
        initial: false,
      ),
    ],
    hasAnimation: false,
    components: [
      SimComponentInfo(
        name: 'Input Terminals (A, B)',
        description: 'Digital binary inputs taking logic states 0 (LOW) or 1 (HIGH).',
      ),
      SimComponentInfo(
        name: 'Gate Symbol',
        description: 'Performs Boolean operation according to the selected logic family.',
      ),
      SimComponentInfo(
        name: 'Output (Y) & Truth Table',
        description: 'Highlights the exact active row corresponding to current A and B inputs.',
      ),
    ],
    steps: [
      'Choose a gate: AND, OR, NAND, NOR, XOR, or NOT.',
      'Toggle Input A and Input B between 0 and 1.',
      'Observe the live glowing output wire and highlighted row in the truth table.',
    ],
    examPoints: [
      'NAND and NOR are called universal gates.',
      'De Morgan’s Laws: (A·B)′ = A′ + B′  and  (A+B)′ = A′ · B′.',
    ],
    terminology: ['Boolean algebra', 'Truth table', 'Universal gate', 'De Morgan’s law'],
  ),
];

List<SimulationSpec> simulationsForSubject(BioSubject subject) =>
    allSimulations.where((s) => s.subject == subject).toList(growable: false);
