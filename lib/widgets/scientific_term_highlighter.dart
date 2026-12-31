import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

/// 6-Colour Semantic Pastel Highlighter + Natural Underline Annotator
/// strictly curated for **Class 12 PCB** (Biology, Chemistry & Physics).
///
/// Colour meaning (consistent across every chapter and subject):
/// - Yellow: Core definitions & foundational biological/chemical/physical processes
/// - Green:  Structures, organs, hormones, enzymes, cells & instruments
/// - Pink:   High-yield NCERT concepts & exam-critical keywords
/// - Blue:   Laws, formulas, equations, rules & theories
/// - Orange: Warnings, disorders, exceptions, defects & common mistakes
/// - Purple: Key biomolecules, reagents, complexes & notable examples
class ScientificTermHighlighter {
  ScientificTermHighlighter._();

  static const TextStyle _styleGreen = TextStyle(
    backgroundColor: Color(0x70BBF7D0),
    decoration: TextDecoration.underline,
    decorationColor: NotebookPaperTokens.inkTermUnderline,
    fontWeight: FontWeight.w700,
    color: NotebookPaperTokens.inkTermUnderline,
  );

  static const TextStyle _styleBlue = TextStyle(
    backgroundColor: Color(0x75BAE6FD),
    decoration: TextDecoration.underline,
    decorationColor: Color(0xFF0C4A6E),
    fontWeight: FontWeight.w700,
    color: Color(0xFF0C4A6E),
  );

  static const TextStyle _stylePink = TextStyle(
    backgroundColor: Color(0x75FBCFE8),
    fontWeight: FontWeight.w700,
    color: Color(0xFF831843),
  );

  static const TextStyle _styleOrange = TextStyle(
    backgroundColor: Color(0x80FED7AA),
    fontWeight: FontWeight.w700,
    color: Color(0xFF7C2D12),
  );

  static const TextStyle _stylePurple = TextStyle(
    backgroundColor: Color(0x75E9D5FF),
    fontWeight: FontWeight.w700,
    color: Color(0xFF4C1D95),
  );

  static const TextStyle _styleYellow = TextStyle(
    backgroundColor: Color(0x80FEF08A),
    decoration: TextDecoration.underline,
    decorationColor: NotebookPaperTokens.inkTermUnderline,
    fontWeight: FontWeight.w700,
    color: NotebookPaperTokens.inkTermUnderline,
  );

  static final Map<String, TextStyle> _styleByLower = _buildMap();
  static final RegExp _pattern = _buildRegex();

  static Map<String, TextStyle> _buildMap() {
    final map = <String, TextStyle>{};
    void addAll(List<String> terms, TextStyle style) {
      for (final t in terms) {
        map.putIfAbsent(t.toLowerCase(), () => style);
      }
    }

    // Blue: Class 12 Laws, Equations, Principles & Rules
    addAll([
      "Coulomb's law",
      "Gauss's law",
      "Kirchhoff's law",
      "Biot-Savart law",
      "Ampere's circuital law",
      "Faraday's law",
      "Lenz's law",
      "Snell's law",
      "Malus' law",
      "Brewster's law",
      "Huygens' principle",
      "de Broglie",
      "Raoult's law",
      "Henry's law",
      "Kohlrausch's law",
      "Faraday's laws",
      "Nernst equation",
      "Arrhenius equation",
      "Chargaff's rule",
      "Hardy-Weinberg",
      "electric dipole",
      "electric flux",
      "magnetic flux",
      "drift velocity",
      "self-induction",
      "mutual induction",
      "critical angle",
      "refractive index",
      "focal length",
      "binding energy",
      "half-life",
      "molar conductivity",
      "activation energy",
      "rate constant",
      "order of reaction",
      "molecularity",
      "osmotic pressure",
    ], _styleBlue);

    // Orange: Warnings, Disorders, Exceptions, Defects & Mistakes
    addAll([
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
      'allergy',
      'autoimmunity',
      'AIDS',
      'cancer',
      'metastasis',
      'withdrawal syndrome',
      'eutrophication',
      'biomagnification',
      'biodiversity loss',
      'extinction',
      'hypermetropia',
      'non-ideal solution',
      'azeotrope',
      'steric hindrance',
      'exception',
      'warning',
      'avoid',
      'deficiency',
      'inbreeding depression',
    ], _styleOrange);

    // Purple: Key Biomolecules, Reagents, Complexes & Catalysts
    addAll([
      'DNA',
      'RNA',
      'mRNA',
      'tRNA',
      'rRNA',
      'ATP',
      'NADPH',
      'DNA polymerase',
      'RNA polymerase',
      'helicase',
      'ligase',
      'DNA ligase',
      'primase',
      'histone',
      'nucleosome',
      'plasmid',
      'pBR322',
      'EcoRI',
      'Taq polymerase',
      'agarose',
      'ethidium bromide',
      'interferon',
      'immunoglobulin',
      'antibody',
      'antigen',
      'collagen',
      'ligand',
      'EDTA',
      'cisplatin',
      'Tollens reagent',
      'Fehling solution',
      'Lucas reagent',
      'Grignard reagent',
      'p-n junction',
      'Zener diode',
      'transistor',
    ], _stylePurple);

    // Pink: High-Yield Class 12 Concepts & Exam Keywords
    addAll([
      'double fertilisation',
      'triple fusion',
      'apomixis',
      'polyembryony',
      'spermatogenesis',
      'oogenesis',
      'menstrual cycle',
      'capacitation',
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
      'colligative properties',
      'SN1',
      'SN2',
      'Markovnikov',
      'Cannizzaro reaction',
      'aldol condensation',
      'Reimer-Tiemann',
      'Kolbe reaction',
      'Hoffmann bromamide',
      'total internal reflection',
      'photoelectric effect',
      'interference',
      'diffraction',
      'polarisation',
      'resonance',
      'impedance',
      'mass defect',
      'nuclear fission',
      'nuclear fusion',
    ], _stylePink);

    // Yellow: Core Definitions & Processes
    addAll([
      'pollination',
      'geitonogamy',
      'xenogamy',
      'autogamy',
      'gametogenesis',
      'fertilisation',
      'cleavage',
      'blastocyst',
      'gestation',
      'codominance',
      'incomplete dominance',
      'pleiotropy',
      'polygenic inheritance',
      'linkage',
      'recombination',
      'transcription unit',
      'splicing',
      'capping',
      'tailing',
      'wobble hypothesis',
      'homology',
      'analogy',
      'convergent evolution',
      'divergent evolution',
      'innate immunity',
      'acquired immunity',
      'active immunity',
      'passive immunity',
      'vaccination',
      'immunisation',
      'cloning',
      'transformation',
      'transfection',
      'succession',
      'decomposition',
      'mineralisation',
      'humification',
      'osmosis',
      'electrolysis',
      'galvanic cell',
      'salt bridge',
      'corrosion',
      'catalysis',
      'chelation',
      'isomerism',
      'enantiomer',
      'racemic mixture',
      'esterification',
      'superposition',
      'capacitance',
      'conductivity',
      'resistivity',
      'reactance',
      'rectification',
      'doping',
    ], _styleYellow);

    // Green: Structures, Organs, Hormones, Glands & Devices
    addAll([
      'anther',
      'tapetum',
      'pollen grain',
      'sporopollenin',
      'ovule',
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
      'restrictive endonuclease',
      'restriction enzyme',
      'ori',
      'selectable marker',
      'vector',
      'bacteriophage',
      'ti plasmid',
      'Agrobacterium',
      'Bacillus thuringiensis',
      'Bt cotton',
      'ADA',
      'solenoid',
      'toroid',
      'galvanometer',
      'cyclotron',
      'transformer',
      'AC generator',
      'convex lens',
      'concave mirror',
      'microscope',
      'telescope',
      'prism',
      'photodiode',
      'LED',
      'solar cell',
      'cathode',
      'anode',
      'electrode',
    ], _styleGreen);

    return map;
  }

  static RegExp _buildRegex() {
    final sorted = _styleByLower.keys.toList()
      ..sort((a, b) => b.length.compareTo(a.length));
    final joined = sorted.map((term) {
      final escaped = RegExp.escape(term).replaceAll("'", "['\u2019]");
      return r'\b' + escaped + r'\b';
    }).join('|');
    return RegExp('($joined)', caseSensitive: false);
  }

  /// Returns a [TextSpan] with 6-colour pastel marker highlighting and crisp
  /// ink underlines on matching Class 12 PCB scientific terms.
  static TextSpan annotate(
    String text, {
    required TextStyle baseStyle,
  }) {
    if (text.trim().isEmpty) {
      return TextSpan(text: text, style: baseStyle);
    }

    final spans = <InlineSpan>[];
    int cursor = 0;

    for (final match in _pattern.allMatches(text)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, match.start)));
      }
      final matched = match.group(0)!;
      final key = matched.toLowerCase().replaceAll('\u2019', "'");
      final highlight = _styleByLower[key];
      spans.add(
        TextSpan(
          text: matched,
          style: highlight,
        ),
      );
      cursor = match.end;
    }

    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor)));
    }

    return TextSpan(style: baseStyle, children: spans);
  }
}
