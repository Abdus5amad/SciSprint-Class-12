import '../models/bio_models.dart';

/// Remaining Class 12 NCERT/CBSE rationalised Chemistry chapters (Ch 3, 4, 6, 7, 8, 9, 10).
const List<BioChapter> class12ChemistryExtraChapters = [
  BioChapter(
    id: 'chem12_ch03',
    subject: BioSubject.chemistry,
    ncertNumber: 3,
    unitLabel: 'Physical Chemistry',
    title: 'Chemical Kinetics',
    subtitle: 'Rate Law, Order vs Molecularity, Half-Life & Arrhenius Equation',
    iconName: 'speed',
    accentColorValue: 0xFF06B6D4,
    onePageSummary: [
      'Rate law: Rate = k[A]^x[B]^y; overall order n = x + y (experimental, can be 0, integer, or fractional).',
      'Zero-order reaction: k = ([R]0 − [R]) / t; half-life t½ = [R]0 / (2k); unit of k = mol L⁻¹ s⁻¹.',
      'First-order reaction: k = (2.303 / t) log([R]0 / [R]); half-life t½ = 0.693 / k (independent of [R]0); unit of k = s⁻¹.',
      'Arrhenius equation: k = A e^(−Ea/RT); log(k2/k1) = (Ea / 2.303 R) · [(T2 − T1) / (T1 T2)].',
      'Catalyst lowers activation energy (Ea) by providing an alternate pathway without changing ΔH or equilibrium constant K.',
    ],
    topics: [
      BioTopic(
        id: 'chem12_ch03_t01',
        chapterId: 'chem12_ch03',
        subject: BioSubject.chemistry,
        number: 1,
        title: 'Rate Law, Order, Half-Life & Arrhenius Equation',
        intro:
            'Chemical kinetics predicts how fast a reaction occurs and uncovers its reaction mechanism.',
        learningObjectives: [
          'Distinguish order of reaction from molecularity.',
          'Use integrated rate equations and half-life formulas for zero & first order.',
        ],
        quickNotes: [
          'Units of rate constant k for nth order: (mol L⁻¹)^(1−n) s⁻¹.',
          'First-order t½ = 0.693 / k is completely independent of initial concentration [R]0.',
          'Pseudo first-order reaction: higher-order reaction behaving as first-order when one reactant is in large excess (e.g., acid hydrolysis of ethyl acetate).',
          'Slope of ln k vs 1/T graph = −Ea / R; slope of log k vs 1/T graph = −Ea / (2.303 R).',
        ],
        coreConcept:
            'Molecularity applies only to elementary steps (must be a positive whole number: 1, 2, or 3), whereas order applies to both elementary and complex reactions and is determined experimentally.',
        definitions: [
          BioDefinition('Activation Energy (Ea)', 'Minimum extra energy required by colliding reactant molecules to reach the activated complex.'),
          BioDefinition('Half-Life (t½)', 'Time required for reactant concentration to drop to half of its initial value.'),
        ],
        examPoints: [
          'Radioactive decay always follows first-order kinetics.',
          'For 1st order: t(99.9%) ≈ 10 × t½.',
        ],
        commonMistakes: [
          'Forgetting the 2.303 factor when converting natural log (ln) to log10 in Arrhenius problems.',
        ],
        questions: [
          BioQuestion(
            id: 'q_c12_3_1',
            topicId: 'chem12_ch03_t01',
            chapterId: 'chem12_ch03',
            subject: BioSubject.chemistry,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'The unit of rate constant k for a first-order reaction is:',
            options: ['mol L⁻¹ s⁻¹', 's⁻¹', 'L mol⁻¹ s⁻¹', 'L² mol⁻² s⁻¹'],
            correctIndex: 1,
            answer: 's⁻¹',
            explanation: 'Using (mol L⁻¹)^(1−n) s⁻¹ with n = 1 gives s⁻¹.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_c12_3_1',
            topicId: 'chem12_ch03_t01',
            chapterId: 'chem12_ch03',
            subject: BioSubject.chemistry,
            front: 'Write the half-life formulas for zero-order and first-order reactions.',
            back: 'Zero-order: t½ = [R]0 / (2k)\nFirst-order: t½ = 0.693 / k',
          ),
        ],
        estimatedMinutes: 8,
      ),
    ],
  ),
  BioChapter(
    id: 'chem12_ch04',
    subject: BioSubject.chemistry,
    ncertNumber: 4,
    unitLabel: 'Inorganic Chemistry',
    title: 'The d- and f-Block Elements',
    subtitle: 'Transition Metals, Lanthanoid Contraction, K2Cr2O7 & KMnO4',
    iconName: 'grid_view',
    accentColorValue: 0xFF06B6D4,
    onePageSummary: [
      'Transition metals (d-block) have incompletely filled d-orbitals in ground state or common oxidation state (Zn, Cd, Hg are NOT true transition metals).',
      'Spin-only magnetic moment: μ = √(n(n + 2)) BM, where n = number of unpaired electrons.',
      'Exceptional configurations: Cr = [Ar] 3d⁵ 4s¹; Cu = [Ar] 3d¹⁰ 4s¹ (half-filled & fully-filled stability).',
      'Lanthanoid contraction: steady decrease in atomic/ionic radii across La → Lu due to poor shielding of 4f electrons; makes Zr & Hf almost identical in size.',
      'KMnO4 acts as a strong oxidising agent in acidic medium (MnO4⁻ → Mn²⁺, n = 5); K2Cr2O7 turns orange (Cr2O7²⁻) ↔ yellow (CrO4²⁻) with pH.',
    ],
    topics: [
      BioTopic(
        id: 'chem12_ch04_t01',
        chapterId: 'chem12_ch04',
        subject: BioSubject.chemistry,
        number: 1,
        title: 'Transition Properties, Lanthanoid Contraction & Oxoanions',
        intro:
            'Partially filled (n−1)d orbitals give transition metals variable oxidation states, coloured ions, catalytic activity, and complex formation.',
        learningObjectives: [
          'Calculate spin-only magnetic moment μ = √(n(n+2)) BM.',
          'Explain lanthanoid contraction and its consequences.',
        ],
        quickNotes: [
          'Colour of transition ions arises from d–d transitions (Cu²⁺ blue, Fe²⁺ pale green, Ni²⁺ green); Sc³⁺, Ti⁴⁺, Zn²⁺, Cu⁺ are colourless (d⁰ or d¹⁰).',
          'Highest oxidation state in 3d series: Manganese (+7 in KMnO4).',
          'Chromate (CrO4²⁻, yellow, alkaline) ⇌ Dichromate (Cr2O7²⁻, orange, acidic).',
          'In acidic medium, KMnO4 has equivalent weight = M / 5; in neutral/faintly alkaline medium = M / 3.',
        ],
        coreConcept:
            'Poor shielding ability follows the order: s > p > d > f. Consequently, increasing nuclear charge pulls outer 6s electrons inward across lanthanoids.',
        definitions: [
          BioDefinition('Lanthanoid Contraction', 'Steady decrease in atomic and ionic sizes of lanthanoids with increasing atomic number due to poor 4f shielding.'),
          BioDefinition('Interstitial Compounds', 'Non-stoichiometric hard, high-melting compounds formed when small atoms (H, C, N) trap inside metal lattices.'),
        ],
        examPoints: [
          'Why are Zn, Cd, Hg soft metals with low melting points? Fully filled d¹⁰ configuration → weak metallic bonding.',
        ],
        commonMistakes: [
          'Using ground-state electrons instead of ionic oxidation-state electrons when counting unpaired d-electrons for μ.',
        ],
        questions: [
          BioQuestion(
            id: 'q_c12_4_1',
            topicId: 'chem12_ch04_t01',
            chapterId: 'chem12_ch04',
            subject: BioSubject.chemistry,
            type: QuestionType.mcq,
            difficulty: Difficulty.medium,
            prompt: 'What is the spin-only magnetic moment of Mn²⁺ (3d⁵, 5 unpaired electrons)?',
            options: ['1.73 BM', '3.87 BM', '4.90 BM', '5.92 BM'],
            correctIndex: 3,
            answer: '5.92 BM',
            explanation: 'μ = √(5 × 7) = √35 ≈ 5.92 BM.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_c12_4_1',
            topicId: 'chem12_ch04_t01',
            chapterId: 'chem12_ch04',
            subject: BioSubject.chemistry,
            front: 'Why do Zr and Hf have almost identical atomic radii?',
            back: 'Due to lanthanoid contraction caused by poor shielding of 4f electrons.',
          ),
        ],
        estimatedMinutes: 8,
      ),
    ],
  ),
  BioChapter(
    id: 'chem12_ch06',
    subject: BioSubject.chemistry,
    ncertNumber: 6,
    unitLabel: 'Organic Chemistry',
    title: 'Haloalkanes and Haloarenes',
    subtitle: 'SN1 vs SN2, Elimination (Saytzeff), Grignard & Haloarene Reactivity',
    iconName: 'hexagon',
    accentColorValue: 0xFF06B6D4,
    onePageSummary: [
      'SN2: one-step concerted, bimolecular (Rate = k[R-X][Nu⁻]), Walden inversion, reactivity: CH3X > 1° > 2° > 3°, favoured by polar aprotic solvents (DMSO, acetone).',
      'SN1: two-step via planar carbocation intermediate, unimolecular (Rate = k[R-X]), racemisation, reactivity: 3° > 2° > 1° > CH3X, favoured by polar protic solvents.',
      'Haloarenes (Ar-X) are LESS reactive toward nucleophilic substitution due to resonance (partial double bond), sp² carbon, and electron-rich ring repulsion.',
      'Named reactions: Finkelstein (R-X + NaI/acetone → R-I), Swarts (R-Cl/Br + AgF → R-F), Wurtz (2 R-X + 2 Na → R-R), Wurtz-Fittig.',
      'Saytzeff (Zaitsev) rule: major alkene in β-elimination (alc. KOH) is the MORE substituted alkene.',
    ],
    topics: [
      BioTopic(
        id: 'chem12_ch06_t01',
        chapterId: 'chem12_ch06',
        subject: BioSubject.chemistry,
        number: 1,
        title: 'SN1 vs SN2 Mechanisms & Haloarene Reactions',
        intro:
            'Nucleophilic substitution governs alkyl halide chemistry, while electron-withdrawing groups (−NO2) activate haloarenes.',
        learningObjectives: [
          'Compare SN1 and SN2 kinetics, stereochemistry, and solvent preference.',
          'Explain why aryl halides resist SN1/SN2 under mild conditions.',
        ],
        quickNotes: [
          'Allylic and benzylic halides undergo SN1 very rapidly because their carbocations are resonance-stabilised.',
          'Order of leaving group ability: R-I > R-Br > R-Cl > R-F.',
          'KCN yields alkyl cyanides (R-CN), whereas AgCN yields alkyl isocyanides (R-NC) due to covalent character.',
          'DDT, Freons, chloroform (stored in dark bottles to prevent phosgene COCl2 formation), and iodoform are important polyhalogen compounds.',
        ],
        coreConcept:
            'Racemic mixture contains equal (50:50) amounts of d- and l-enantiomers, giving zero net optical rotation (externally compensated).',
        definitions: [
          BioDefinition('Chirality', 'Property of a molecule being non-superimposable on its mirror image (requires asymmetric carbon).'),
          BioDefinition('Walden Inversion', 'Complete reversal of spatial configuration around a chiral carbon during SN2 backside attack.'),
        ],
        examPoints: [
          'Aqueous KOH → Substitution (alcohol); Alcoholic KOH → β-Elimination (alkene).',
        ],
        commonMistakes: [
          'Confusing KCN (forms cyanide R-CN) with AgCN (forms isocyanide R-NC).',
        ],
        questions: [
          BioQuestion(
            id: 'q_c12_6_1',
            topicId: 'chem12_ch06_t01',
            chapterId: 'chem12_ch06',
            subject: BioSubject.chemistry,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Which alkyl halide undergoes SN1 reaction FASTEST?',
            options: ['CH3Cl', 'CH3CH2Cl', '(CH3)2CHCl', '(CH3)3CCl'],
            correctIndex: 3,
            answer: '(CH3)3CCl',
            explanation: 'tert-Butyl chloride forms the most stable 3° carbocation intermediate.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_c12_6_1',
            topicId: 'chem12_ch06_t01',
            chapterId: 'chem12_ch06',
            subject: BioSubject.chemistry,
            front: 'Compare the stereochemistry outcome of SN1 and SN2.',
            back: 'SN1 → Racemisation\nSN2 → Complete inversion of configuration',
          ),
        ],
        estimatedMinutes: 8,
      ),
    ],
  ),
  BioChapter(
    id: 'chem12_ch07',
    subject: BioSubject.chemistry,
    ncertNumber: 7,
    unitLabel: 'Organic Chemistry',
    title: 'Alcohols, Phenols and Ethers',
    subtitle: 'Acidity, Lucas Test, Kolbe, Reimer-Tiemann & Williamson Synthesis',
    iconName: 'local_drink',
    accentColorValue: 0xFF06B6D4,
    onePageSummary: [
      'Lucas test (conc. HCl + ZnCl2): 3° alcohol → immediate turbidity; 2° → ~5 min; 1° → no turbidity at room temperature.',
      'Phenol is more acidic than alcohols because the phenoxide ion is resonance-stabilised; electron-withdrawing groups (−NO2) increase acidity.',
      'Reimer-Tiemann reaction: Phenol + CHCl3 + aq. NaOH → Salicylaldehyde (ortho-hydroxybenzaldehyde).',
      'Kolbe\'s reaction: Sodium phenoxide + CO2 (400 K, 4–7 atm) → Salicylic acid.',
      'Williamson synthesis (SN2): R-ONa + R\'-X → R-O-R\' (primary halide MUST be used for best yield; 3° halide gives alkene!).',
    ],
    topics: [
      BioTopic(
        id: 'chem12_ch07_t01',
        chapterId: 'chem12_ch07',
        subject: BioSubject.chemistry,
        number: 1,
        title: 'Alcohols, Phenols & Ethers — Key Reactions',
        intro:
            'Hydrogen bonding raises boiling points of alcohols/phenols, while resonance activates the benzene ring of phenol toward electrophilic substitution.',
        learningObjectives: [
          'Distinguish 1°, 2°, and 3° alcohols using the Lucas test.',
          'Predict major products of Reimer-Tiemann, Kolbe, and Williamson synthesis.',
        ],
        quickNotes: [
          'Bromine water + Phenol → white precipitate of 2,4,6-tribromophenol.',
          'Picric acid = 2,4,6-trinitrophenol (strong organic acid due to three −NO2 groups).',
          'Cleavage of unsymmetrical ethers with HI follows SN2 (smaller alkyl gives iodide) unless a 3°/benzylic group is present (SN1 gives 3° iodide).',
          'Boiling point order: Alcohols > Ethers ≈ Alkanes (due to intermolecular H-bonding).',
        ],
        coreConcept:
            'In Williamson synthesis to prepare tert-butyl methyl ether, always choose sodium tert-butoxide + methyl bromide (1° halide) to avoid β-elimination.',
        definitions: [
          BioDefinition('Lucas Reagent', 'Equimolar mixture of anhydrous ZnCl2 and concentrated HCl used to distinguish 1°, 2°, and 3° alcohols.'),
          BioDefinition('Williamson Synthesis', 'Laboratory method to prepare symmetrical and unsymmetrical ethers via SN2 reaction of alkoxide with 1° alkyl halide.'),
        ],
        examPoints: [
          'Reimer-Tiemann uses CHCl3 + NaOH → Salicylaldehyde (electrophile is dichlorocarbene :CCl2).',
        ],
        commonMistakes: [
          'Using a tertiary alkyl halide in Williamson synthesis — it undergoes elimination to give an alkene.',
        ],
        questions: [
          BioQuestion(
            id: 'q_c12_7_1',
            topicId: 'chem12_ch07_t01',
            chapterId: 'chem12_ch07',
            subject: BioSubject.chemistry,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Reimer-Tiemann reaction converts phenol into:',
            options: ['Salicylic acid', 'Salicylaldehyde', 'Benzoic acid', 'Picric acid'],
            correctIndex: 1,
            answer: 'Salicylaldehyde',
            explanation: 'Phenol with CHCl3/NaOH introduces a −CHO group at the ortho position forming salicylaldehyde.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_c12_7_1',
            topicId: 'chem12_ch07_t01',
            chapterId: 'chem12_ch07',
            subject: BioSubject.chemistry,
            front: 'What is the electrophile in the Reimer-Tiemann reaction?',
            back: 'Dichlorocarbene (:CCl2).',
          ),
        ],
        estimatedMinutes: 8,
      ),
    ],
  ),
  BioChapter(
    id: 'chem12_ch08',
    subject: BioSubject.chemistry,
    ncertNumber: 8,
    unitLabel: 'Organic Chemistry',
    title: 'Aldehydes, Ketones and Carboxylic Acids',
    subtitle: 'Tollens, Fehling, Aldol, Cannizzaro & HVZ Reactions',
    iconName: 'science',
    accentColorValue: 0xFF06B6D4,
    onePageSummary: [
      'Aldehydes are MORE reactive than ketones toward nucleophilic addition due to less steric hindrance and weaker +I effect.',
      'Tollens\' test (ammoniacal AgNO3) → silver mirror with ALL aldehydes. Fehling\'s test → brick-red Cu2O ppt with aliphatic aldehydes (NOT benzaldehyde).',
      'Aldol condensation: requires α-hydrogen (e.g., CH3CHO) with dil. NaOH → β-hydroxyaldehyde → α,β-unsaturated aldehyde.',
      'Cannizzaro reaction: NO α-hydrogen (HCHO, C6H5CHO) with conc. NaOH → self-oxidation & reduction (alcohol + carboxylate salt).',
      'HVZ (Hell-Volhard-Zelinsky): carboxylic acids with α-H + X2/red P → α-halocarboxylic acid.',
    ],
    topics: [
      BioTopic(
        id: 'chem12_ch08_t01',
        chapterId: 'chem12_ch08',
        subject: BioSubject.chemistry,
        number: 1,
        title: 'Carbonyl Distinguishing Tests & Named Reactions',
        intro:
            'The polar C=O carbonyl group makes aldehydes and ketones reactive toward nucleophilic addition and α-carbon chemistry.',
        learningObjectives: [
          'Distinguish aldehydes from ketones using Tollens\', Fehling\'s, and iodoform tests.',
          'Contrast Aldol condensation with Cannizzaro reaction.',
        ],
        quickNotes: [
          'Iodoform test (I2 + NaOH → yellow ppt CHI3): positive for CH3CO− (methyl ketones) and CH3CH(OH)− (acetaldehyde, ethanol, propan-2-ol).',
          'Clemmensen reduction: Zn-Hg / conc. HCl (for acid-stable groups); Wolff-Kishner: NH2NH2 / KOH in glycol (for base-stable groups).',
          'Acidity of carboxylic acids increases with −I electron-withdrawing groups: CF3COOH > CCl3COOH > CHCl2COOH > CH2ClCOOH > CH3COOH.',
          'Rosenmund reduction: acyl chloride + H2 / Pd-BaSO4 (poisoned with S/quinoline) → aldehyde.',
        ],
        coreConcept:
            'Carboxylic acids are stronger acids than phenols because the carboxylate anion has two equivalent resonance structures with negative charge on electronegative oxygens.',
        definitions: [
          BioDefinition('Aldol Condensation', 'Reaction of aldehydes/ketones having α-H in dilute alkali forming β-hydroxy carbonyl compounds.'),
          BioDefinition('Cannizzaro Reaction', 'Disproportionation of aldehydes lacking α-H in concentrated alkali giving an alcohol and a carboxylic acid salt.'),
        ],
        examPoints: [
          'Benzaldehyde gives positive Tollens\' test but NEGATIVE Fehling\'s test.',
        ],
        commonMistakes: [
          'Applying Cannizzaro reaction to ethanal (CH3CHO) — ethanal has 3 α-hydrogens, so it gives Aldol.',
        ],
        questions: [
          BioQuestion(
            id: 'q_c12_8_1',
            topicId: 'chem12_ch08_t01',
            chapterId: 'chem12_ch08',
            subject: BioSubject.chemistry,
            type: QuestionType.mcq,
            difficulty: Difficulty.medium,
            prompt: 'Which aldehyde undergoes the Cannizzaro reaction with conc. NaOH?',
            options: ['Ethanal', 'Propanal', 'Benzaldehyde', 'Butanal'],
            correctIndex: 2,
            answer: 'Benzaldehyde',
            explanation: 'Benzaldehyde (C6H5CHO) has no α-hydrogen atom, so it undergoes Cannizzaro disproportionation.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_c12_8_1',
            topicId: 'chem12_ch08_t01',
            chapterId: 'chem12_ch08',
            subject: BioSubject.chemistry,
            front: 'Which test distinguishes ethanal from benzaldehyde?',
            back: 'Fehling\'s test (ethanal gives brick-red Cu2O ppt; benzaldehyde does not).',
          ),
        ],
        estimatedMinutes: 8,
      ),
    ],
  ),
  BioChapter(
    id: 'chem12_ch09',
    subject: BioSubject.chemistry,
    ncertNumber: 9,
    unitLabel: 'Organic Chemistry',
    title: 'Amines',
    subtitle: 'Basicity, Hinsberg Test, Carbylamine, Gabriel & Diazonium Salts',
    iconName: 'blur_on',
    accentColorValue: 0xFF06B6D4,
    onePageSummary: [
      'Basic strength in aqueous solution: (C2H5)2NH > (C2H5)3N > C2H5NH2 > NH3 (ethyl); (CH3)2NH > CH3NH2 > (CH3)3N > NH3 (methyl).',
      'Gas phase basicity: 3° > 2° > 1° > NH3 (purely inductive effect).',
      'Hinsberg reagent (benzenesulphonyl chloride, C6H5SO2Cl): 1° amine → soluble in alkali; 2° amine → insoluble in alkali; 3° amine → no reaction.',
      'Carbylamine (isocyanide) test (CHCl3 + alc. KOH): positive ONLY for 1° amines (foul smell).',
      'Gabriel phthalimide synthesis prepares ONLY pure primary aliphatic amines (NOT aniline).',
    ],
    topics: [
      BioTopic(
        id: 'chem12_ch09_t01',
        chapterId: 'chem12_ch09',
        subject: BioSubject.chemistry,
        number: 1,
        title: 'Basicity Order, Distinguishing Tests & Diazonium Salts',
        intro:
            'Lone pair availability on nitrogen controls amine basicity, while diazonium salts (ArN2+Cl−) unlock aromatic synthesis.',
        learningObjectives: [
          'Distinguish 1°, 2°, and 3° amines using Hinsberg and Carbylamine tests.',
          'Recall Sandmeyer and Hoffmann bromamide degradation products.',
        ],
        quickNotes: [
          'Hoffmann bromamide degradation (R-CONH2 + Br2 + 4 NaOH → R-NH2) reduces carbon chain length by ONE carbon atom.',
          'Aniline is much less basic than aliphatic amines because the nitrogen lone pair is delocalised into the benzene ring.',
          'Sandmeyer reaction: ArN2+Cl− + CuCl/HCl (or CuBr/HBr, CuCN/KCN) → ArCl / ArBr / ArCN.',
          'Aniline does NOT undergo Friedel-Crafts reaction because it forms a salt with Lewis acid AlCl3.',
        ],
        coreConcept:
            'In aqueous medium, basicity depends on a balance of three factors: +I inductive effect, solvation (hydration) energy, and steric hindrance.',
        definitions: [
          BioDefinition('Hinsberg Reagent', 'Benzenesulphonyl chloride (C6H5SO2Cl) used to distinguish and separate 1°, 2°, and 3° amines.'),
          BioDefinition('Diazotisation', 'Conversion of primary aromatic amine into diazonium salt using NaNO2 + HCl at 273–278 K (0–5 °C).'),
        ],
        examPoints: [
          'Carbylamine test detects both aliphatic and aromatic 1° amines.',
        ],
        commonMistakes: [
          'Saying Gabriel phthalimide can synthesise aniline — aryl halides resist nucleophilic substitution on the ring.',
        ],
        questions: [
          BioQuestion(
            id: 'q_c12_9_1',
            topicId: 'chem12_ch09_t01',
            chapterId: 'chem12_ch09',
            subject: BioSubject.chemistry,
            type: QuestionType.mcq,
            difficulty: Difficulty.medium,
            prompt: 'Which amine gives a positive Carbylamine (isocyanide) test?',
            options: ['1° amine only', '2° amine only', '3° amine only', 'Both 1° and 2°'],
            correctIndex: 0,
            answer: '1° amine only',
            explanation: 'Only primary amines (aliphatic or aromatic) react with CHCl3 + alc. KOH to yield foul-smelling isocyanides.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_c12_9_1',
            topicId: 'chem12_ch09_t01',
            chapterId: 'chem12_ch09',
            subject: BioSubject.chemistry,
            front: 'Write the aqueous basicity order for ethyl-substituted amines.',
            back: '(C2H5)2NH > (C2H5)3N > C2H5NH2 > NH3',
          ),
        ],
        estimatedMinutes: 8,
      ),
    ],
  ),
  BioChapter(
    id: 'chem12_ch10',
    subject: BioSubject.chemistry,
    ncertNumber: 10,
    unitLabel: 'Biochemistry',
    title: 'Biomolecules',
    subtitle: 'Carbohydrates, Proteins, Vitamins & Nucleic Acids (DNA/RNA)',
    iconName: 'grain',
    accentColorValue: 0xFF06B6D4,
    onePageSummary: [
      'Reducing sugars (free aldehyde/ketone): all monosaccharides, maltose, lactose. Non-reducing: sucrose.',
      'Glucose + Br2 water → Gluconic acid; Glucose + HNO3 → Saccharic acid; Glucose + HI (heat) → n-hexane.',
      'Amino acids form zwitterions (dipolar ions) and link via peptide bonds (−CO−NH−).',
      'Denaturation destroys 2° & 3° protein structures (e.g., boiling egg white) while preserving 1° sequence.',
      'Fat-soluble vitamins: A, D, E, K. Water-soluble: B-complex & C. DNA has A, G, C, T; RNA has A, G, C, U.',
    ],
    topics: [
      BioTopic(
        id: 'chem12_ch10_t01',
        chapterId: 'chem12_ch10',
        subject: BioSubject.chemistry,
        number: 1,
        title: 'Carbohydrates, Proteins, Vitamins & Nucleic Acids',
        intro:
            'Biomolecules link organic chemistry to living cells — covering glycosidic linkages, protein folding, vitamins, and nucleotides.',
        learningObjectives: [
          'Compare reducing and non-reducing sugars and α/β anomers.',
          'Distinguish fibrous vs globular proteins and DNA vs RNA sugars/bases.',
        ],
        quickNotes: [
          'Sucrose = α-D-glucose + β-D-fructose (non-reducing; shows invert sugar optical rotation change).',
          'Anomers (α- and β-D-glucose) differ in configuration at the C-1 carbon.',
          'Essential amino acids cannot be synthesised in the body and must come from diet.',
          'DNA sugar = β-D-2-deoxyribose; RNA sugar = β-D-ribose.',
        ],
        coreConcept:
            'Starch consists of water-soluble amylose (α-1,4 linear chain) and water-insoluble amylopectin (α-1,4 & α-1,6 branched chain).',
        definitions: [
          BioDefinition('Zwitterion', 'Dipolar ion containing both positive (−NH3+) and negative (−COO−) charges in the same amino acid molecule.'),
          BioDefinition('Denaturation', 'Loss of biological activity of a protein due to unfolding of 2° and 3° structures by heat or pH change.'),
        ],
        examPoints: [
          'Glucose + HI/Δ → n-hexane proves all 6 carbons are in a straight chain.',
        ],
        commonMistakes: [
          'Calling sucrose a reducing sugar — its C1 of glucose and C2 of fructose are both locked in the glycosidic bond.',
        ],
        questions: [
          BioQuestion(
            id: 'q_c12_10_1',
            topicId: 'chem12_ch10_t01',
            chapterId: 'chem12_ch10',
            subject: BioSubject.chemistry,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Which disaccharide is a NON-REDUCING sugar?',
            options: ['Maltose', 'Lactose', 'Sucrose', 'Glucose'],
            correctIndex: 2,
            answer: 'Sucrose',
            explanation: 'In sucrose, the reducing groups of both α-D-glucose and β-D-fructose participate in the glycosidic bond.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_c12_10_1',
            topicId: 'chem12_ch10_t01',
            chapterId: 'chem12_ch10',
            subject: BioSubject.chemistry,
            front: 'Which vitamins are fat-soluble vs water-soluble?',
            back: 'Fat-soluble: A, D, E, K\nWater-soluble: B-complex and C',
          ),
        ],
        estimatedMinutes: 7,
      ),
    ],
  ),
];
