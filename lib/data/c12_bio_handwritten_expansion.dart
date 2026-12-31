/// Extra rich, NCERT-based handwritten notebook study pages for all
/// **13 Class 12 Biology chapters** (Ch 01–13).
/// Each entry represents a distinct, meaningful notebook page (never filler).
class ExtraNotebookPage {
  final String badge;
  final String title;
  final String intro;
  final List<String> points;
  final String? boxTitle;
  final List<String> boxLines;
  final String? examTip;
  final String? commonMistake;

  const ExtraNotebookPage({
    required this.badge,
    required this.title,
    required this.intro,
    required this.points,
    this.boxTitle,
    this.boxLines = const [],
    this.examTip,
    this.commonMistake,
  });
}

const Map<String, List<ExtraNotebookPage>> biologyExtraNotebookPages = {
  'bio12_ch01': [
    ExtraNotebookPage(
      badge: '★ Pollination & Outbreeding',
      title: 'Agents of Pollination & Outbreeding Devices',
      intro:
          'Flowering plants use abiotic (wind, water) and biotic (insects, birds, bats) vectors to transfer pollen.',
      points: [
        'Autogamy: self-pollination within the same flower (cleistogamous flowers like Viola, Oxalis, Commelina guarantee seed set).',
        'Geitonogamy: pollen transferred to another flower on the SAME plant — functionally cross-pollination, genetically self-pollination!',
        'Xenogamy: pollen transferred between two different plants — the ONLY type causing genetic variation.',
        'Wind-pollinated (anemophilous) flowers produce light, non-sticky pollen, well-exposed stamens, and feathery stigmas (corn cob tassels).',
        'Outbreeding devices discourage self-pollination: dichogamy (timing mismatch), heterostyly, self-incompatibility, and unisexuality.',
      ],
      boxTitle: 'NCERT Examples to Memorise',
      boxLines: [
        '• Water pollination: Vallisneria, Hydrilla (freshwater), Zostera (seagrass).',
        '• Mutualistic insect pollination: Yucca moth & Amorphophallus (tallest flower, 6 ft).',
      ],
      examTip: 'Water hyacinth & water lily are aquatic plants, yet pollinated by INSECTS or WIND — NOT water!',
    ),
    ExtraNotebookPage(
      badge: '★ Apomixis & Polyembryony',
      title: 'Post-Fertilisation, Seed & Fruit Types',
      intro:
          'After double fertilisation, the ovule matures into a seed while the ovary develops into a fruit.',
      points: [
        'True fruits develop strictly from the ovary (mango, pea).',
        'False fruits also include thalamus or floral parts (apple, strawberry, cashew).',
        'Parthenocarpic fruits develop without fertilisation and are seedless (banana).',
        'Perisperm is the persistent nucellus in seeds like black pepper and beet.',
        'Apomixis mimics sexual reproduction by forming seeds without fertilisation — huge value in hybrid seed industry.',
      ],
      boxTitle: 'Albuminous vs Non-Albuminous Seeds',
      boxLines: [
        '• Albuminous (endosperm persists): Wheat, maize, barley, castor.',
        '• Non-albuminous (endosperm consumed): Pea, groundnut, beans.',
      ],
      commonMistake: 'Do not confuse parthenocarpy (seedless fruit) with apomixis (seed without fertilisation).',
    ),
  ],
  'bio12_ch02': [
    ExtraNotebookPage(
      badge: '★ Male & Female Systems',
      title: 'Gametogenesis: Spermatogenesis vs Oogenesis',
      intro:
          'Both processes involve mitosis, growth, and meiosis, yet produce vastly different numbers of functional gametes.',
      points: [
        'Spermatogenesis begins at puberty under GnRH → LH (Leydig cells → androgens) and FSH (Sertoli cells → spermiogenesis factors).',
        '1 primary spermatocyte (2n) produces 4 functional haploid sperms (n).',
        'Oogenesis begins in the embryonic ovary itself — millions of gamete mother cells (oogonia) arrest at Prophase I.',
        '1 primary oocyte (2n) produces ONLY 1 functional ovum (n) and polar bodies.',
        'Secondary oocyte arrests at Metaphase II until sperm entry completes Meiosis II.',
      ],
      boxTitle: 'Sperm Structure (High-Yield Parts)',
      boxLines: [
        '• Acrosome: hydrolytic enzymes (hyaluronidase) for egg penetration.',
        '• Middle piece: spirally coiled mitochondria providing ATP for tail motility.',
      ],
      examTip: 'Remember: Sertoli cells nourish sperms; Leydig cells secrete testosterone.',
    ),
    ExtraNotebookPage(
      badge: '★ Menstrual Cycle',
      title: 'Phases of Menstrual Cycle & Pregnancy Hormones',
      intro:
          'The ~28-day ovarian and uterine cycle is coordinated by pituitary (FSH, LH) and ovarian (oestrogen, progesterone) hormones.',
      points: [
        'Menstrual phase (days 1–5): breakdown of endometrial lining due to falling progesterone.',
        'Follicular/Proliferative phase (days 6–13): FSH stimulates follicle growth; rising oestrogen rebuilds endometrium.',
        'Ovulatory phase (day 14): LH surge triggers rupture of Graafian follicle and release of secondary oocyte.',
        'Luteal/Secretory phase (days 15–28): corpus luteum secretes progesterone to maintain endometrium for implantation.',
        'Pregnancy-only hormones: hCG & hPL (placenta), and relaxin (ovary in late pregnancy).',
      ],
      commonMistake: 'Corpus luteum secretes mainly PROGESTERONE (essential for pregnancy), not oestrogen alone.',
    ),
    ExtraNotebookPage(
      badge: '★ Parturition & Lactation',
      title: 'Implantation, Foetal Development & Birth',
      intro:
          'Fertilisation happens in the ampullary region of the fallopian tube, followed by cleavage into a blastocyst.',
      points: [
        'Morula (8–16 blastomeres) → Blastocyst (outer trophoblast forms chorionic villi; inner cell mass forms embryo).',
        'Month 1: heart formed; Month 2: limbs & digits; Month 3: major organ systems; Month 5: first movement & hair.',
        'Foetal ejection reflex signals maternal pituitary to release oxytocin (positive feedback loop).',
        'Colostrum (first few days of milk) is rich in IgA antibodies giving passive immunity to the baby.',
      ],
      examTip: 'Cleavage divisions are rapid mitotic divisions without net increase in cytoplasmic volume.',
    ),
  ],
  'bio12_ch03': [
    ExtraNotebookPage(
      badge: '★ Board Comparison',
      title: 'Contraceptive Methods — Quick Comparison Sheet',
      intro:
          'Compare mechanism, reversibility, and NCERT examples of every birth control category.',
      points: [
        'Natural methods: periodic abstinence (avoid coitus days 10–17), coitus interruptus, LAM (effective up to 6 months).',
        'Barrier methods: condoms (also protect against STIs/AIDS!), diaphragms, cervical caps, vaults.',
        'Non-medicated IUD: Lippes loop (increases phagocytosis of sperms).',
        'Copper-releasing IUD: Cu-T, Cu-7, Multiload 375 (Cu ions suppress sperm motility).',
        'Hormone-releasing IUD: Progestasert, LNG-20 (makes uterus unsuitable for implantation).',
      ],
      boxTitle: 'Terminal (Permanent) Methods',
      boxLines: [
        '• Vasectomy: small part of vas deferens removed/tied (male).',
        '• Tubectomy: small part of fallopian tube removed/tied (female).',
      ],
      examTip: 'Only BARRIER methods (condoms) prevent both pregnancy AND sexually transmitted infections.',
    ),
    ExtraNotebookPage(
      badge: '★ Infertility & ART',
      title: 'IVF, ZIFT, IUT, GIFT & ICSI Decision Guide',
      intro:
          'Match the exact infertility technique to the site of fertilisation and blastomere count.',
      points: [
        'ZIFT (Zygote Intra Fallopian Transfer): zygote or embryo ≤ 8 blastomeres placed into fallopian tube.',
        'IUT (Intra Uterine Transfer): embryo > 8 blastomeres placed directly into uterus.',
        'GIFT (Gamete Intra Fallopian Transfer): ovum from donor transferred into fallopian tube for in-vivo fertilisation.',
        'ICSI (Intra Cytoplasmic Sperm Injection): single sperm injected directly into egg cytoplasm.',
        'AI / IUI: semen artificially introduced into vagina or uterus (low sperm count cases).',
      ],
      commonMistake: 'In-vitro fertilisation happens outside the body (ZIFT, IUT, ICSI); GIFT is in-vivo!',
    ),
  ],
  'bio12_ch04_mendel': [
    ExtraNotebookPage(
      badge: '★ Chromosomal Theory',
      title: 'Linkage, Recombination & Morgan’s Experiment',
      intro:
          'T.H. Morgan worked on fruit fly (Drosophila melanogaster) to prove genes lie linearly on chromosomes.',
      points: [
        'Why Drosophila? Short life cycle (~2 weeks), single mating yields many progeny, clear sex differences, hereditary variations.',
        'Tightly linked genes (white & yellow) showed only 1.3% recombination (98.7% parental).',
        'Loosely linked genes (white & miniature wing) showed 37.2% recombination (62.8% parental).',
        'Alfred Sturtevant used recombination frequency to create the first genetic linkage maps (1% recombination = 1 cM).',
      ],
      examTip: 'Higher linkage = LOWER recombination percentage = MORE parental combinations.',
    ),
    ExtraNotebookPage(
      badge: '★ Pedigree & Disorders',
      title: 'Mendelian vs Chromosomal Disorders Summary',
      intro:
          'Pedigree analysis traces inheritance of traits across generations to distinguish autosomal vs sex-linked disorders.',
      points: [
        'Haemophilia: X-linked recessive — defective clotting factor; affected males usually get the allele from carrier mothers.',
        'Colour blindness: X-linked recessive — failure to distinguish red and green colours (~8% males, 0.4% females).',
        'Phenylketonuria (PKU): autosomal recessive — missing enzyme prevents phenylalanine → tyrosine conversion.',
        'Thalassaemia: autosomal recessive — quantitative reduction in α- or β-globin synthesis.',
        'Down’s (47, +21), Klinefelter’s (47, XXY — sterile male with gynaecomastia), Turner’s (45, XO — sterile female).',
      ],
      commonMistake: 'Sickle-cell anaemia is qualitative (wrong amino acid); thalassaemia is quantitative (too few chains).',
    ),
  ],
  'bio12_ch04': [
    ExtraNotebookPage(
      badge: '★ Central Dogma',
      title: 'Transcription, Genetic Code & Translation',
      intro:
          'Genetic information flows DNA → mRNA (transcription) → Protein (translation).',
      points: [
        'Transcription unit: Promoter + Structural gene + Terminator on the 3′→5′ template strand.',
        'In eukaryotes, hnRNA undergoes Capping (5′ mGppp), Tailing (3′ poly-A), and Splicing (introns removed, exons joined).',
        'Genetic code properties: Triplet (61 coding + 3 stop: UAA, UAG, UGA), Unambiguous, Degenerate, Universal, Commaless.',
        'AUG is the dual-function start codon (codes for Methionine).',
        'Translation happens on ribosomes: initiation → elongation (peptide bonds via ribozyme 23S rRNA) → termination.',
      ],
      boxTitle: 'Three RNA Polymerases (Eukaryotes)',
      boxLines: [
        '• RNA Pol I → rRNAs (28S, 18S, 5.8S)',
        '• RNA Pol II → hnRNA (precursor of mRNA)',
        '• RNA Pol III → tRNA, 5S rRNA, snRNAs',
      ],
      examTip: 'Remember: 3 stop codons (UAA, UAG, UGA) do NOT code for any amino acid.',
    ),
    ExtraNotebookPage(
      badge: '★ Gene Regulation',
      title: 'Lac Operon & DNA Fingerprinting (VNTR)',
      intro:
          'Jacob & Monod explained inducible gene regulation in E. coli using the lactose operon.',
      points: [
        'Lac operon components: i gene (repressor), promoter (P), operator (O), structural genes z (β-galactosidase), y (permease), a (transacetylase).',
        'Without lactose (OFF): repressor protein binds operator and blocks RNA polymerase.',
        'With lactose/allolactose (ON): inducer binds & inactivates repressor → transcription proceeds.',
        'DNA fingerprinting (Alec Jeffreys) uses VNTR (Variable Number of Tandem Repeats) minisatellites + Southern blotting.',
      ],
      commonMistake: 'Lactose is the inducer — it does NOT activate the repressor; it INACTIVATES the repressor!',
    ),
  ],
  'bio12_ch06': [
    ExtraNotebookPage(
      badge: '★ Theories of Evolution',
      title: 'Origin of Life, Darwinism & Mutation Theory',
      intro:
          'Compare chemical evolution, Lamarckism, Darwin’s natural selection, and de Vries’ mutation theory.',
      points: [
        'Oparin-Haldane: life arose from pre-existing non-living organic molecules (chemical evolution).',
        'Miller-Urey (1953) created amino acids using CH4, NH3, H2, water vapour, and electric sparks at 800 °C.',
        'Darwin’s key concepts: branching descent and natural selection (small, directional, gradual variations).',
        'Hugo de Vries (evening primrose): large, random, directionless mutations — saltation (single-step large mutation).',
      ],
      examTip: 'Convergent evolution → analogous organs; Divergent evolution → homologous organs.',
    ),
    ExtraNotebookPage(
      badge: '★ Human Evolution',
      title: 'Human Evolution Timeline (High-Yield Order)',
      intro:
          'Brain capacity steadily increased from early apes to modern Homo sapiens.',
      points: [
        'Dryopithecus (ape-like) & Ramapithecus (more man-like) — ~15 mya.',
        'Australopithecines — hunted with stone weapons, ate fruit (East Africa).',
        'Homo habilis — first human-like hominid, brain 650–800 cc, did not eat meat.',
        'Homo erectus — Java fossils, brain ~900 cc, probably ate meat.',
        'Neanderthal man — brain 1400 cc, used hides & buried dead → modern Homo sapiens.',
      ],
      commonMistake: 'Remember: Neanderthal had a 1400 cc brain — do not swap with Homo erectus (900 cc).',
    ),
  ],
  'bio12_ch07': [
    ExtraNotebookPage(
      badge: '★ Pathogens Cheatsheet',
      title: 'Common Human Diseases — Vector, Pathogen & Test',
      intro:
          'A single quick-reference sheet covering every major bacterial, viral, protozoan, and helminthic disease in NCERT.',
      points: [
        'Typhoid: Salmonella typhi (bacterium) → contaminated food/water → Widal test.',
        'Pneumonia: Streptococcus pneumoniae / Haemophilus influenzae → alveoli fill with fluid.',
        'Malaria: Plasmodium vivax / falciparum → female Anopheles vector → sporozoite infective stage.',
        'Amoebiasis: Entamoeba histolytica → houseflies mechanical carriers → abdominal pain & mucus stools.',
        'Ascariasis (Ascaris) & Filariasis/Elephantiasis (Wuchereria bancrofti via Culex mosquito).',
      ],
      examTip: 'Always write the scientific name with genus capitalised and species lowercase.',
    ),
    ExtraNotebookPage(
      badge: '★ AIDS & Cancer',
      title: 'HIV Replication, Cancer & Drug Abuse',
      intro:
          'Understanding retroviral replication, oncogenes, and adolescence addiction prevention.',
      points: [
        'HIV enters macrophages & helper T-cells (TH); viral RNA converts to DNA using reverse transcriptase.',
        'Progressive drop in TH cells causes severe immunodeficiency → opportunistic infections.',
        'Benign tumours remain confined; Malignant tumours invade tissues and spread (metastasis).',
        'Opioids (heroin/smack — Papaver somniferum), Cannabinoids (Cannabis sativa), Coca alkaloids (cocaine).',
      ],
      commonMistake: 'HIV is NOT spread by hugging, shaking hands, or sharing food — only blood, needles, sexual contact, or mother-to-child.',
    ),
  ],
  'bio12_ch08': [
    ExtraNotebookPage(
      badge: '★ Industrial Microbes',
      title: 'Organic Acids, Enzymes & Antibiotics',
      intro:
          'Microbes power large-scale fermenters producing acids, enzymes, ethanol, and life-saving antibiotics.',
      points: [
        'Penicillin (first antibiotic): Alexander Fleming from Penicillium notatum (tested by Chain & Florey).',
        'Citric acid → Aspergillus niger; Acetic acid → Acetobacter aceti.',
        'Butyric acid → Clostridium butylicum; Lactic acid → Lactobacillus.',
        'Lipases remove oily stains in detergents; Pectinases & Proteases clarify bottled fruit juices.',
      ],
      examTip: 'Distilled alcoholic drinks (whisky, brandy, rum) vs undistilled (wine, beer).',
    ),
    ExtraNotebookPage(
      badge: '★ Sewage & Biogas',
      title: 'STP Stages, Biogas Plant & Biocontrol Agents',
      intro:
          'Microbes purify municipal sewage and generate clean methane-rich biogas from cattle dung.',
      points: [
        'Primary treatment: sequential filtration + sedimentation removes floating debris & grit.',
        'Secondary treatment: aeration tank grows aerobic flocs reducing BOD sharply.',
        'Anaerobic sludge digester: methanogens (Methanobacterium) produce biogas (CH4 + H2S + CO2).',
        'Biocontrol: Baculoviruses (Nucleopolyhedrovirus) are species-specific narrow-spectrum insecticides ideal for IPM.',
      ],
      commonMistake: 'Do NOT write activated sludge is anaerobic — aeration tank is aerobic; only the sludge digester is anaerobic.',
    ),
  ],
  'bio12_ch09': [
    ExtraNotebookPage(
      badge: '★ Restriction Enzymes',
      title: 'Tools of rDNA Technology & pBR322 Vector',
      intro:
          'Genetic engineering combines restriction enzymes, DNA ligase, cloning vectors, and competent hosts.',
      points: [
        'Restriction endonucleases cut DNA at palindromic recognition sequences (e.g., EcoRI cuts 5′-GAATTC-3′ producing sticky ends).',
        'Gel electrophoresis separates DNA fragments by size — smaller fragments move FASTER toward the anode (+).',
        'DNA stained with ethidium bromide glows bright ORANGE under UV light.',
        'Ideal cloning vector (pBR322) features: Ori, Selectable markers (ampR, tetR), and unique Cloning sites.',
      ],
      examTip: 'Insertional inactivation of lacZ gene gives WHITE recombinant colonies vs BLUE non-recombinants.',
    ),
    ExtraNotebookPage(
      badge: '★ Downstream Processing',
      title: 'Making Host Competent, PCR & Bioreactors',
      intro:
          'Once recombinant DNA is built, it must enter a host cell and scale up inside stirred-tank bioreactors.',
      points: [
        'Competent bacterial host: divalent Ca²⁺ ions + heat shock (ice → 42 °C → ice).',
        'Micro-injection (animal cells), Gene gun/Biolistics (plant cells using gold/tungsten particles), Disarmed pathogens (Agrobacterium Ti plasmid).',
        'PCR amplifies DNA exponentially (Denaturation 94 °C → Annealing 55 °C → Extension 72 °C using Taq polymerase).',
        'Bioreactor maintains optimal pH, temperature, dissolved O2, foam control, and sterile sampling.',
      ],
      commonMistake: 'DNA is NEGATIVELY charged — so in gel electrophoresis it ALWAYS moves toward the positive ANODE.',
    ),
  ],
  'bio12_ch10': [
    ExtraNotebookPage(
      badge: '★ Agriculture Biotech',
      title: 'Bt Crops & RNA Interference (RNAi)',
      intro:
          'Biotechnology boosts crop yield and eliminates pesticide dependence via insect-specific genes.',
      points: [
        'Green Revolution tripled food supply mainly through improved crop varieties, better management, and agrochemicals.',
        'GM crops offer abiotic stress tolerance, reduced post-harvest loss, enhanced nutritional value (Golden Rice — Vitamin A).',
        'RNAi in tobacco uses Agrobacterium to introduce nematode-specific genes producing both sense & antisense RNA → dsRNA.',
        'dsRNA triggers silencing of specific mRNA of Meloidegyne incognitia — parasite cannot survive.',
      ],
      examTip: 'Know exact match: cryIAc & cryIIAb → cotton bollworms; cryIAb → corn borer.',
    ),
    ExtraNotebookPage(
      badge: '★ Medicine & Ethics',
      title: 'Humulin, Gene Therapy, Molecular Diagnosis & Biopiracy',
      intro:
          'Modern biotech produces pure human proteins and catches diseases at ultra-low pathogen counts.',
      points: [
        'Earlier insulin from slaughtered cattle/pigs caused allergies; Eli Lilly engineered E. coli for pure Humulin.',
        'ADA deficiency gene therapy: functional ADA cDNA introduced into lymphocytes (periodic infusion needed unless done in early embryo).',
        'Biopiracy example: 1997 US patent on Basmati rice challenged due to traditional Indian heritage.',
        '95% of all transgenic animals are MICE (used to test vaccine safety and chemical toxicity).',
      ],
      commonMistake: 'Pro-insulin has A + B + C chains; mature functional insulin has ONLY A and B chains linked by disulphide bonds.',
    ),
  ],
  'bio12_ch11': [
    ExtraNotebookPage(
      badge: '★ Growth Curves',
      title: 'Population Attributes, Age Pyramids & Growth Models',
      intro:
          'Populations possess birth rate, death rate, sex ratio, and age distributions that predict future growth.',
      points: [
        'Expanding age pyramid: broad base (many young) → growing population.',
        'Stable age pyramid: bell-shaped → constant population size.',
        'Declining age pyramid: narrow base (urn-shaped) → shrinking population.',
        'Exponential curve (J-shaped): dN/dt = rN (unlimited resources).',
        'Logistic curve (S-shaped): dN/dt = rN[(K − N)/K] (realistic carrying capacity K).',
      ],
      examTip: 'Intrinsic rate of natural increase (r) measures the biotic potential of a population.',
    ),
    ExtraNotebookPage(
      badge: '★ Species Interactions',
      title: 'Six Population Interactions — NCERT Examples Table',
      intro:
          'Every ecological interaction is classified as beneficial (+), harmful (−), or neutral (0).',
      points: [
        'Mutualism (+, +): Lichens, Mycorrhizae, Fig & wasp, Orchid Ophrys & bee (sexual deceit).',
        'Commensalism (+, 0): Orchid on mango branch, barnacles on whale, cattle egret & grazing cattle, sea anemone & clownfish.',
        'Predation (+, −): maintains prey balance & species diversity (Pisaster starfish experiment).',
        'Parasitism (+, −): Cuscuta (total stem parasite), liver fluke, brood parasitism (koel lays eggs in crow nest).',
        'Competition (−, −): Abingdon tortoise & goats; Amensalism (−, 0): Penicillium inhibiting bacteria.',
      ],
      commonMistake: 'Orchid growing on a mango tree is COMMENSALISM (+,0), NOT parasitism!',
    ),
  ],
  'bio12_ch12': [
    ExtraNotebookPage(
      badge: '★ Decomposition & Productivity',
      title: 'Factors Controlling Decomposition & Productivity',
      intro:
          'Temperature, soil moisture, and detritus chemistry dictate how fast nutrients recycle.',
      points: [
        'Primary productivity varies by ecosystem — oceans cover ~70% of Earth yet contribute only ~55 billion tons (out of 170 billion tons) due to low nutrient/light availability.',
        'Warm and moist environment favours rapid decomposition; low temp & anaerobiosis inhibit it.',
        'Nitrogen- and sugar-rich detritus decomposes FAST; lignin- and chitin-rich detritus decomposes SLOWLY.',
      ],
      examTip: 'Order of decomposition: Fragmentation → Leaching → Catabolism → Humification → Mineralisation.',
    ),
    ExtraNotebookPage(
      badge: '★ Food Chains & Pyramids',
      title: 'GFC vs DFC & Limitations of Ecological Pyramids',
      intro:
          'Energy transfers through grazing and detritus food chains with inevitable heat losses.',
      points: [
        'GFC (Grazing Food Chain): major conduit for energy flow in AQUATIC ecosystems.',
        'DFC (Detritus Food Chain): major conduit for energy flow in TERRESTRIAL ecosystems.',
        'Pyramid limitations: does NOT account for same species at multiple trophic levels; assumes simple food chain; ignores saprophytes/decomposers.',
      ],
      commonMistake: 'Pyramid of biomass in the sea is INVERTED, whereas pyramid of energy is ALWAYS upright.',
    ),
  ],
  'bio12_ch13': [
    ExtraNotebookPage(
      badge: '★ Patterns & Loss',
      title: 'Latitudinal Gradients & The Evil Quartet',
      intro:
          'Tropical regions hold far more species than temperate or polar zones due to long evolutionary stability.',
      points: [
        'Why tropics are richer: less frequent glaciation, less seasonal/more predictable climate, higher solar energy → greater productivity.',
        'Habitat loss & fragmentation: single most important cause driving species extinction (Amazon rainforest shrinking).',
        'Over-exploitation: Steller’s sea cow, passenger pigeon driven extinct by humans.',
        'Alien invasions: Nile perch wiped out 200+ Lake Victoria cichlid species.',
        'Co-extinction: obligatory plant-pollinator or host-parasite pairs vanish together.',
      ],
      examTip: 'Remember: Log S = log C + Z log A gives a STRAIGHT line on a log-log plot.',
    ),
    ExtraNotebookPage(
      badge: '★ Conservation Guide',
      title: 'In-Situ vs Ex-Situ Conservation Strategies',
      intro:
          'Protecting biodiversity requires both safeguarding whole ecosystems and rescuing critically threatened species.',
      points: [
        'In-situ (on-site): Biodiversity hotspots (34 globally; 3 in India: Western Ghats & Sri Lanka, Indo-Burma, Himalaya), National Parks, Wildlife Sanctuaries, Biosphere Reserves, Sacred Groves.',
        'Ex-situ (off-site): Zoological parks, Botanical gardens, Wildlife safari parks, Seed banks, Tissue culture, Cryopreservation (−196 °C liquid N2).',
        'Earth Summit (Rio de Janeiro, 1992) & World Summit on Sustainable Development (Johannesburg, 2002).',
      ],
      commonMistake: 'Sacred groves (Meghalaya, Rajasthan, Karnataka) are IN-SITU conservation, NOT ex-situ.',
    ),
  ],
};
