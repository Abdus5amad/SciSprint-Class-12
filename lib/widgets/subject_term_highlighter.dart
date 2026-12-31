import 'package:material_ui/material_ui.dart';
import '../models/bio_models.dart';

/// Pastel inline highlighter tailored strictly to **Class 12 NCERT Biology**
/// (Ch 01–13) and **Class 12 NCERT Chemistry** (Ch 01–10).
/// Supports both straight (`'`) and curly (`’`) apostrophes.
class SubjectTermHighlighter {
  SubjectTermHighlighter._();

  static const TextStyle _pink = TextStyle(
    backgroundColor: Color(0x88FBCFE8),
    fontWeight: FontWeight.w700,
    color: Color(0xFF831843),
  );

  static const TextStyle _yellow = TextStyle(
    backgroundColor: Color(0x88FEF08A),
    fontWeight: FontWeight.w700,
    color: Color(0xFF161A1E),
  );

  static const TextStyle _green = TextStyle(
    backgroundColor: Color(0x80BBF7D0),
    fontWeight: FontWeight.w700,
    color: Color(0xFF14532D),
  );

  static const TextStyle _blue = TextStyle(
    backgroundColor: Color(0x80BAE6FD),
    fontWeight: FontWeight.w700,
    color: Color(0xFF0C4A6E),
  );

  static const TextStyle _orange = TextStyle(
    backgroundColor: Color(0x85FED7AA),
    fontWeight: FontWeight.w700,
    color: Color(0xFF7C2D12),
  );

  static const TextStyle _purple = TextStyle(
    backgroundColor: Color(0x80E9D5FF),
    fontWeight: FontWeight.w700,
    color: Color(0xFF4C1D95),
  );

  static final Map<String, TextStyle> _bioStyles = _buildBioMap();
  static final RegExp _bioRegex = _buildRegex(_bioStyles);

  static final Map<String, TextStyle> _chemStyles = _buildChemMap();
  static final RegExp _chemRegex = _buildRegex(_chemStyles);

  static final Map<String, TextStyle> _phyStyles = _buildPhyMap();
  static final RegExp _phyRegex = _buildRegex(_phyStyles);

  static Map<String, TextStyle> _buildBioMap() {
    final m = <String, TextStyle>{};
    void put(List<String> terms, TextStyle s) {
      for (final t in terms) {
        m.putIfAbsent(t.toLowerCase(), () => s);
      }
    }

    put([
      'double fertilisation', 'triple fusion', 'apomixis', 'polyembryony',
      'spermatogenesis', 'oogenesis', 'menstrual cycle', 'implantation',
      'parturition', 'lactation', 'central dogma', 'semi-conservative',
      'replication fork', 'Okazaki fragments', 'leading strand',
      'lagging strand', 'transcription', 'translation', 'genetic code',
      'lac operon', 'DNA fingerprinting', 'VNTR', 'adaptive radiation',
      'natural selection', 'recombinant DNA', 'PCR', 'gel electrophoresis',
      'bioreactor', 'gene therapy', 'ecological pyramid',
      'gross primary productivity', 'net primary productivity',
      'biodiversity hotspots', 'species-area relationship',
    ], _pink);

    put([
      'microsporogenesis', 'megasporogenesis', 'pollination', 'autogamy',
      'geitonogamy', 'xenogamy', 'gametogenesis', 'fertilisation', 'cleavage',
      'blastocyst', 'amniocentesis', 'vasectomy', 'tubectomy', 'codominance',
      'incomplete dominance', 'pleiotropy', 'polygenic inheritance',
      'test cross', 'linkage', 'recombination', 'splicing', 'capping',
      'tailing', 'homology', 'analogy', 'convergent evolution',
      'divergent evolution', 'innate immunity', 'acquired immunity',
      'active immunity', 'passive immunity', 'metastasis', 'decomposition',
      'fragmentation', 'leaching', 'catabolism', 'humification',
      'mineralisation', 'endemism', 'cryopreservation', 'biopiracy',
    ], _yellow);

    put([
      'tapetum', 'exine', 'intine', 'sporopollenin', 'germ pore', 'embryo sac',
      'synergids', 'antipodals', 'polar nuclei', 'endosperm', 'cotyledon',
      'seminiferous tubule', 'Sertoli cells', 'Leydig cells', 'epididymis',
      'acrosome', 'Graafian follicle', 'corpus luteum', 'endometrium',
      'placenta', 'colostrum', 'hCG', 'hPL', 'relaxin', 'oxytocin',
      'progesterone', 'oestrogen', 'LH', 'FSH', 'GnRH', 'testosterone',
      'MALT', 'interferons', 'flocs', 'Glomus', 'Trichoderma polysporum',
      'Monascus purpureus', 'Propionibacterium sharmanii',
      'Bacillus thuringiensis', 'Bt cotton', 'Saheli', 'Cu-T', 'LNG-20',
      'ZIFT', 'IUT', 'GIFT', 'ICSI', 'GEAC',
    ], _green);

    put([
      "Chargaff's rule", 'Hardy-Weinberg', "Lindeman's 10% law", 'Widal test',
      'ELISA', 'Western Blot', 'carrying capacity', 'logistic growth',
      'exponential growth', 'BOD', 'PAR', 'NPP', 'GPP', 'Rivet Popper',
      'Evil Quartet', 'in-situ', 'ex-situ',
    ], _blue);

    put([
      'mutation', 'aneuploidy', 'polyploidy', "Down's syndrome",
      "Klinefelter's syndrome", "Turner's syndrome", 'haemophilia',
      'sickle-cell anaemia', 'colour blindness', 'thalassaemia',
      'phenylketonuria', 'AIDS', 'HIV', 'cancer', 'haemozoin',
      'inbreeding depression', 'amensalism', 'brood parasitism',
    ], _orange);

    put([
      'DNA', 'RNA', 'mRNA', 'tRNA', 'rRNA', 'histone', 'nucleosome',
      'DNA polymerase', 'RNA polymerase', 'DNA ligase', 'plasmid', 'pBR322',
      'EcoRI', 'Taq polymerase', 'ethidium bromide', 'agarose', 'IgA', 'IgG',
      'IgE', 'IgM', 'Cyclosporin A', 'Statins', 'Streptokinase', 'Humulin',
      'C-peptide', 'cryIAc', 'cryIIAb', 'cryIAb', 'dsRNA', 'RNAi', 'ADA',
    ], _purple);

    return m;
  }

  static Map<String, TextStyle> _buildChemMap() {
    final m = <String, TextStyle>{};
    void put(List<String> terms, TextStyle s) {
      for (final t in terms) {
        m.putIfAbsent(t.toLowerCase(), () => s);
      }
    }

    // Pink: Key concepts & named reactions
    put([
      'SN1', 'SN2', 'Walden inversion', 'aldol condensation',
      'Cannizzaro reaction', 'Reimer-Tiemann', "Kolbe's reaction",
      'Williamson synthesis', 'Hoffmann bromamide', 'Sandmeyer reaction',
      'Finkelstein', 'Swarts', 'Wurtz', 'Wurtz-Fittig', 'Rosenmund reduction',
      'Clemmensen reduction', 'Wolff-Kishner', 'Gabriel phthalimide',
      'diazotisation', 'lanthanoid contraction', 'crystal field',
      'colligative properties', 'reverse osmosis', 'denaturation',
      'reducing sugars', 'non-reducing', 'chelation', 'isomerism',
    ], _pink);

    // Yellow: Definitions & core terms
    put([
      'molarity', 'molality', 'mole fraction', 'azeotrope', 'osmosis',
      'osmotic pressure', 'isotonic', 'ideal solution', 'non-ideal solution',
      'rate law', 'order of reaction', 'molecularity', 'half-life',
      'pseudo first-order', 'activation energy', 'catalyst',
      'coordination number', 'ligand', 'bidentate', 'ambidentate',
      'chirality', 'racemic mixture', 'enantiomer', 'anomers', 'zwitterion',
      'peptide bond', 'glycosidic bond', 'molar conductivity',
      'salt bridge', 'galvanic cell', 'electrolysis', 'corrosion',
    ], _yellow);

    // Green: Processes, tests & ion properties
    put([
      'Lucas test', "Tollens' test", "Fehling's test", 'iodoform test',
      'Hinsberg reagent', 'carbylamine', 'bromine water', 'd-d transitions',
      'interstitial compounds', 'magnetic moment', 'paramagnetic',
      'diamagnetic', 'ferromagnetic', 'Saytzeff', 'acidic medium',
      'polar aprotic', 'polar protic', 'fat-soluble', 'water-soluble',
    ], _green);

    // Blue: Laws, equations & rules
    put([
      "Raoult's law", "Henry's law", "Kohlrausch's law", "Faraday's law",
      'Nernst equation', 'Arrhenius equation', "van't Hoff",
      'electrode potential', 'limiting molar conductivity', 'rate constant',
      'first-order', 'zero-order', 'Markownikov', 'Markovnikov',
      'HVZ', 'electromotive force', 'EMF',
    ], _blue);

    // Orange: Conditions, warnings & common mistakes
    put([
      'positive deviation', 'negative deviation', 'steric hindrance',
      'alkaline', 'concentrated NaOH', 'dilute NaOH', 'alcoholic KOH',
      'aqueous KOH', 'no α-hydrogen', 'α-hydrogen', 'exception',
      'colourless', 'insoluble', 'precipitate', 'white ppt', 'brick-red',
    ], _orange);

    // Purple: Key reagents, compounds & complexes
    put([
      'KMnO4', 'K2Cr2O7', 'EDTA', 'cisplatin', 'DMSO', 'acetone',
      'NaNO2', 'HCl', 'HNO3', 'H2SO4', 'ZnCl2', 'Pd-BaSO4', 'CHCl3',
      'salicylaldehyde', 'salicylic acid', 'picric acid', 'aniline',
      'benzaldehyde', 'ethanal', 'glucose', 'fructose', 'sucrose',
      'maltose', 'lactose', 'starch', 'amylose', 'amylopectin',
      'DNA', 'RNA', 'phosgene', 'DDT', 'Grignard',
    ], _purple);

    return m;
  }

  static Map<String, TextStyle> _buildPhyMap() {
    final m = <String, TextStyle>{};
    void put(List<String> terms, TextStyle s) {
      for (final t in terms) {
        m.putIfAbsent(t.toLowerCase(), () => s);
      }
    }

    // Blue: Laws, equations & principles
    put([
      "Coulomb's law", "Gauss's law", "Ohm's law", "Kirchhoff's law",
      'Biot-Savart law', "Ampere's law", "Ampere's circuital law",
      "Faraday's law", "Lenz's law", "Curie's law", "Snell's law",
      "Malus's law", "Malus' law", "Brewster's law", "Huygens' principle",
      'de Broglie', "Einstein's photoelectric equation", 'Rydberg formula',
      'mass-action law', 'superposition principle',
    ], _blue);

    // Pink: Key concepts & phenomena
    put([
      'electric dipole', 'electric flux', 'equipotential surface',
      'dielectric', 'drift velocity', 'internal resistance',
      'Wheatstone bridge', 'Lorentz force', 'magnetic flux',
      'motional EMF', 'self-inductance',
      'mutual inductance', 'resonance', 'impedance', 'power factor',
      'wattless current', 'displacement current', 'total internal reflection',
      'critical angle', 'dispersion', 'interference', 'diffraction',
      'polarisation', 'photoelectric effect', 'threshold frequency',
      'stopping potential', 'mass defect', 'binding energy',
      'nuclear fission', 'nuclear fusion', 'depletion region', 'rectification',
    ], _pink);

    // Yellow: Core definitions & physical quantities
    put([
      'quantisation', 'capacitance', 'potential gradient', 'mobility',
      'resistivity', 'conductivity', 'magnetic susceptibility',
      'permeability', 'reactance', 'quality factor', 'RMS', 'wavefront',
      'coherent sources', 'fringe width', 'refractive index', 'focal length',
      'work function', 'Bohr radius', 'ionisation energy', 'nuclear density',
      'doping', 'band gap', 'barrier potential',
    ], _yellow);

    // Green: Devices, instruments & components
    put([
      'capacitor', 'ammeter', 'voltmeter', 'galvanometer', 'solenoid',
      'toroid', 'AC generator', 'transformer', 'microscope', 'telescope',
      'prism', 'concave mirror', 'convex lens', 'p-n junction', 'LED',
      'photodiode', 'solar cell', 'half-wave rectifier', 'full-wave rectifier',
    ], _green);

    // Orange: Warnings, losses & common mistakes
    put([
      'eddy current', 'hysteresis', 'flux leakage', 'copper loss',
      'forward bias', 'reverse bias', 'short-range', 'monopoles',
      'parallel currents attract', 'antiparallel', 'incoherent',
      'zero average power', 'electrically neutral',
    ], _orange);

    // Purple: Spectral series, particles, materials & constants
    put([
      'diamagnetic', 'paramagnetic', 'ferromagnetic', 'gamma rays', 'X-rays',
      'microwaves', 'infrared', 'Lyman', 'Balmer', 'Paschen', 'Brackett',
      'Pfund', 'n-type', 'p-type', 'intrinsic', 'extrinsic', 'silicon',
      'germanium', 'photon', 'nucleon', 'Farad', 'Henry', 'Weber', 'Tesla',
    ], _purple);

    return m;
  }

  static RegExp _buildRegex(Map<String, TextStyle> styles) {
    final sorted = styles.keys.toList()
      ..sort((a, b) => b.length.compareTo(a.length));
    final joined = sorted.map((term) {
      final escaped = RegExp.escape(term).replaceAll("'", "['\u2019]");
      return r'\b' + escaped + r'\b';
    }).join('|');
    return RegExp('($joined)', caseSensitive: false);
  }

  static TextSpan annotate(
    String text, {
    required BioSubject subject,
    required TextStyle baseStyle,
  }) {
    if (text.trim().isEmpty) {
      return TextSpan(text: text, style: baseStyle);
    }
    final (styles, regex) = switch (subject) {
      BioSubject.chemistry => (_chemStyles, _chemRegex),
      BioSubject.physics => (_phyStyles, _phyRegex),
      BioSubject.biology => (_bioStyles, _bioRegex),
    };

    final spans = <InlineSpan>[];
    var cursor = 0;
    for (final match in regex.allMatches(text)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, match.start)));
      }
      final matched = match.group(0)!;
      final key = matched.toLowerCase().replaceAll('\u2019', "'");
      spans.add(TextSpan(text: matched, style: styles[key]));
      cursor = match.end;
    }
    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor)));
    }
    return TextSpan(style: baseStyle, children: spans);
  }
}
