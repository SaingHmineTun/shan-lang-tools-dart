import 'package:shan_lang_tools_dart/breakers/tai_nuea_syllable_breaker.dart';

class TaiNueaConverter {

  // =========================================================
  // SHN → TDD
  // =========================================================

  static String shn2tdd(String input) {
    String output = input;

    // -----------------------------
    // Consonants
    // -----------------------------
    output = output
        .replaceAll("\u1075\u103b", "\u1953")
        .replaceAll("\u1075", "\u1950")
        .replaceAll("\u1076\u103b", "\u1960")
        .replaceAll("\u1076", "\u1951")
        .replaceAll("\u1004", "\u1952")
        .replaceAll("\u1078", "\u1953")
        .replaceAll("\u101e\u103b", "\u1961")
        .replaceAll("\u101e\u103c\u1083\u1087",
        "\u1954\u1963\u1971\u1958\u1963\u1971")
        .replaceAll("\u101e", "\u1954")
        .replaceAll("\u107a", "\u196d")
        .replaceAll("\u1010\u103c\u1083\u1038",
        "\u1956\u1963\u1970\u1958\u1963\u1970")
        .replaceAll("\u1010", "\u1956")
        .replaceAll("\u1011", "\u1957")
        .replaceAll("\u107c", "\u1962")
        .replaceAll("\u1015", "\u1959")
        .replaceAll("\u107d\u103c\u1083\u1038",
        "\u195a\u1963\u1970\u1958\u1963\u1970")
        .replaceAll("\u107d", "\u195a")
        .replaceAll("\u107e", "\u195c")
        .replaceAll("\u1019", "\u195b")
        .replaceAll("\u101a", "\u1955")
        .replaceAll("\u101c", "\u1958")
        .replaceAll("\u101d", "\u195d")
        .replaceAll("\u1081", "\u195e")
        .replaceAll("\u1022", "\u195f");

    // -----------------------------
    // Vowels
    // -----------------------------
    output = output
        .replaceAll("\u1031\u1083", "\u1969\u1974")
        .replaceAll("\u1031", "\u1965\u1974")
        .replaceAll("\u1035", "\u1965\u1974")
        .replaceAll("\u1084", "\u1966\u1974")
        .replaceAll("\u1085", "\u1966\u1974")
        .replaceAll("\u102d\u102f", "\u196a")
        .replaceAll("\u102d\u1030", "\u196b")
        .replaceAll("\u102f", "\u1967")
        .replaceAll("\u1030", "\u1968\u1974")
        .replaceAll("\u103d", "\u1969")
        .replaceAll("\u1086", "\u196d\u1974")
        .replaceAll("\u102e", "\u1964\u1974")
        .replaceAll("\u102d", "\u1964");

    // -----------------------------
    // Tone marks & helpers
    // -----------------------------
    output = output
        .replaceAll("\u1082\u103a", "\u196c\u1974")
        .replaceAll("\u103a", "\u1974")
        .replaceAll("\u1087", "\u1971")
        .replaceAll("\u1088", "\u1972")
        .replaceAll("\u1038", "\u1970")
        .replaceAll("\u1089", "\u1973")
        .replaceAll("\u1037", "\u1973")
        .replaceAll("\u1082", "")
        .replaceAll("\u108a", "\u5000")
        .replaceAll("\u1083", "\u1963\u1974")
        .replaceAll("\u1062", "\u1963");

    // -----------------------------
    // GROUP-BASED FIXES (IMPORTANT)
    // -----------------------------

    // (1974)(C)(1974) → C + 1974
    output = output.replaceAllMapped(
      RegExp(r"(\u1974)([\u1950-\u195f\u196d\u1962])(\u1974)"),
          (m) => "${m[2]}${m[3]}",
    );

    // (1974)(tone) → tone
    output = output.replaceAllMapped(
      RegExp(r"(\u1974)([\u1971\u1972\u1970\u1973])"),
          (m) => m[2]!,
    );

    // Fixed 1
    output = output.replaceAllMapped(
      RegExp(
          r"([\u1950-\u195f\u196d\u1962])(\u1968)([\u1971\u1972\u1970\u1973\u1974\u5000])"),
          (m) => "${m[1]}\u1967${m[3]}",
    );

    output = output.replaceAllMapped(
      RegExp(
          r"([\u1950-\u195f\u196d\u1962])([\u196b\u196a])(\u195d)"),
          (m) => "${m[1]}${m[2]}",
    );

    // Remove temp yak-khunt marker
    output = output.replaceAllMapped(
      RegExp(r"(\u1974)(\u5000)"),
          (m) => "",
    );

    return output;
  }


  // =========================================================
  // TDD → SHN
  // =========================================================

  static String tdd2shn(String input) {
    String output = input;

    output = _beforeConvert(output);
    output = syllableBreak(output);
    output = _tdd2shnRaw(output);
    output = _afterConvert(output);
    output = _additionalFix(output);

    return output;
  }

  // =========================================================

  static String _beforeConvert(String input) {
    return input.replaceAll("\u0020", "\u1500");
  }

  static String _afterConvert(String input) {
    return input
        .replaceAll("\u0020", "")
        .replaceAll("\u1500", "\u0020");
  }

  // =========================================================
  // Additional Fix
  // =========================================================

  static String _additionalFix(String input) {
    String output = input;

    output = output.replaceAllMapped(
        RegExp(r"(\u107d\u1083\u1038)(\u0020)?(\u101c\u1083\u1038)"),
            (m) => "\u107d\u103c\u1083\u1038");

    output = output.replaceAllMapped(
        RegExp(r"(\u1010\u1083\u1038)(\u0020)?(\u101c\u1083\u1038)"),
            (m) => "\u1010\u103c\u1083\u1038");

    output = output.replaceAllMapped(
        RegExp(r"(\u101e\u1083\u1087)(\u0020)?(\u101c\u1083\u1087)"),
            (m) => "\u101e\u103c\u1083\u1087");

    return output;
  }

  // =========================================================
  // RAW reverse converter
  // =========================================================
  static String _tdd2shnRaw(String input) {
    String output = input;

    // Step 1: Handle special sequences
    output = output.replaceAllMapped(
        RegExp(r"([\u1950-\u195f\u196d\u1962])([\u196b\u196a])([\u1971\u1972\u1970\u1973\u1974\u0020])"),
            (m) => "${m[1]}${m[2] ?? ''}\u108a${m[3]}");

    output = output.replaceAllMapped(
        RegExp(r"([\u1950-\u195f\u196d\u1962])([\u1969\u1965\u1966\u1964\u196a\u196b\u1963\u1967\u1968])?([\u1950-\u195f\u196d\u1962])([\u0020\n\u104a\u104b])"),
            (m) => "${m[1]}${m[2] ?? ''}${m[3]}\u103a\u108a${m[4]}");

    output = output.replaceAllMapped(
        RegExp(r"([\u1968\u1967\u196c\u1963\u1965\u1966\u1964\u1969])([\u0020\n\u104a\u104b])"),
            (m) => "${m[1]}\u108a${m[2]}");

    // Step 2: Resolve yak-khin before final consonant mapping
    output = output
        .replaceAll("\u195d\u102d", "\u102d")
        .replaceAll("\u195d\u102d\u102f", "\u102d\u102f")
        .replaceAll("\u195d\u1030", "\u1030")
        .replaceAll("\u195d", "");

    // Step 3: Final consonant + tone restoration
    output = output
        .replaceAll("\u1950", "\u1075")
        .replaceAll("\u1951", "\u1076")
        .replaceAll("\u1952", "\u1004")
        .replaceAll("\u1953", "\u1078")
        .replaceAll("\u1954", "\u101e")
        .replaceAll("\u196d", "\u107a")
        .replaceAll("\u1956", "\u1010")
        .replaceAll("\u1957", "\u1011")
        .replaceAll("\u1962", "\u107c")
        .replaceAll("\u1959", "\u1015")
        .replaceAll("\u195a", "\u107d")
        .replaceAll("\u195c", "\u107e")
        .replaceAll("\u195b", "\u1019")
        .replaceAll("\u1955", "\u101a")
        .replaceAll("\u1958", "\u101c")
        .replaceAll("\u195e", "\u1081")
        .replaceAll("\u195f", "\u1022")
        .replaceAll("\u5000", "")
        .replaceAll("\u200b", "");

    return output;
  }

}
