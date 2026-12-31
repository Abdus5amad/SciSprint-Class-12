import 'package:material_ui/material_ui.dart';

/// Pastel inline highlighter tailored strictly to **Class 12 NCERT Biology**
/// (all 13 chapters: Ch 01–13). Supports both straight (`'`) and curly (`’`)
/// apostrophes so terms always highlight cleanly on ruled notebook lines.
class BioTermHighlighter {
  BioTermHighlighter._();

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

  static final Map<String, TextStyle> _styles = _buildMap();
  static final RegExp _regex = _buildRegex();

  static Map<String, TextStyle> _buildMap() {
    final m = <String, TextStyle>{};
    void put(List<String> terms, TextStyle s) {
      for (final t in terms) {
        m.putIfAbsent(t.toLowerCase(), () => s);
      }
    }

    // Pink: High-yield NCERT concepts & exam keywords
    put([
      'double fertilisation',
      'triple fusion',
      'apomixis',
      'polyembryony',
      'spermatogenesis',
      'oogenesis',
      'menstrual cycle',
      'implantation',
      'parturition',
      'lactation',
      'central dogma',
      'semi-conservative',
      'replication fork',
      'Okazaki fragments',
      'leading strand',
      'lagging strand',
      'transcription',
      'translation',
      'genetic code',
      'lac operon',
      'DNA fingerprinting',
      'VNTR',
      'adaptive radiation',
      'natural selection',
      'recombinant DNA',
      'PCR',
      'gel electrophoresis',
      'bioreactor',
      'gene therapy',
      'ecological pyramid',
      'gross primary productivity',
      'net primary productivity',
      'biodiversity hotspots',
      'species-area relationship',
    ], _pink);

    // Yellow: Core definitions & processes
    put([
      'microsporogenesis',
      'megasporogenesis',
      'pollination',
      'autogamy',
      'geitonogamy',
      'xenogamy',
      'gametogenesis',
      'fertilisation',
      'cleavage',
      'blastocyst',
      'amniocentesis',
      'vasectomy',
      'tubectomy',
      'codominance',
      'incomplete dominance',
      'pleiotropy',
      'polygenic inheritance',
      'test cross',
      'linkage',
      'recombination',
      'splicing',
      'capping',
      'tailing',
      'homology',
      'analogy',
      'convergent evolution',
      'divergent evolution',
      'innate immunity',
      'acquired immunity',
      'active immunity',
      'passive immunity',
      'metastasis',
      'decomposition',
      'fragmentation',
      'leaching',
      'catabolism',
      'humification',
      'mineralisation',
      'endemism',
      'cryopreservation',
      'biopiracy',
    ], _yellow);

    // Green: Biological structures, organs, hormones & microbes
    put([
      'tapetum',
      'exine',
      'intine',
      'sporopollenin',
      'germ pore',
      'embryo sac',
      'synergids',
      'antipodals',
      'polar nuclei',
      'endosperm',
      'cotyledon',
      'seminiferous tubule',
      'Sertoli cells',
      'Leydig cells',
      'epididymis',
      'acrosome',
      'Graafian follicle',
      'corpus luteum',
      'endometrium',
      'placenta',
      'colostrum',
      'hCG',
      'hPL',
      'relaxin',
      'oxytocin',
      'progesterone',
      'oestrogen',
      'LH',
      'FSH',
      'GnRH',
      'testosterone',
      'MALT',
      'interferons',
      'flocs',
      'Glomus',
      'Trichoderma polysporum',
      'Monascus purpureus',
      'Propionibacterium sharmanii',
      'Bacillus thuringiensis',
      'Bt cotton',
      'Saheli',
      'Cu-T',
      'LNG-20',
      'ZIFT',
      'IUT',
      'GIFT',
      'ICSI',
      'GEAC',
    ], _green);

    // Blue: Important rules, equations, laws & tests
    put([
      "Chargaff's rule",
      "Hardy-Weinberg",
      "Lindeman's 10% law",
      'Widal test',
      'ELISA',
      'Western Blot',
      'carrying capacity',
      'logistic growth',
      'exponential growth',
      'BOD',
      'PAR',
      'NPP',
      'GPP',
      'Rivet Popper',
      'Evil Quartet',
      'in-situ',
      'ex-situ',
    ], _blue);

    // Orange: Disorders, syndromes, defects & common mistakes
    put([
      'mutation',
      'aneuploidy',
      'polyploidy',
      "Down's syndrome",
      "Klinefelter's syndrome",
      "Turner's syndrome",
      'haemophilia',
      'sickle-cell anaemia',
      'colour blindness',
      'thalassaemia',
      'phenylketonuria',
      'AIDS',
      'HIV',
      'cancer',
      'haemozoin',
      'inbreeding depression',
      'amensalism',
      'brood parasitism',
    ], _orange);

    // Purple: Key biomolecules, enzymes, vectors & genetics
    put([
      'DNA',
      'RNA',
      'mRNA',
      'tRNA',
      'rRNA',
      'histone',
      'nucleosome',
      'DNA polymerase',
      'RNA polymerase',
      'DNA ligase',
      'plasmid',
      'pBR322',
      'EcoRI',
      'Taq polymerase',
      'ethidium bromide',
      'agarose',
      'IgA',
      'IgG',
      'IgE',
      'IgM',
      'Cyclosporin A',
      'Statins',
      'Streptokinase',
      'Humulin',
      'C-peptide',
      'cryIAc',
      'cryIIAb',
      'cryIAb',
      'dsRNA',
      'RNAi',
      'ADA',
    ], _purple);

    return m;
  }

  static RegExp _buildRegex() {
    final sorted = _styles.keys.toList()
      ..sort((a, b) => b.length.compareTo(a.length));
    final joined = sorted.map((term) {
      final escaped = RegExp.escape(term).replaceAll("'", "['\u2019]");
      return r'\b' + escaped + r'\b';
    }).join('|');
    return RegExp('($joined)', caseSensitive: false);
  }

  static TextSpan annotate(String text, {required TextStyle baseStyle}) {
    if (text.trim().isEmpty) {
      return TextSpan(text: text, style: baseStyle);
    }
    final spans = <InlineSpan>[];
    var cursor = 0;
    for (final match in _regex.allMatches(text)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, match.start)));
      }
      final matched = match.group(0)!;
      final key = matched.toLowerCase().replaceAll('\u2019', "'");
      spans.add(TextSpan(text: matched, style: _styles[key]));
      cursor = match.end;
    }
    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor)));
    }
    return TextSpan(style: baseStyle, children: spans);
  }
}
