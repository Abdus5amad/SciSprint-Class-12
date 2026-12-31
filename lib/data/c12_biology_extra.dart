import '../models/bio_models.dart';

/// Remaining Class 12 NCERT/CBSE rationalised Biology chapters (Ch 3, 4, 6, 7, 8, 10, 11, 12, 13).
const List<BioChapter> class12BiologyExtraChapters = [
  BioChapter(
    id: 'bio12_ch03',
    subject: BioSubject.biology,
    ncertNumber: 3,
    unitLabel: 'Unit VI · Reproduction',
    title: 'Reproductive Health',
    subtitle: 'Population Control, Contraception, STIs & Infertility (ART)',
    iconName: 'health_and_safety',
    accentColorValue: 0xFF19C77A,
    onePageSummary: [
      'Amniocentesis analyses foetal cells in amniotic fluid for chromosomal disorders — legally banned in India for sex determination.',
      'Ideal contraceptive: user-friendly, easily available, effective, reversible, with minimal side effects.',
      'Methods: Natural (periodic abstinence, withdrawal, LAM), Barrier (condoms, diaphragms), IUDs (Cu-T, LNG-20), Oral pills (progestogen/oestrogen), Surgical (vasectomy, tubectomy).',
      'Saheli (non-steroidal oral pill, CDRI Lucknow) is a once-a-week pill with very few side effects.',
      'ART (Assisted Reproductive Technologies): IVF-ET (ZIFT ≤ 8 blastomeres, IUT > 8 blastomeres), GIFT, ICSI, AI / IUI.',
    ],
    topics: [
      BioTopic(
        id: 'bio12_ch03_t01',
        chapterId: 'bio12_ch03',
        subject: BioSubject.biology,
        number: 1,
        title: 'Population Explosion & Birth Control Methods',
        intro:
            'Improved healthcare and reduced maternal/infant mortality caused rapid population growth, requiring accessible contraceptive options.',
        learningObjectives: [
          'Classify natural, barrier, IUD, hormonal, and surgical contraceptives.',
          'State how copper-releasing and hormone-releasing IUDs prevent pregnancy.',
        ],
        quickNotes: [
          'LAM (Lactational Amenorrhea Method) is effective only up to 6 months after parturition during intense breastfeeding.',
          'Cu-T, Cu-7, and Multiload 375 release Cu ions that suppress sperm motility and fertilising capacity.',
          'LNG-20 and Progestasert make the uterus unsuitable for implantation and the cervix hostile to sperms.',
          'Oral pills inhibit ovulation and implantation; Saheli is a non-steroidal once-a-week pill.',
          'Surgical sterilisation (terminal method): Vasectomy (vas deferens cut/tied) & Tubectomy (fallopian tube cut/tied).',
        ],
        coreConcept:
            'Emergency contraceptives (progestogens or progestogen-oestrogen combinations, or IUDs) must be used within 72 hours of coitus to prevent pregnancy after rape or unprotected intercourse.',
        definitions: [
          BioDefinition('MTP', 'Medical Termination of Pregnancy — intentional or voluntary termination of pregnancy before full term.'),
          BioDefinition('IUD', 'Intra Uterine Device inserted by doctors or expert nurses through the vagina into the uterus.'),
        ],
        examPoints: [
          'Cu-T = suppresses sperm motility; LNG-20 = prevents implantation & alters cervical mucus.',
          'MTP is considered relatively safe during the first trimester (up to 12 weeks).',
        ],
        commonMistakes: [
          'Confusing vasectomy (blocks sperm transport, NOT sperm production) with castration.',
        ],
        questions: [
          BioQuestion(
            id: 'q_b12_3_1',
            topicId: 'bio12_ch03_t01',
            chapterId: 'bio12_ch03',
            subject: BioSubject.biology,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Which of the following is a hormone-releasing IUD?',
            options: ['Cu-T', 'LNG-20', 'Multiload 375', 'Lippes loop'],
            correctIndex: 1,
            answer: 'LNG-20',
            explanation: 'LNG-20 and Progestasert are hormone-releasing IUDs that make the uterus unsuitable for implantation.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_b12_3_1',
            topicId: 'bio12_ch03_t01',
            chapterId: 'bio12_ch03',
            subject: BioSubject.biology,
            front: 'Name the non-steroidal once-a-week oral contraceptive developed by CDRI Lucknow.',
            back: 'Saheli (contains centchroman).',
          ),
        ],
        estimatedMinutes: 7,
      ),
      BioTopic(
        id: 'bio12_ch03_t02',
        chapterId: 'bio12_ch03',
        subject: BioSubject.biology,
        number: 2,
        title: 'STIs & Assisted Reproductive Technologies (ART)',
        intro:
            'Infections transmitted through sexual intercourse (STIs/STDs) and specialised infertility treatments are high-yield NEET & Board topics.',
        learningObjectives: [
          'Distinguish curable from non-curable STIs.',
          'Compare ZIFT, IUT, GIFT, ICSI, and AI.',
        ],
        quickNotes: [
          'Non-curable STIs (if late/viral): Hepatitis-B, Genital herpes, and HIV infection.',
          'ZIFT (Zygote Intra Fallopian Transfer): embryo up to 8 blastomeres transferred into fallopian tube.',
          'IUT (Intra Uterine Transfer): embryo with more than 8 blastomeres transferred into uterus.',
          'GIFT (Gamete Intra Fallopian Transfer): ovum from donor transferred into fallopian tube of another female.',
          'ICSI (Intra Cytoplasmic Sperm Injection): single sperm injected directly into the ovum in vitro.',
        ],
        coreConcept:
            'In vitro fertilisation (IVF) followed by embryo transfer (ET) is popularly called the test-tube baby programme.',
        definitions: [
          BioDefinition('ART', 'Assisted Reproductive Technologies that help infertile couples conceive children.'),
          BioDefinition('ZIFT', 'Transfer of zygote or early embryo (up to 8 blastomeres) into the fallopian tube.'),
        ],
        examPoints: [
          'Always link blastomere count: ≤ 8 → ZIFT (fallopian tube); > 8 → IUT (uterus).',
        ],
        commonMistakes: [
          'Writing GIFT is in-vitro fertilisation — in GIFT, fertilisation occurs in vivo inside the fallopian tube.',
        ],
        questions: [
          BioQuestion(
            id: 'q_b12_3_2',
            topicId: 'bio12_ch03_t02',
            chapterId: 'bio12_ch03',
            subject: BioSubject.biology,
            type: QuestionType.mcq,
            difficulty: Difficulty.medium,
            prompt: 'Transfer of an embryo with more than 8 blastomeres into the uterus is called:',
            options: ['ZIFT', 'IUT', 'GIFT', 'ICSI'],
            correctIndex: 1,
            answer: 'IUT',
            explanation: 'Embryos with more than 8 blastomeres are transferred into the uterus via IUT (Intra Uterine Transfer).',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_b12_3_2',
            topicId: 'bio12_ch03_t02',
            chapterId: 'bio12_ch03',
            subject: BioSubject.biology,
            front: 'Name the three viral STIs that are NOT completely curable.',
            back: 'Hepatitis-B, Genital herpes, and HIV / AIDS.',
          ),
        ],
        estimatedMinutes: 7,
      ),
    ],
  ),
  BioChapter(
    id: 'bio12_ch04_mendel',
    subject: BioSubject.biology,
    ncertNumber: 4,
    unitLabel: 'Unit VII · Genetics & Evolution',
    title: 'Principles of Inheritance and Variation',
    subtitle: 'Mendelian Genetics, Linkage, Sex Determination & Disorders',
    iconName: 'hub',
    accentColorValue: 0xFF19C77A,
    onePageSummary: [
      'Monohybrid F2 phenotypic ratio = 3:1; genotypic ratio = 1:2:1. Dihybrid F2 phenotypic ratio = 9:3:3:1.',
      'Incomplete dominance (Snapdragon / Antirrhinum): F2 phenotypic AND genotypic ratio = 1:2:1 (Red : Pink : White).',
      'Codominance (ABO blood group): IA and IB are equally expressed together (AB blood group).',
      'Linkage (T.H. Morgan on Drosophila): tighter linkage = higher parental % and lower recombination %.',
      'Mendelian disorders: Haemophilia, Sickle-cell anaemia, Phenylketonuria, Thalassaemia. Chromosomal: Down\'s (trisomy 21), Klinefelter\'s (XXY), Turner\'s (XO).',
    ],
    topics: [
      BioTopic(
        id: 'bio12_ch04_mendel_t01',
        chapterId: 'bio12_ch04_mendel',
        subject: BioSubject.biology,
        number: 1,
        title: 'Mendel\'s Laws & Non-Mendelian Inheritance',
        intro:
            'Gregor Mendel deduced the Laws of Dominance, Segregation, and Independent Assortment using garden pea (Pisum sativum).',
        learningObjectives: [
          'Compare monohybrid, dihybrid, and test cross ratios.',
          'Differentiate incomplete dominance, codominance, and pleiotropy.',
        ],
        quickNotes: [
          'Test cross (F1 × recessive parent) gives 1:1 (monohybrid) and 1:1:1:1 (dihybrid) ratios.',
          'Law of Segregation holds universally — alleles never blend and separate during gamete formation.',
          'Pleiotropy: one gene controls multiple phenotypes (e.g., phenylketonuria — mental retardation + reduced hair/skin pigment).',
          'Polygenic inheritance: one trait controlled by multiple genes (e.g., human skin colour, height).',
        ],
        coreConcept:
            'ABO blood grouping shows three phenomena simultaneously: Dominance (IA/IB over i), Codominance (IAIB), and Multiple allelism (3 alleles IA, IB, i in the population).',
        definitions: [
          BioDefinition('Codominance', 'Both alleles in a heterozygote express themselves fully and equally.'),
          BioDefinition('Test Cross', 'Crossing an organism of dominant phenotype with a homozygous recessive parent to determine its genotype.'),
        ],
        examPoints: [
          'Snapdragon flower colour = incomplete dominance (1:2:1).',
          'ABO blood group has 6 genotypes and 4 phenotypes.',
        ],
        commonMistakes: [
          'Mixing up incomplete dominance (intermediate pink phenotype) with codominance (both alleles expressed).',
        ],
        questions: [
          BioQuestion(
            id: 'q_b12_4m_1',
            topicId: 'bio12_ch04_mendel_t01',
            chapterId: 'bio12_ch04_mendel',
            subject: BioSubject.biology,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'In incomplete dominance (Antirrhinum), the F2 phenotypic ratio is:',
            options: ['3:1', '1:2:1', '9:3:3:1', '2:1'],
            correctIndex: 1,
            answer: '1:2:1',
            explanation: 'Red (RR) : Pink (Rr) : White (rr) = 1:2:1, matching the genotypic ratio.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_b12_4m_1',
            topicId: 'bio12_ch04_mendel_t01',
            chapterId: 'bio12_ch04_mendel',
            subject: BioSubject.biology,
            front: 'How many genotypes and phenotypes exist in human ABO blood grouping?',
            back: '6 genotypes and 4 phenotypes (A, B, AB, O).',
          ),
        ],
        estimatedMinutes: 8,
      ),
      BioTopic(
        id: 'bio12_ch04_mendel_t02',
        chapterId: 'bio12_ch04_mendel',
        subject: BioSubject.biology,
        number: 2,
        title: 'Sex Determination & Genetic Disorders',
        intro:
            'Understanding XY, XO, and ZW sex determination plus pedigree-based Mendelian and chromosomal disorders.',
        learningObjectives: [
          'Contrast male heterogamety (humans, Drosophila) and female heterogamety (birds).',
          'Identify karyotypes of Down\'s, Klinefelter\'s, and Turner\'s syndromes.',
        ],
        quickNotes: [
          'Humans & Drosophila: XX (female) / XY (male) — male heterogamety.',
          'Birds: ZZ (male) / ZW (female) — female heterogamety.',
          'Honey bee: haplodiploidy — males (drones, n = 16) develop via parthenogenesis; females (2n = 32) are diploid.',
          'Sickle-cell anaemia: point mutation in beta-globin gene (GAG → GUG; Glutamic acid → Valine at position 6).',
          'Down\'s syndrome: trisomy of 21 (47, XX/XY +21). Klinefelter\'s: 47, XXY (sterile male). Turner\'s: 45, XO (sterile female).',
        ],
        coreConcept:
            'Thalassaemia is a quantitative problem (too few globin chains synthesised), whereas sickle-cell anaemia is a qualitative problem (incorrectly functioning globin).',
        definitions: [
          BioDefinition('Aneuploidy', 'Gain or loss of one or more chromosomes due to failure of chromatid segregation.'),
          BioDefinition('Haemophilia', 'X-linked recessive bleeding disorder caused by defect in clotting factor VIII or IX.'),
        ],
        examPoints: [
          'In colour blindness & haemophilia, carrier mothers pass the trait to 50% of their sons.',
        ],
        commonMistakes: [
          'Calling Turner\'s syndrome a male disorder — XO (45 chromosomes) is a sterile female with rudimentary ovaries.',
        ],
        questions: [
          BioQuestion(
            id: 'q_b12_4m_2',
            topicId: 'bio12_ch04_mendel_t02',
            chapterId: 'bio12_ch04_mendel',
            subject: BioSubject.biology,
            type: QuestionType.mcq,
            difficulty: Difficulty.medium,
            prompt: 'Sickle-cell anaemia results from substitution of glutamic acid by:',
            options: ['Alanine', 'Valine', 'Glycine', 'Serine'],
            correctIndex: 1,
            answer: 'Valine',
            explanation: 'A single base substitution (GAG → GUG) replaces glutamic acid with valine at the 6th position of the β-globin chain.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_b12_4m_2',
            topicId: 'bio12_ch04_mendel_t02',
            chapterId: 'bio12_ch04_mendel',
            subject: BioSubject.biology,
            front: 'Give the karyotype for Down\'s, Klinefelter\'s, and Turner\'s syndrome.',
            back: 'Down\'s: 47, +21\nKlinefelter\'s: 47, XXY\nTurner\'s: 45, XO',
          ),
        ],
        estimatedMinutes: 8,
      ),
    ],
  ),
  BioChapter(
    id: 'bio12_ch06',
    subject: BioSubject.biology,
    ncertNumber: 6,
    unitLabel: 'Unit VII · Genetics & Evolution',
    title: 'Evolution',
    subtitle: 'Origin of Life, Evidences, Adaptive Radiation & Hardy-Weinberg',
    iconName: 'timeline',
    accentColorValue: 0xFF19C77A,
    onePageSummary: [
      'Miller-Urey (1953) simulated early Earth (CH4, NH3, H2, H2O vapour at 800 °C) and produced amino acids.',
      'Homologous organs = common ancestry (divergent evolution, e.g., forelimbs of whale/bat/human, thorns & tendrils of Bougainvillea & Cucurbita).',
      'Analogous organs = different ancestry, same function (convergent evolution, e.g., wings of butterfly & bird, eye of octopus & mammals).',
      'Hardy-Weinberg equilibrium: p² + 2pq + q² = 1; disrupted by gene flow, genetic drift, mutation, recombination, and natural selection.',
      'Human evolution sequence: Dryopithecus/Ramapithecus → Australopithecines → Homo habilis (650–800 cc) → Homo erectus (900 cc) → Neanderthal (1400 cc) → Homo sapiens.',
    ],
    topics: [
      BioTopic(
        id: 'bio12_ch06_t01',
        chapterId: 'bio12_ch06',
        subject: BioSubject.biology,
        number: 1,
        title: 'Evidences, Adaptive Radiation & Hardy-Weinberg',
        intro:
            'Evolution explains how biodiversity arose through natural selection, branching descent, and shifting allele frequencies.',
        learningObjectives: [
          'Distinguish homologous from analogous organs with NCERT examples.',
          'Apply p² + 2pq + q² = 1 to population genetics problems.',
        ],
        quickNotes: [
          'Darwin\'s finches (Galápagos Islands) and Australian marsupials are classic examples of adaptive radiation.',
          'Industrial melanism (England): dark peppered moths survived better on soot-darkened lichen-free bark.',
          'Hugo de Vries proposed mutation theory (mutations are random & directionless; saltation = single-step large mutation).',
          'Five factors affecting Hardy-Weinberg equilibrium: Gene flow, Genetic drift, Mutation, Genetic recombination, Natural selection.',
        ],
        coreConcept:
            'Stabilising selection favours the mean trait, directional selection shifts the peak to one side, and disruptive selection favours both extreme phenotypes.',
        definitions: [
          BioDefinition('Adaptive Radiation', 'Evolution of different species from a single ancestor in a given geographical area radiating to other habitats.'),
          BioDefinition('Founder Effect', 'When a small drifted population establishes a new species in a new habitat.'),
        ],
        examPoints: [
          'Thorns of Bougainvillea & tendrils of Cucurbita = Homology (divergent).',
          'Sweet potato (root) & potato (stem) = Analogy (convergent).',
        ],
        commonMistakes: [
          'Confusing p + q = 1 (allele frequency) with p² + 2pq + q² = 1 (genotype frequency).',
        ],
        questions: [
          BioQuestion(
            id: 'q_b12_6_1',
            topicId: 'bio12_ch06_t01',
            chapterId: 'bio12_ch06',
            subject: BioSubject.biology,
            type: QuestionType.mcq,
            difficulty: Difficulty.medium,
            prompt: 'Which gas was NOT present in S.L. Miller\'s spark-discharge flask?',
            options: ['CH4', 'NH3', 'O2', 'H2'],
            correctIndex: 2,
            answer: 'O2',
            explanation: 'Early Earth had a reducing atmosphere lacking free molecular oxygen (O2).',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_b12_6_1',
            topicId: 'bio12_ch06_t01',
            chapterId: 'bio12_ch06',
            subject: BioSubject.biology,
            front: 'Write the Hardy-Weinberg equation and its allele-frequency relation.',
            back: 'p² + 2pq + q² = 1  and  p + q = 1.',
          ),
        ],
        estimatedMinutes: 8,
      ),
    ],
  ),
  BioChapter(
    id: 'bio12_ch07',
    subject: BioSubject.biology,
    ncertNumber: 7,
    unitLabel: 'Unit VIII · Biology in Human Welfare',
    title: 'Human Health and Disease',
    subtitle: 'Pathogens, Immunity, AIDS, Cancer & Drug Abuse',
    iconName: 'shield',
    accentColorValue: 0xFF19C77A,
    onePageSummary: [
      'Common pathogens: Typhoid (Salmonella typhi, Widal test), Pneumonia (Streptococcus pneumoniae), Malaria (Plasmodium, sporozoite infective stage), Amoebiasis (Entamoeba histolytica).',
      'Four barriers of innate immunity: Physical (skin), Physiological (HCl, saliva), Cellular (PMNL, NK cells), Cytokine (interferons).',
      'Antibody structure: H2L2 (2 heavy + 2 light chains). IgA in colostrum; IgE in allergy; IgG crosses placenta.',
      'AIDS is caused by HIV (retrovirus) attacking helper T-lymphocytes (TH cells); diagnosed by ELISA and confirmed by Western Blot.',
      'Cancer cells lose contact inhibition and show metastasis; normal proto-oncogenes turn into oncogenes.',
    ],
    topics: [
      BioTopic(
        id: 'bio12_ch07_t01',
        chapterId: 'bio12_ch07',
        subject: BioSubject.biology,
        number: 1,
        title: 'Immunity, Antibodies & Major Diseases',
        intro:
            'The immune system defends the body through non-specific innate barriers and antigen-specific acquired immunity.',
        learningObjectives: [
          'Differentiate active vs passive immunity and B-cell vs T-cell responses.',
          'List diagnostic tests and vectors for key NCERT diseases.',
        ],
        quickNotes: [
          'Humoral immunity = B-lymphocytes producing antibodies (IgA, IgM, IgE, IgG).',
          'Cell-mediated immunity (CMI) = T-lymphocytes; responsible for graft/organ rejection.',
          'Active immunity: body produces its own antibodies (vaccination, infection). Passive immunity: ready-made antibodies given (colostrum IgA, antivenom).',
          'Malarial haemozoin released during RBC rupture causes recurring chills and high fever every 3–4 days.',
        ],
        coreConcept:
            'MALT (Mucosa-Associated Lymphoid Tissue) constitutes about 50% of the lymphoid tissue in the human body.',
        definitions: [
          BioDefinition('Metastasis', 'Most feared property of malignant tumours where cancer cells spread via blood to distant sites.'),
          BioDefinition('Interferons', 'Proteins secreted by virus-infected cells that protect non-infected cells from further viral infection.'),
        ],
        examPoints: [
          'Typhoid test = Widal test; AIDS screening test = ELISA.',
          'Colostrum is rich in IgA antibodies (natural passive immunity).',
        ],
        commonMistakes: [
          'Writing HIV destroys B-lymphocytes — HIV destroys helper T-lymphocytes (CD4+ TH cells).',
        ],
        questions: [
          BioQuestion(
            id: 'q_b12_7_1',
            topicId: 'bio12_ch07_t01',
            chapterId: 'bio12_ch07',
            subject: BioSubject.biology,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Which antibody is most abundant in human colostrum?',
            options: ['IgG', 'IgA', 'IgE', 'IgM'],
            correctIndex: 1,
            answer: 'IgA',
            explanation: 'Yellowish colostrum secreted during early lactation is rich in IgA providing passive immunity to the newborn.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_b12_7_1',
            topicId: 'bio12_ch07_t01',
            chapterId: 'bio12_ch07',
            subject: BioSubject.biology,
            front: 'Which type of immunity is responsible for organ graft rejection?',
            back: 'Cell-mediated immunity (CMI) via T-lymphocytes.',
          ),
        ],
        estimatedMinutes: 8,
      ),
    ],
  ),
  BioChapter(
    id: 'bio12_ch08',
    subject: BioSubject.biology,
    ncertNumber: 8,
    unitLabel: 'Unit VIII · Biology in Human Welfare',
    title: 'Microbes in Human Welfare',
    subtitle: 'Household, Industrial Products, Sewage, Biogas & Biofertilisers',
    iconName: 'bubble_chart',
    accentColorValue: 0xFF19C77A,
    onePageSummary: [
      'Household: LAB converts milk to curd (adds Vitamin B12); Saccharomyces cerevisiae ferments dough/brewing; Propionibacterium sharmanii gives Swiss cheese large holes.',
      'Bioactive molecules: Cyclosporin A (Trichoderma polysporum, immunosuppressant); Statins (Monascus purpureus, lowers blood cholesterol); Streptokinase (clot buster).',
      'Sewage treatment: Primary (physical filtration/sedimentation) → Secondary (biological aeration + flocs + anaerobic sludge digester producing biogas CH4, H2S, CO2).',
      'Higher BOD (Biochemical Oxygen Demand) = greater polluting potential of wastewater.',
      'Biocontrol: Bacillus thuringiensis (Bt), Trichoderma, Baculoviruses (Nucleopolyhedrovirus). Biofertilisers: Rhizobium, Azospirillum, Azotobacter, Mycorrhiza (Glomus), Cyanobacteria.',
    ],
    topics: [
      BioTopic(
        id: 'bio12_ch08_t01',
        chapterId: 'bio12_ch08',
        subject: BioSubject.biology,
        number: 1,
        title: 'Industrial Products, Sewage Treatment & Biofertilisers',
        intro:
            'Microbes drive food processing, antibiotic discovery, wastewater purification, renewable biogas, and sustainable farming.',
        learningObjectives: [
          'Match key organic acids and bioactive molecules with their microbe sources.',
          'Distinguish primary and secondary sewage treatment stages.',
        ],
        quickNotes: [
          'Citric acid → Aspergillus niger; Acetic acid → Acetobacter aceti; Butyric acid → Clostridium butylicum; Lactic acid → Lactobacillus.',
          'Cyclosporin A (immunosuppressant for organ transplant) → fungus Trichoderma polysporum.',
          'Statins (competitively inhibit cholesterol synthesis) → yeast Monascus purpureus.',
          'Glomus (endomycorrhiza) helps plant roots absorb phosphorus from soil.',
        ],
        coreConcept:
            'Flocs are masses of aerobic bacteria associated with fungal filaments forming mesh-like structures that rapidly consume organic matter and reduce BOD.',
        definitions: [
          BioDefinition('BOD', 'Amount of oxygen consumed if all organic matter in one litre of water were oxidised by bacteria.'),
          BioDefinition('Streptokinase', 'Clot-buster enzyme from Streptococcus used to remove clots from blood vessels after heart attacks.'),
        ],
        examPoints: [
          'Swiss cheese holes = CO2 produced by bacterium Propionibacterium sharmanii (NOT yeast).',
        ],
        commonMistakes: [
          'Saying lower BOD means more polluted — higher BOD indicates MORE organic pollution.',
        ],
        questions: [
          BioQuestion(
            id: 'q_b12_8_1',
            topicId: 'bio12_ch08_t01',
            chapterId: 'bio12_ch08',
            subject: BioSubject.biology,
            type: QuestionType.mcq,
            difficulty: Difficulty.medium,
            prompt: 'Which microbe produces the cholesterol-lowering bioactive molecule Statin?',
            options: ['Trichoderma polysporum', 'Monascus purpureus', 'Aspergillus niger', 'Acetobacter aceti'],
            correctIndex: 1,
            answer: 'Monascus purpureus',
            explanation: 'Statins are derived from the yeast Monascus purpureus and act as competitive inhibitors of cholesterol synthesis.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_b12_8_1',
            topicId: 'bio12_ch08_t01',
            chapterId: 'bio12_ch08',
            subject: BioSubject.biology,
            front: 'Match the three major bioactive molecules with their source microbes.',
            back: 'Cyclosporin A → Trichoderma polysporum\nStatins → Monascus purpureus\nStreptokinase → Streptococcus',
          ),
        ],
        estimatedMinutes: 7,
      ),
    ],
  ),
  BioChapter(
    id: 'bio12_ch10',
    subject: BioSubject.biology,
    ncertNumber: 10,
    unitLabel: 'Unit IX · Biotechnology',
    title: 'Biotechnology and its Applications',
    subtitle: 'Bt Cotton, RNAi, Humulin, Gene Therapy & Biopiracy',
    iconName: 'biotech',
    accentColorValue: 0xFF19C77A,
    onePageSummary: [
      'Bt cotton uses cryIAc & cryIIAb genes (bollworms) and cryIAb (corn borer); protoxin activates in alkaline midgut of insects.',
      'RNA interference (RNAi) silences Meloidegyne incognitia nematode mRNA in tobacco roots via dsRNA.',
      'Eli Lilly (1983) synthesised human insulin (Humulin) by inserting A & B chain genes separately into E. coli plasmids, joined by disulphide bonds.',
      'First clinical gene therapy (1990): ADA deficiency in a 4-year-old girl using retroviral vector into lymphocytes.',
      'GEAC (Genetic Engineering Approval Committee) validates GM research safety in India.',
    ],
    topics: [
      BioTopic(
        id: 'bio12_ch10_t01',
        chapterId: 'bio12_ch10',
        subject: BioSubject.biology,
        number: 1,
        title: 'GM Crops, Humulin & Gene Therapy',
        intro:
            'Recombinant DNA technology powers pest-resistant crops, safe human therapeutics, and early molecular diagnosis.',
        learningObjectives: [
          'Explain why Bt toxin kills insects but not Bacillus thuringiensis.',
          'Contrast mature insulin with pro-insulin.',
        ],
        quickNotes: [
          'Bt protoxin stays inactive in bacteria; insect\'s alkaline gut pH solubilises crystals and creates midgut pores causing lysis.',
          'Pro-insulin has an extra C-peptide which is removed during maturation to give A and B chains linked by disulphide bonds.',
          'Golden Rice is biofortified with beta-carotene (pro-vitamin A).',
          'Rosie (1997), the first transgenic cow, produced milk enriched with human alpha-lactalbumin (2.4 g/L).',
        ],
        coreConcept:
            'Early disease detection uses PCR (amplifies trace pathogen DNA), ELISA (antigen-antibody interaction), and recombinant DNA probes (autoradiography).',
        definitions: [
          BioDefinition('RNAi', 'Cellular defence method silencing a specific mRNA using complementary double-stranded RNA (dsRNA).'),
          BioDefinition('Biopiracy', 'Use of bio-resources by multinational companies without proper authorisation or compensation.'),
        ],
        examPoints: [
          'cryIAb = corn borer; cryIAc & cryIIAb = cotton bollworms.',
          'Mature insulin lacks C-peptide.',
        ],
        commonMistakes: [
          'Writing C-peptide is present in mature functional human insulin.',
        ],
        questions: [
          BioQuestion(
            id: 'q_b12_10_1',
            topicId: 'bio12_ch10_t01',
            chapterId: 'bio12_ch10',
            subject: BioSubject.biology,
            type: QuestionType.mcq,
            difficulty: Difficulty.medium,
            prompt: 'Which cry genes control cotton bollworms?',
            options: ['cryIAb only', 'cryIAc and cryIIAb', 'cryIIAc only', 'cryIAa'],
            correctIndex: 1,
            answer: 'cryIAc and cryIIAb',
            explanation: 'cryIAc and cryIIAb target cotton bollworms, whereas cryIAb targets the corn borer.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_b12_10_1',
            topicId: 'bio12_ch10_t01',
            chapterId: 'bio12_ch10',
            subject: BioSubject.biology,
            front: 'What activates the inactive Bt protoxin inside the insect pest?',
            back: 'The alkaline pH of the insect\'s midgut solubilises the toxin crystals.',
          ),
        ],
        estimatedMinutes: 7,
      ),
    ],
  ),
  BioChapter(
    id: 'bio12_ch11',
    subject: BioSubject.biology,
    ncertNumber: 11,
    unitLabel: 'Unit X · Ecology',
    title: 'Organisms and Populations',
    subtitle: 'Population Growth Models, Age Pyramids & Species Interactions',
    iconName: 'groups',
    accentColorValue: 0xFF19C77A,
    onePageSummary: [
      'Population density equation: N(t+1) = N(t) + [(B + I) − (D + E)].',
      'Exponential growth (unlimited resources, J-shaped): dN/dt = rN (or Nt = N0 e^rt).',
      'Logistic growth (Verhulst-Pearl, limited resources, S-shaped/sigmoid): dN/dt = rN[(K − N)/K].',
      'Species interactions: Mutualism (+,+), Commensalism (+,0), Amensalism (−,0), Predation/Parasitism (+,−), Competition (−,−).',
      'Brood parasitism (cuckoo & crow) and Orchid-Ophrys sexual deceit (pseudocopulation) are high-yield NCERT examples.',
    ],
    topics: [
      BioTopic(
        id: 'bio12_ch11_t01',
        chapterId: 'bio12_ch11',
        subject: BioSubject.biology,
        number: 1,
        title: 'Population Growth Models & Interactions',
        intro:
            'Population ecology studies how natality, mortality, immigration, emigration, and interspecific interactions shape communities.',
        learningObjectives: [
          'Compare J-shaped exponential and S-shaped logistic growth curves.',
          'Classify all six population interactions with NCERT examples.',
        ],
        quickNotes: [
          'Carrying capacity (K): maximum population size a habitat can support sustainably.',
          'Gause\'s Competitive Exclusion Principle: two closely related species competing for the same limiting resource cannot coexist indefinitely.',
          'MacArthur showed 5 species of warblers coexisted via resource partitioning (different foraging times/areas).',
          'Mutualism examples: Lichens (fungus + algae), Mycorrhizae (fungi + higher plant roots), Fig & wasp.',
        ],
        coreConcept:
            'In nature, resources are never unlimited, so the Verhulst-Pearl logistic growth model is considered more realistic than the exponential model.',
        definitions: [
          BioDefinition('Carrying Capacity (K)', 'Maximum population density that an environment can sustain with available resources.'),
          BioDefinition('Amensalism', 'Interaction where one species is harmed (−) while the other is unaffected (0).'),
        ],
        examPoints: [
          'Sea anemone & clownfish = Commensalism (+,0); Abingdon tortoise & goats = Competition (−,−).',
        ],
        commonMistakes: [
          'Writing logistic growth is J-shaped — exponential is J-shaped; logistic is S-shaped (sigmoid).',
        ],
        questions: [
          BioQuestion(
            id: 'q_b12_11_1',
            topicId: 'bio12_ch11_t01',
            chapterId: 'bio12_ch11',
            subject: BioSubject.biology,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Which equation represents Verhulst-Pearl logistic population growth?',
            options: ['dN/dt = rN', 'dN/dt = rN(K − N)/K', 'dN/dt = K − rN', 'N = B + I − D − E'],
            correctIndex: 1,
            answer: 'dN/dt = rN(K − N)/K',
            explanation: 'Logistic growth includes the environmental resistance term (K − N)/K, yielding a sigmoid curve.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_b12_11_1',
            topicId: 'bio12_ch11_t01',
            chapterId: 'bio12_ch11',
            subject: BioSubject.biology,
            front: 'Give the sign symbols for Mutualism, Commensalism, and Amensalism.',
            back: 'Mutualism: (+, +)\nCommensalism: (+, 0)\nAmensalism: (−, 0)',
          ),
        ],
        estimatedMinutes: 7,
      ),
    ],
  ),
  BioChapter(
    id: 'bio12_ch12',
    subject: BioSubject.biology,
    ncertNumber: 12,
    unitLabel: 'Unit X · Ecology',
    title: 'Ecosystem',
    subtitle: 'Productivity, Decomposition, Energy Flow & Ecological Pyramids',
    iconName: 'eco',
    accentColorValue: 0xFF19C77A,
    onePageSummary: [
      'NPP = GPP − R (Net Primary Productivity = Gross Primary Productivity minus respiratory losses).',
      'Decomposition steps: Fragmentation → Leaching → Catabolism → Humification → Mineralisation.',
      'Lindeman\'s 10% Law: only ~10% of energy transfers to the next trophic level; 90% is lost as heat/respiration.',
      'Pyramid of energy is ALWAYS upright. Pyramid of biomass in the sea is inverted (fish > phytoplankton).',
      'PAR (Photosynthetically Active Radiation) is <50% of incident solar radiation; plants capture only 2–10% of PAR.',
    ],
    topics: [
      BioTopic(
        id: 'bio12_ch12_t01',
        chapterId: 'bio12_ch12',
        subject: BioSubject.biology,
        number: 1,
        title: 'Productivity, Decomposition & Ecological Pyramids',
        intro:
            'Ecosystems function through continuous energy capture, unidirectional flow, and cyclic decomposition of detritus.',
        learningObjectives: [
          'Apply NPP = GPP − R and Lindeman\'s 10% law.',
          'Order the five steps of decomposition.',
        ],
        quickNotes: [
          'Decomposition is faster when detritus is rich in nitrogen & water-soluble sugars; slower with lignin & chitin.',
          'Humus is dark, amorphous, colloidal, highly resistant to microbial action, and acts as a nutrient reservoir.',
          'Energy flow is unidirectional (Sun → Producers → Consumers → Heat).',
          'Inverted pyramid of biomass occurs in aquatic ecosystems because phytoplankton reproduce rapidly despite low standing crop.',
        ],
        coreConcept:
            'Standing crop is the mass of living material (biomass) present at a particular trophic level at a given time.',
        definitions: [
          BioDefinition('NPP', 'Available biomass for consumption by heterotrophs (herbivores and decomposers): NPP = GPP − R.'),
          BioDefinition('Humification', 'Accumulation of dark colloidal humus resistant to microbial breakdown.'),
        ],
        examPoints: [
          'Pyramid of energy can NEVER be inverted.',
          '2–10% of PAR sustains the entire living world.',
        ],
        commonMistakes: [
          'Writing plants capture 10% of total sunlight — they capture 2–10% of PAR (which is <50% of total solar radiation).',
        ],
        questions: [
          BioQuestion(
            id: 'q_b12_12_1',
            topicId: 'bio12_ch12_t01',
            chapterId: 'bio12_ch12',
            subject: BioSubject.biology,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Which ecological pyramid is ALWAYS upright?',
            options: ['Pyramid of number', 'Pyramid of biomass', 'Pyramid of energy', 'All of these'],
            correctIndex: 2,
            answer: 'Pyramid of energy',
            explanation: 'Because energy is always lost as heat at every trophic transfer, the pyramid of energy is always upright.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_b12_12_1',
            topicId: 'bio12_ch12_t01',
            chapterId: 'bio12_ch12',
            subject: BioSubject.biology,
            front: 'List the 5 steps of decomposition in exact order.',
            back: '1. Fragmentation\n2. Leaching\n3. Catabolism\n4. Humification\n5. Mineralisation',
          ),
        ],
        estimatedMinutes: 7,
      ),
    ],
  ),
  BioChapter(
    id: 'bio12_ch13',
    subject: BioSubject.biology,
    ncertNumber: 13,
    unitLabel: 'Unit X · Ecology',
    title: 'Biodiversity and Conservation',
    subtitle: 'Species-Area Relationship, Evil Quartet & Conservation Strategies',
    iconName: 'forest',
    accentColorValue: 0xFF19C77A,
    onePageSummary: [
      'Three levels of biodiversity: Genetic (e.g., Rauwolfia vomitoria reserpine), Species (Western Ghats amphibians), Ecological.',
      'Species-area relationship (Alexander von Humboldt): log S = log C + Z log A (Z = 0.1–0.2 normally; 0.6–1.2 for entire continents).',
      'The Evil Quartet of biodiversity loss: Habitat loss & fragmentation, Over-exploitation, Alien species invasions, Co-extinctions.',
      'In-situ conservation (on-site): Hotspots, National parks, Sanctuaries, Biosphere reserves, Sacred groves.',
      'Ex-situ conservation (off-site): Botanical gardens, Zoos, Seed banks, Cryopreservation (−196 °C liquid N2).',
    ],
    topics: [
      BioTopic(
        id: 'bio12_ch13_t01',
        chapterId: 'bio12_ch13',
        subject: BioSubject.biology,
        number: 1,
        title: 'Patterns, Loss & Conservation of Biodiversity',
        intro:
            'Biodiversity increases sharply toward the equator and must be protected using both in-situ and ex-situ strategies.',
        learningObjectives: [
          'Interpret the species-area equation log S = log C + Z log A.',
          'List the Evil Quartet and compare in-situ vs ex-situ conservation.',
        ],
        quickNotes: [
          'Amazon rainforest produces ~20% of Earth\'s total oxygen (lungs of the planet).',
          'Alien species examples: Nile perch (Lake Victoria cichlids), Parthenium, Lantana, Eichhornia (water hyacinth), Clarias gariepinus.',
          'David Tilman showed plots with more species had less year-to-year biomass variation.',
          'India hosts 3 biodiversity hotspots: Western Ghats & Sri Lanka, Indo-Burma, and Himalaya.',
        ],
        coreConcept:
            'Paul Ehrlich\'s Rivet Popper Hypothesis compares an ecosystem to an airplane where species are rivets — losing key rivets (keystone species) threatens flight safety.',
        definitions: [
          BioDefinition('Endemism', 'Species confined to a specific region and found nowhere else on Earth.'),
          BioDefinition('Cryopreservation', 'Storing gametes/seeds in liquid nitrogen at −196 °C for long-term viability.'),
        ],
        examPoints: [
          'Slope Z for frugivorous birds & mammals in tropical forests ≈ 1.15.',
        ],
        commonMistakes: [
          'Placing Seed Banks / Cryopreservation under in-situ — they are ex-situ (off-site) conservation.',
        ],
        questions: [
          BioQuestion(
            id: 'q_b12_13_1',
            topicId: 'bio12_ch13_t01',
            chapterId: 'bio12_ch13',
            subject: BioSubject.biology,
            type: QuestionType.mcq,
            difficulty: Difficulty.easy,
            prompt: 'Which of the following is an EX-SITU conservation method?',
            options: ['National Park', 'Sacred Grove', 'Cryopreservation', 'Biosphere Reserve'],
            correctIndex: 2,
            answer: 'Cryopreservation',
            explanation: 'Cryopreservation preserves gametes/pollen outside their natural habitat at −196 °C.',
          ),
        ],
        flashcards: [
          BioFlashcard(
            id: 'fc_b12_13_1',
            topicId: 'bio12_ch13_t01',
            chapterId: 'bio12_ch13',
            subject: BioSubject.biology,
            front: 'Write Alexander von Humboldt\'s species-area logarithmic equation.',
            back: 'log S = log C + Z log A',
          ),
        ],
        estimatedMinutes: 7,
      ),
    ],
  ),
];
