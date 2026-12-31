import '../models/bio_models.dart';

const List<DifferencePair> importantDifferences = [
  DifferencePair(
    title: 'Aerobic vs Anaerobic Respiration',
    leftHeader: 'Aerobic',
    rightHeader: 'Anaerobic',
    chapterId: 'ch05',
    rows: [
      ('Occurs in presence of oxygen', 'Occurs in absence/lack of oxygen'),
      ('Takes place in mitochondria', 'Takes place in cytoplasm'),
      ('End products: CO₂ + H₂O', 'Yeast: Ethanol + CO₂; Muscle: Lactic acid'),
      ('Releases large amount of energy', 'Releases very small amount of energy'),
    ],
  ),
  DifferencePair(
    title: 'Arteries vs Veins',
    leftHeader: 'Arteries',
    rightHeader: 'Veins',
    chapterId: 'ch05',
    rows: [
      ('Carry blood away from heart', 'Carry blood toward heart'),
      ('Thick elastic muscular walls', 'Thinner walls, larger lumen'),
      ('Valves absent (except heart exit)', 'Valves present to prevent backflow'),
      ('High blood pressure', 'Low blood pressure'),
    ],
  ),
  DifferencePair(
    title: 'Xylem vs Phloem',
    leftHeader: 'Xylem',
    rightHeader: 'Phloem',
    chapterId: 'ch05',
    rows: [
      ('Transports water & minerals', 'Transports soluble food (translocation)'),
      ('Unidirectional (roots → leaves)', 'Bidirectional (up & down)'),
      ('Passive (transpiration pull)', 'Active process (uses ATP)'),
      ('Mostly dead cells (vessels/tracheids)', 'Living cells (sieve tubes & companion cells)'),
    ],
  ),
  DifferencePair(
    title: 'Nervous System vs Hormonal System',
    leftHeader: 'Nervous Control',
    rightHeader: 'Hormonal Control',
    chapterId: 'ch06',
    rows: [
      ('Uses electrical impulses', 'Uses chemical messengers (hormones)'),
      ('Very fast response', 'Relatively slow response'),
      ('Short-lived effect', 'Longer-lasting effect'),
      ('Targets specific muscles/glands', 'Travels in blood to target organs'),
    ],
  ),
  DifferencePair(
    title: 'Self-Pollination vs Cross-Pollination',
    leftHeader: 'Self-Pollination',
    rightHeader: 'Cross-Pollination',
    chapterId: 'ch07',
    rows: [
      ('Pollen lands on same flower/plant', 'Pollen moves to a different plant of same species'),
      ('No external agent usually required', 'Needs wind, water, or insects'),
      ('Produces less variation', 'Produces greater variation'),
    ],
  ),
  DifferencePair(
    title: 'Biodegradable vs Non-Biodegradable',
    leftHeader: 'Biodegradable',
    rightHeader: 'Non-Biodegradable',
    chapterId: 'ch13',
    rows: [
      ('Broken down by microbial enzymes', 'Cannot be decomposed by microbes'),
      ('Returns nutrients to nature', 'Persists and causes pollution'),
      ('Examples: peels, paper, cotton', 'Examples: plastic, glass, metals'),
    ],
  ),
];

const List<ExamQA> examBoosterQAs = [
  ExamQA(
    chapterTitle: 'Life Processes',
    isLongAnswer: false,
    question: 'Why do ventricles have thicker walls than atria?',
    answer: 'Atria only push blood into adjacent ventricles, whereas ventricles pump blood under high pressure to the lungs and the entire body.',
  ),
  ExamQA(
    chapterTitle: 'Life Processes',
    isLongAnswer: false,
    question: 'What is the role of saliva in digestion?',
    answer: 'Saliva moistens food for swallowing and contains salivary amylase, which converts complex starch into simpler sugars.',
  ),
  ExamQA(
    chapterTitle: 'Life Processes',
    isLongAnswer: true,
    question: 'Explain the three main events of photosynthesis and how stomata regulate gas exchange.',
    answer: '1. Chlorophyll absorbs light energy.\n2. Light energy converts to chemical energy and water splits into H₂ and O₂.\n3. CO₂ is reduced to carbohydrates (glucose).\nGuard cells around stomata swell when water enters (opening the pore for CO₂ entry and O₂ release) and shrink when water leaves (closing the pore to prevent water loss).',
  ),
  ExamQA(
    chapterTitle: 'Control and Coordination',
    isLongAnswer: false,
    question: 'Why is iodised salt recommended in our daily diet?',
    answer: 'Iodine is essential for the thyroid gland to produce thyroxine hormone, which regulates metabolism. Deficiency causes goitre.',
  ),
  ExamQA(
    chapterTitle: 'Control and Coordination',
    isLongAnswer: true,
    question: 'Trace a reflex arc when you accidentally touch a hot object and explain why it occurs in the spinal cord.',
    answer: 'Path: Heat stimulus → Pain receptor in skin → Sensory neuron → Relay neuron in spinal cord → Motor neuron → Arm muscle (effector) contracts to pull the hand back.\nIt occurs in the spinal cord because thinking through the brain takes longer and could result in severe burns. The brain still receives the signal shortly afterward.',
  ),
  ExamQA(
    chapterTitle: 'How do Organisms Reproduce?',
    isLongAnswer: false,
    question: 'State two functions of the placenta during pregnancy.',
    answer: '1. Supplies glucose and oxygen from the mother’s blood to the developing embryo.\n2. Removes waste products like CO₂ from the embryo into the mother’s blood.',
  ),
  ExamQA(
    chapterTitle: 'Heredity',
    isLongAnswer: true,
    question: 'Explain with a flowchart how biological sex is determined in human beings.',
    answer: 'Human females have XX chromosomes, so every egg carries X. Males have XY chromosomes, so 50% of sperms carry X and 50% carry Y.\n• Egg (X) + Sperm (X) → XX (Female)\n• Egg (X) + Sperm (Y) → XY (Male)\nThus, the father’s sperm determines the child’s sex with equal 50:50 probability.',
  ),
  ExamQA(
    chapterTitle: 'Our Environment',
    isLongAnswer: false,
    question: 'Why is the flow of energy in a food chain strictly unidirectional?',
    answer: 'Energy captured by autotrophs does not revert to the sun, and energy passed to consumers cannot move backward to lower trophic levels; ~90% is lost as heat at each step.',
  ),
];

const List<String> frequentlyTestedConcepts = [
  'Balanced equation of photosynthesis & role of guard cells (Ch 5)',
  '3-pathway glucose breakdown flowchart (yeast, muscle, mitochondria) (Ch 5)',
  'Double circulation & artery vs vein differences (Ch 5)',
  'Labelled nephron & selective reabsorption (Ch 5)',
  'Reflex arc pathway & synapse chemical relay (Ch 6)',
  'Auxin role in phototropism & endocrine hormone table (Ch 6)',
  'Pollination vs fertilisation; ovary→fruit, ovule→seed (Ch 7)',
  'Placenta role, oviduct fertilisation & STDs/contraception (Ch 7)',
  'Monohybrid (3:1 / 1:2:1) & dihybrid (9:3:3:1) crosses (Ch 8)',
  'XX/XY sex determination flowchart (Ch 8)',
  '10% energy law numericals & biological magnification (Ch 13)',
  'Ozone (O₃) formation equations & CFC depletion (Ch 13)',
];
