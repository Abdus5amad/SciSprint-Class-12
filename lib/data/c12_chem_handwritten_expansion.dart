import 'c12_bio_handwritten_expansion.dart';

/// Extra rich, NCERT-based handwritten notebook study pages for all
/// **10 Class 12 Chemistry chapters** (Ch 01–10).
/// Gives every chapter deep explanations, solved numericals, named reactions,
/// distinguishing tests, exceptions, and board exam tips.
const Map<String, List<ExtraNotebookPage>> chemistryExtraNotebookPages = {
  'chem12_ch01': [
    ExtraNotebookPage(
      badge: '★ Concentration Terms',
      title: 'Molarity, Molality, Mole Fraction & Henry’s Law',
      intro:
          'Choose temperature-independent concentration units for accurate physical chemistry calculations.',
      points: [
        'Molarity (M) = moles of solute / volume of solution (L) — depends on TEMPERATURE.',
        'Molality (m) = moles of solute / mass of solvent (kg) — temperature INDEPENDENT.',
        'Mole fraction (xA) = nA / (nA + nB); sum of all mole fractions = 1.',
        'Henry’s Law: p = KH · x (higher KH → LOWER solubility of gas in liquid).',
        'Applications: soda water bottling, scuba divers’ bends (He dilution), anoxia at high altitudes.',
      ],
      boxTitle: 'Solved Numerical (Quick Example)',
      boxLines: [
        '• Find molality of 4 g NaOH (M = 40) in 500 g water:',
        '  n = 4/40 = 0.1 mol; m = 0.1 / 0.5 kg = 0.2 mol kg⁻¹.',
      ],
      examTip: 'Always state why molality is preferred over molarity — volume changes with temperature, mass does not.',
    ),
    ExtraNotebookPage(
      badge: '★ Ideal vs Non-Ideal',
      title: 'Raoult’s Law Deviations & Azeotropes',
      intro:
          'Non-ideal solutions deviate positively or negatively from Raoult’s law based on A–B vs A–A/B–B forces.',
      points: [
        'Ideal solution: ΔHmix = 0, ΔVmix = 0; A–B ≈ A–A, B–B (n-hexane + n-heptane, benzene + toluene).',
        'Positive deviation: A–B weaker than A–A/B–B → ΔHmix > 0, ΔVmix > 0 (ethanol + acetone). Forms MINIMUM boiling azeotrope.',
        'Negative deviation: A–B stronger than A–A/B–B → ΔHmix < 0, ΔVmix < 0 (chloroform + acetone, HCl + H2O). Forms MAXIMUM boiling azeotrope.',
        'Azeotropes are constant-boiling mixtures that CANNOT be separated by fractional distillation.',
      ],
      commonMistake: 'Minimum boiling azeotrope corresponds to POSITIVE deviation (higher VP → boils lower!).',
    ),
    ExtraNotebookPage(
      badge: '★ Colligative Properties',
      title: 'Four Colligative Properties & van’t Hoff Factor (i)',
      intro:
          'Colligative properties depend strictly on the NUMBER of solute particles, never on their identity.',
      points: [
        'Relative lowering of VP: (p° − p) / p° = i · xB.',
        'Elevation in boiling point: ΔTb = i · Kb · m.',
        'Depression in freezing point: ΔTf = i · Kf · m.',
        'Osmotic pressure: π = i · C · R · T (best method to find molar mass of proteins & polymers!).',
        'Dissociation (NaCl → i ≈ 2, K2SO4 → i ≈ 3); Association (benzoic acid in benzene → dimer, i ≈ 0.5).',
      ],
      boxTitle: 'Solved Numerical (Freezing Point)',
      boxLines: [
        '• 1 m aqueous NaCl (complete dissociation, i = 2, Kf = 1.86):',
        '  ΔTf = 2 × 1.86 × 1 = 3.72 K → Tf = 273.15 − 3.72 = 269.43 K.',
      ],
      examTip: 'Reverse osmosis (RO) occurs when external pressure applied on solution exceeds osmotic pressure (π).',
    ),
  ],
  'chem12_ch02': [
    ExtraNotebookPage(
      badge: '★ Nernst & Gibbs Energy',
      title: 'Nernst Equation, Equilibrium & ΔG°',
      intro:
          'The Nernst equation links cell EMF to non-standard ion concentrations and thermodynamic spontaneity.',
      points: [
        'Ecell = E°cell − (0.0591 / n) · log10([Products] / [Reactants]) at 298 K.',
        'At equilibrium: Ecell = 0 → E°cell = (0.0591 / n) · log10 Kc.',
        'Standard Gibbs energy: ΔG° = −n · F · E°cell (F = 96,487 ≈ 96,500 C/mol).',
        'Spontaneous reaction requires: Ecell > 0 and ΔG < 0.',
      ],
      boxTitle: 'Solved Numerical (Daniell Cell at 298 K)',
      boxLines: [
        '• Zn(s) + Cu²⁺(0.01 M) → Zn²⁺(0.1 M) + Cu(s), E° = 1.10 V, n = 2:',
        '  E = 1.10 − (0.0591/2) log(0.1/0.01) = 1.10 − 0.0295 = 1.07 V.',
      ],
      examTip: 'Always write pure solids and liquids as 1 in the reaction quotient Q.',
    ),
    ExtraNotebookPage(
      badge: '★ Conductivity & Dilution',
      title: 'Specific (κ) vs Molar (Λm) Conductivity & Kohlrausch Law',
      intro:
          'Dilution lowers conductivity κ per unit volume, yet INCREASES molar conductivity Λm sharply.',
      points: [
        'Conductivity κ = (1/R) × (l/A) — unit: S cm⁻¹ (or S m⁻¹); l/A is the cell constant (G*).',
        'Molar conductivity Λm = (κ × 1000) / M — unit: S cm² mol⁻¹.',
        'On dilution: κ DECREASES (fewer ions per cm³), while Λm INCREASES (greater mobility & dissociation).',
        'Kohlrausch’s Law: Λ°m = ν+ λ°+ + ν− λ°− (used to find Λ°m of weak electrolytes like CH3COOH).',
      ],
      commonMistake: 'Strong electrolytes show a linear √c plot (Debye-Hückel); weak electrolytes curve steeply upward.',
    ),
    ExtraNotebookPage(
      badge: '★ Faraday & Batteries',
      title: 'Faraday’s Laws of Electrolysis, Batteries & Corrosion',
      intro:
          'Quantitative electrolysis connects electrical charge passed (Q = I·t) to mass deposited at electrodes.',
      points: [
        'First law: m = Z · I · t = (Molar mass / nF) · I · t.',
        'Second law: m1 / E1 = m2 / E2 for cells connected in series.',
        'Lead storage battery: Pb anode, PbO2 cathode, 38% H2SO4 electrolyte (rechargeable).',
        'H2–O2 fuel cell (Apollo mission): clean energy producing only water as byproduct (~70% efficiency).',
        'Rusting of iron: anodic oxidation Fe → Fe²⁺ + 2e⁻; cathodic reduction O2 + 4H⁺ + 4e⁻ → 2H2O.',
      ],
      examTip: '1 Faraday = 96,500 C deposits 1 gram equivalent of any substance.',
    ),
  ],
  'chem12_ch03': [
    ExtraNotebookPage(
      badge: '★ Integrated Rate Laws',
      title: 'Zero-Order & First-Order Integrated Equations + Graphs',
      intro:
          'Master the integrated forms, half-lives, and straight-line plots tested every year in Board exams.',
      points: [
        'Zero order: [R] = −kt + [R]0 (straight line [R] vs t, slope = −k); t½ = [R]0 / (2k).',
        'First order: k = (2.303 / t) log([R]0 / [R]); straight line log[R] vs t, slope = −k / 2.303.',
        'First-order half-life: t½ = 0.693 / k (completely independent of [R]0!).',
        'General unit of rate constant: (mol L⁻¹)^(1−n) s⁻¹.',
      ],
      boxTitle: 'Solved Numerical (First-Order Decay)',
      boxLines: [
        '• If t½ = 10 min, find time for 75% completion:',
        '  75% done = 25% left = 2 half-lives → t = 2 × 10 = 20 min!',
      ],
      examTip: 'Remember shortcut: 75% = 2 t½, 87.5% = 3 t½, 99.9% ≈ 10 t½.',
    ),
    ExtraNotebookPage(
      badge: '★ Order vs Molecularity',
      title: 'Order vs Molecularity & Pseudo First-Order Reactions',
      intro:
          'Do not mix up the experimental power sum (order) with the theoretical colliding count (molecularity).',
      points: [
        'Order: experimental, can be 0 / integer / fraction; applies to elementary & complex reactions.',
        'Molecularity: theoretical, always a positive integer (1, 2, or 3); applies ONLY to elementary reactions.',
        'Rate-determining step (RDS): the SLOWEST step in a multi-step mechanism governs overall rate.',
        'Pseudo first-order: acid hydrolysis of ethyl acetate or inversion of cane sugar (water in huge excess).',
      ],
      commonMistake: 'A reaction with molecularity > 3 is practically impossible due to rare simultaneous collisions.',
    ),
    ExtraNotebookPage(
      badge: '★ Arrhenius & Collision',
      title: 'Temperature Dependence, Arrhenius & Collision Theory',
      intro:
          'A 10 °C rise in temperature roughly doubles the rate constant of most chemical reactions.',
      points: [
        'Arrhenius equation: k = A · e^(−Ea/RT).',
        'Two-temperature form: log(k2 / k1) = (Ea / 2.303 R) · [(T2 − T1) / (T1 T2)].',
        'Collision theory: Rate = P · ZAB · e^(−Ea/RT), where P is steric orientation factor and ZAB is collision frequency.',
        'Catalyst lowers Ea and provides an alternate route — never alters ΔH or equilibrium constant K.',
      ],
      examTip: 'Always convert temperature to KELVIN (K = °C + 273) and match Ea units with R (8.314 J mol⁻¹ K⁻¹).',
    ),
  ],
  'chem12_ch04': [
    ExtraNotebookPage(
      badge: '★ Electronic Trends',
      title: 'd-Block Properties, Colours & Magnetic Moments',
      intro:
          'Transition metals exhibit variable oxidation states, coloured complexes, catalysis, and alloy formation.',
      points: [
        'Exceptional ground-state configs: Cr = [Ar] 3d⁵ 4s¹; Cu = [Ar] 3d¹⁰ 4s¹.',
        'Zn, Cd, Hg have fully filled d¹⁰ orbitals in both ground & common oxidation states — NOT true transition metals.',
        'Paramagnetism rises with unpaired d-electrons: μ = √(n(n + 2)) BM.',
        'Colour arises from d–d transitions; d⁰ (Sc³⁺, Ti⁴⁺) and d¹⁰ (Cu⁺, Zn²⁺) ions are colourless.',
      ],
      boxTitle: 'Spin-Only Magnetic Moment Quick Table',
      boxLines: [
        '• n = 1 → 1.73 BM  |  n = 2 → 2.84 BM  |  n = 3 → 3.87 BM',
        '• n = 4 → 4.90 BM  |  n = 5 → 5.92 BM',
      ],
      examTip: 'KMnO4 and K2Cr2O7 are intensely coloured due to charge-transfer (NOT d–d transitions).',
    ),
    ExtraNotebookPage(
      badge: '★ KMnO4 & K2Cr2O7',
      title: 'Preparation & Oxidising Reactions of K2Cr2O7 & KMnO4',
      intro:
          'Master the pH-dependent interconversion and classic acidic oxidising half-reactions.',
      points: [
        'Chromate (CrO4²⁻, yellow) in acid → Dichromate (Cr2O7²⁻, orange); reversed by alkali.',
        'Acidic K2Cr2O7: Cr2O7²⁻ + 14H⁺ + 6e⁻ → 2Cr³⁺ (green) + 7H2O.',
        'Acidic KMnO4: MnO4⁻ + 8H⁺ + 5e⁻ → Mn²⁺ (colourless) + 4H2O.',
        'Neutral/faintly alkaline KMnO4: MnO4⁻ + 2H2O + 3e⁻ → MnO2 (brown ppt) + 4OH⁻.',
      ],
      commonMistake: 'Always use dilute H2SO4 (NOT HCl) to acidify KMnO4 — HCl gets oxidised to Cl2 gas.',
    ),
    ExtraNotebookPage(
      badge: '★ f-Block Elements',
      title: 'Lanthanoids, Actinoids & Lanthanoid Contraction',
      intro:
          'Poor shielding by 4f and 5f electrons produces unique size similarities across 2nd and 3rd transition series.',
      points: [
        'Common oxidation state of lanthanoids: +3 (Eu²⁺ good reducing agent; Ce⁴⁺ good oxidising agent).',
        'Consequence of lanthanoid contraction: Zr ≈ Hf and Nb ≈ Ta in atomic radii (hard to separate).',
        'Actinoids show wider range of oxidation states (+3 to +7) because 5f, 6d, and 7s energies are very close.',
        'Mischmetall (~95% lanthanoid metal + ~5% iron) is used in magnesium-based bullets and lighter flints.',
      ],
      examTip: 'Actinoid contraction is greater than lanthanoid contraction due to poorer shielding by 5f electrons.',
    ),
  ],
  'chem12_ch05': [
    ExtraNotebookPage(
      badge: '★ Werner & IUPAC',
      title: 'Werner’s Theory, Ligands & IUPAC Nomenclature Rules',
      intro:
          'Correct naming and primary/secondary valency identification earn guaranteed Board marks.',
      points: [
        'Primary valency = oxidation state (ionisable, satisfied by negative ions).',
        'Secondary valency = coordination number (non-ionisable, defines spatial geometry).',
        'Ligand types: unidentate (NH3, Cl⁻), bidentate (en, C2O4²⁻), hexadentate (EDTA⁴⁻), ambidentate (NO2⁻/ONO⁻, SCN⁻/NCS⁻).',
        'IUPAC order: Cation first → Ligands alphabetically (prefixes di/tri/bis/tris) → Central metal + (Oxidation State in Roman numerals).',
      ],
      boxTitle: 'Named Complex Examples',
      boxLines: [
        '• [Co(NH3)6]Cl3 → Hexaamminecobalt(III) chloride',
        '• K4[Fe(CN)6] → Potassium hexacyanoferrate(II)',
      ],
      examTip: 'Use "ammine" (double m) for NH3 and "-ate" suffix on the metal when the complex ion is anionic.',
    ),
    ExtraNotebookPage(
      badge: '★ Isomerism',
      title: 'Structural & Stereoisomerism in Coordination Compounds',
      intro:
          'Recognise linkage, coordination, ionisation, hydrate, geometrical, and optical isomers quickly.',
      points: [
        'Ionisation isomerism: [Co(NH3)5SO4]Br vs [Co(NH3)5Br]SO4 (different ions in solution).',
        'Linkage isomerism: arises from ambidentate ligands (NO2⁻ vs ONO⁻).',
        'Geometrical (cis-trans): occurs in square planar [MA2B2] and octahedral [MA4B2] / [M(AA)2B2].',
        'Optical isomerism: shown by cis-[Co(en)2Cl2]⁺ (non-superimposable mirror images); trans isomer is optically inactive.',
      ],
      commonMistake: 'Tetrahedral complexes [MA2B2] do NOT show cis-trans geometrical isomerism.',
    ),
    ExtraNotebookPage(
      badge: '★ VBT & CFT',
      title: 'Valence Bond Theory, CFT Splitting & Metal Carbonyls',
      intro:
          'Spectrochemical series determines whether a ligand forces electron pairing (low-spin) or stays high-spin.',
      points: [
        'Strong-field ligands (CO, CN⁻, en, NH3): large Δ₀ > P → low-spin inner-orbital complex (d²sp³).',
        'Weak-field ligands (I⁻, Br⁻, Cl⁻, F⁻, H2O): small Δ₀ < P → high-spin outer-orbital complex (sp³d²).',
        'Tetrahedral splitting relation: Δt ≈ (4/9) Δ₀ (almost always high-spin).',
        'Metal carbonyls (e.g., [Ni(CO)4]) are stabilised by synergic bonding (σ donation + π back-donation).',
      ],
      examTip: 'Spectrochemical order: I⁻ < Br⁻ < Cl⁻ < F⁻ < OH⁻ < H2O < NH3 < en < CN⁻ < CO.',
    ),
  ],
  'chem12_ch06': [
    ExtraNotebookPage(
      badge: '★ Preparation & Exchange',
      title: 'Halogen Exchange & Electrophilic Substitution',
      intro:
          'Convert alcohols, alkenes, and alkanes cleanly into pure alkyl or aryl halides.',
      points: [
        'Best method from alcohols: R-OH + SOCl2 → R-Cl + SO2↑ + HCl↑ (Darzens — both byproducts are gases!).',
        'Markovnikov addition: unsymmetrical alkene + HBr → Br adds to carbon with FEWER H atoms.',
        'Peroxide (Kharasch) effect: works ONLY with HBr (anti-Markovnikov); NOT with HCl or HI.',
        'Finkelstein reaction: R-Cl/Br + NaI (dry acetone) → R-I. Swarts reaction: R-Cl/Br + AgF/Hg2F2 → R-F.',
      ],
      examTip: 'Always mention "dry acetone" for Finkelstein — it precipitates NaCl/NaBr driving the reaction forward.',
    ),
    ExtraNotebookPage(
      badge: '★ SN1 vs SN2 Table',
      title: 'Complete SN1 vs SN2 Comparison Sheet',
      intro:
          'Every difference needed for 3-mark Board comparison questions in one tidy sheet.',
      points: [
        'Steps: SN1 = 2 steps (carbocation intermediate); SN2 = 1 concerted step (transition state).',
        'Rate law: SN1 = k[R-X] (1st order); SN2 = k[R-X][Nu⁻] (2nd order).',
        'Reactivity: SN1 → 3° > 2° > 1° > CH3X; SN2 → CH3X > 1° > 2° > 3°.',
        'Stereochemistry: SN1 → racemisation; SN2 → complete Walden inversion.',
        'Solvent: SN1 prefers polar protic (H2O, EtOH); SN2 prefers polar aprotic (DMSO, acetone).',
      ],
      commonMistake: 'Vinyl & aryl halides do NOT give SN1 or SN2 under normal conditions due to partial double-bond character.',
    ),
    ExtraNotebookPage(
      badge: '★ Named Reactions',
      title: 'Wurtz, Fittig, Grignard & Polyhalogen Compounds',
      intro:
          'High-yield C–C coupling reactions and environmental chemistry of CFCs & chloroform.',
      points: [
        'Wurtz reaction: 2 R-X + 2 Na (dry ether) → R–R (best for symmetrical alkanes with even carbons).',
        'Wurtz-Fittig: Ar-X + R-X + 2 Na → Ar-R. Fittig: 2 Ar-X + 2 Na → Diphenyl (Ar–Ar).',
        'Grignard reagent (R-MgX) must be prepared in anhydrous conditions (reacts violently with water to give alkane R-H!).',
        'Chloroform (CHCl3) stored in dark amber bottles filled to brim to prevent oxidation to poisonous phosgene (COCl2).',
      ],
      examTip: 'Adding electron-withdrawing −NO2 at ortho/para positions activates chlorobenzene toward nucleophilic substitution.',
    ),
  ],
  'chem12_ch07': [
    ExtraNotebookPage(
      badge: '★ Preparation & Properties',
      title: 'Alcohol Preparation, Acidity & Dehydration',
      intro:
          'Control hydration, reduction, and temperature-dependent dehydration of alcohols.',
      points: [
        'Acid-catalysed hydration gives Markovnikov alcohol; Hydroboration-oxidation (B2H6 / H2O2, OH⁻) gives anti-Markovnikov alcohol.',
        'Boiling points: Alcohols > Ethers ≈ Alkanes (strong intermolecular H-bonding).',
        'Acidic strength: H2O > 1° alcohol > 2° alcohol > 3° alcohol (due to +I effect of alkyl groups).',
        'Ethanol + conc. H2SO4: at 443 K → Ethene (elimination); at 413 K → Diethyl ether (substitution).',
      ],
      examTip: 'Lucas test turbidity timing: 3° = immediate, 2° = ~5 min, 1° = none at room temperature.',
    ),
    ExtraNotebookPage(
      badge: '★ Phenol Chemistry',
      title: 'Acidity & Electrophilic Reactions of Phenol',
      intro:
          'Resonance strongly stabilises phenoxide ion and activates ortho/para ring positions.',
      points: [
        'Phenol + Br2 water → white ppt of 2,4,6-tribromophenol; with Br2 in CS2 (low polarity) → monobromophenol.',
        'Phenol + dil. HNO3 → o- & p-nitrophenol (separated by steam distillation — ortho has intramolecular H-bond!).',
        'Phenol + conc. HNO3 → Picric acid (2,4,6-trinitrophenol).',
        'Phenol + Zn dust (heat) → Benzene (deoxygenation).',
      ],
      commonMistake: 'o-Nitrophenol is steam volatile (intramolecular H-bond); p-nitrophenol has higher BP (intermolecular H-bond).',
    ),
    ExtraNotebookPage(
      badge: '★ Ether Cleavage',
      title: 'Williamson Synthesis & HI Cleavage Rules',
      intro:
          'Selecting the right halide and mechanism avoids costly organic synthesis traps.',
      points: [
        'Williamson synthesis: R-ONa + R′-X (must be 1° halide!) → R-O-R′.',
        'Unsymmetrical ether + HI (SN2): smaller alkyl group forms alkyl iodide (R-I), larger forms alcohol.',
        'Exception: if one group is 3° (e.g., tert-butyl) or benzylic, SN1 operates → 3° alkyl iodide forms!',
        'Anisole (C6H5-O-CH3) + HI → always Phenol + CH3I (C–O aryl bond never breaks!).',
      ],
      examTip: 'Never use chlorobenzene or tert-butyl bromide as the halide in Williamson synthesis.',
    ),
  ],
  'chem12_ch08': [
    ExtraNotebookPage(
      badge: '★ Preparations',
      title: 'Key Preparations of Aldehydes & Ketones',
      intro:
          'Master selective oxidation and reduction routes that stop cleanly at the aldehyde stage.',
      points: [
        'PCC (pyridinium chlorochromate): oxidises 1° alcohol → aldehyde (stops without over-oxidation to acid).',
        'Rosenmund reduction: R-COCl + H2 / Pd-BaSO4 → R-CHO.',
        'Stephen reaction: R-CN + SnCl2 / HCl, then H3O⁺ → R-CHO (DIBAL-H also works!).',
        'Etard reaction: Toluene + CrO2Cl2 (in CS2) → Benzaldehyde.',
        'Gattermann-Koch: Benzene + CO + HCl (anhyd. AlCl3/CuCl) → Benzaldehyde.',
      ],
      examTip: 'Cu at 573 K: 1° alcohol → aldehyde; 2° alcohol → ketone; 3° alcohol → alkene (dehydration).',
    ),
    ExtraNotebookPage(
      badge: '★ Distinguishing Tests',
      title: 'Tollens’, Fehling’s & Iodoform Tests Cheatsheet',
      intro:
          'Board exams love 2-mark "Distinguish between..." questions — memorise these three gold-standard tests.',
      points: [
        'Tollens’ test (ammoniacal AgNO3): silver mirror with ALL aldehydes (aliphatic & aromatic); ketones negative.',
        'Fehling’s test (alkaline Cu²⁺ complex): brick-red Cu2O ppt with ALIPHATIC aldehydes; benzaldehyde & ketones negative.',
        'Iodoform test (I2 + NaOH): yellow ppt (CHI3) with methyl ketones (CH3CO−) & CH3CH(OH)− alcohols.',
        '2,4-DNP test: orange/yellow ppt with ALL aldehydes & ketones (confirms carbonyl group).',
      ],
      commonMistake: 'Benzaldehyde gives positive Tollens’ test but NEGATIVE Fehling’s test.',
    ),
    ExtraNotebookPage(
      badge: '★ Carboxylic Acids',
      title: 'Acidity Order, HVZ & Decarboxylation',
      intro:
          'Electron-withdrawing groups (−I) stabilise the carboxylate ion and raise acid strength.',
      points: [
        'Acidity order: CF3COOH > CCl3COOH > CHCl2COOH > CH2ClCOOH > HCOOH > CH3COOH.',
        'HVZ reaction: R-CH2-COOH + X2 / red P → α-halocarboxylic acid.',
        'Decarboxylation: R-COONa + NaOH + CaO (soda lime, Δ) → R-H (one carbon LESS!).',
        'Carboxylic acids do NOT give typical carbonyl tests (2,4-DNP) because −OH lone pair reduces C=O electrophilicity.',
      ],
      examTip: 'Sodium bicarbonate (NaHCO3) test gives brisk CO2 effervescence with carboxylic acids, distinguishing them from phenols.',
    ),
  ],
  'chem12_ch09': [
    ExtraNotebookPage(
      badge: '★ Named Syntheses',
      title: 'Preparation of Amines & Chain-Shortening Routes',
      intro:
          'Learn how to step UP (+1 C) and step DOWN (−1 C) carbon chains cleanly in organic conversions.',
      points: [
        'Reduction of nitro compounds: R-NO2 + H2/Pd or Sn/HCl or Fe/HCl → R-NH2 (Fe/HCl is preferred industrially).',
        'Step-UP (+1 C): R-CN + LiAlH4 (or H2/Ni) → R-CH2-NH2.',
        'Step-DOWN (−1 C): Hoffmann bromamide degradation (R-CONH2 + Br2 + 4 NaOH → R-NH2).',
        'Gabriel phthalimide: prepares ONLY pure 1° aliphatic amines (never aniline!).',
      ],
      examTip: 'In step-down conversions (e.g., propanamide → ethanamine), always use Br2 + NaOH (Hoffmann bromamide).',
    ),
    ExtraNotebookPage(
      badge: '★ Basicity & Tests',
      title: 'Basicity Trends, Hinsberg & Carbylamine Tests',
      intro:
          'Compare gas-phase vs aqueous basicity and identify 1°, 2°, and 3° amines effortlessly.',
      points: [
        'Gas phase basicity: 3° > 2° > 1° > NH3 (+I effect dominates).',
        'Aqueous ethyl amines: 2° > 3° > 1° > NH3.',
        'Aqueous methyl amines: 2° > 1° > 3° > NH3.',
        'Hinsberg reagent (C6H5SO2Cl): 1° → product soluble in KOH; 2° → insoluble in KOH; 3° → no reaction.',
        'Carbylamine test (CHCl3 + alc. KOH): foul-smelling isocyanide with 1° amines ONLY.',
      ],
      commonMistake: 'Electron-donating groups (−CH3, −OCH3) increase aniline basicity; −NO2 sharply decreases it.',
    ),
    ExtraNotebookPage(
      badge: '★ Diazonium Salts',
      title: 'Reactions of Benzenediazonium Chloride (ArN2+Cl−)',
      intro:
          'Aromatic diazonium salts (prepared at 0–5 °C) serve as the master gateway to aromatic conversions.',
      points: [
        'Sandmeyer: + CuCl/HCl → ArCl; + CuBr/HBr → ArBr; + CuCN/KCN → ArCN.',
        'Gattermann: + Cu powder/HCl → ArCl; + Cu powder/HBr → ArBr.',
        '+ KI → ArI; + HBF4 (heat) → ArF (Balz-Schiemann).',
        '+ Warm H2O → Phenol; + H3PO2 / H2O → Benzene (removes −NH2 completely!).',
        'Coupling reaction: + Phenol (weak base) → orange azo dye; + Aniline (weak acid) → yellow azo dye.',
      ],
      examTip: 'Always maintain 273–278 K (0–5 °C) during diazotisation; above 5 °C it decomposes to phenol.',
    ),
  ],
  'chem12_ch10': [
    ExtraNotebookPage(
      badge: '★ Glucose Reactions',
      title: 'Structural Proof Reactions of D-Glucose',
      intro:
          'Six classic NCERT reactions prove the open-chain structure of glucose step-by-step.',
      points: [
        'Glucose + HI (heat) → n-hexane (proves all 6 carbons lie in a straight chain).',
        'Glucose + NH2OH → oxime; + HCN → cyanohydrin (proves carbonyl group C=O).',
        'Glucose + Br2 water → Gluconic acid (proves aldehyde −CHO group).',
        'Glucose + Acetic anhydride → Pentaacetate (proves 5 −OH groups).',
        'Glucose + conc. HNO3 → Saccharic acid (proves 1 primary −OH group at C-6).',
      ],
      examTip: 'Glucose does NOT give Schiff’s test or NaHSO3 addition — proves it also exists in cyclic hemiacetal form!',
    ),
    ExtraNotebookPage(
      badge: '★ Proteins & Enzymes',
      title: 'Amino Acids, Protein Structures & Denaturation',
      intro:
          'Peptide bonds assemble amino acids into four hierarchical levels of functional protein structure.',
      points: [
        'Fibrous proteins (water-insoluble, thread-like): keratin (hair/nails), myosin (muscle).',
        'Globular proteins (water-soluble, spherical): insulin, albumin, haemoglobin.',
        'Structure levels: 1° (sequence), 2° (α-helix & β-pleated sheet via H-bonds), 3° (3D fold), 4° (subunits).',
        'Denaturation (heat/acid) disrupts 2° and 3° folds — 1° amino acid sequence stays intact!',
      ],
      commonMistake: 'Glycine is the ONLY naturally occurring amino acid that is optically INACTIVE (no chiral carbon).',
    ),
    ExtraNotebookPage(
      badge: '★ Vitamins & Nucleic Acids',
      title: 'Vitamin Deficiency Table & DNA vs RNA Summary',
      intro:
          'High-yield 1-mark facts covering deficiency diseases and nucleotide chemistry.',
      points: [
        'Vit A → Night blindness/xerophthalmia; Vit B1 → Beri-beri; Vit C → Scurvy; Vit D → Rickets; Vit K → Slow blood clotting.',
        'Vit C is water-soluble and excreted in urine — must be taken regularly in diet.',
        'Nucleoside = Base + Sugar; Nucleotide = Base + Sugar + Phosphate.',
        'DNA: 2-deoxyribose, A/G/C/T, double-stranded helix. RNA: ribose, A/G/C/U, single-stranded.',
      ],
      examTip: 'A pairs with T via 2 H-bonds; G pairs with C via 3 H-bonds (stronger!).',
    ),
  ],
};
