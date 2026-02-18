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

    // Step 1: Handle consonant + tone combinations
    output = output.replaceAllMapped(
        RegExp(r"([\u1950-\u195f\u196d\u1962])([\u196b\u196a])([\u1971\u1972\u1970\u1973\u1974\u0020])"),
            (m) => "${m[1]}${m[2]}\u195d${m[3]}");

    // Yak Khint handling
    output = output.replaceAllMapped(
        RegExp(r"([\u1950-\u195f\u196d\u1962])([\u1969\u1965\u1966\u1964\u196a\u196b\u1963\u1967\u1968])?([\u1950-\u195f\u196d\u1962])([\u0020\n\u104a\u104b])"),
            (m) => "${m[1]}${m[2] ?? ''}${m[3]}\u103a\u108a${m[4]}");

    output = output.replaceAllMapped(
        RegExp(r"([\u1968\u1967\u196c\u1963\u1965\u1966\u1964\u1969])([\u0020\n\u104a\u104b])"),
            (m) => "${m[1]}\u108a${m[2]}");

    // Kai khin
    output = output.replaceAllMapped(
        RegExp(r"([\u1950-\u195f\u196d\u1962])([\u1963\u1969])?(\u196d)"),
            (m) => "${m[1]}${m[2] ?? ''}\u1086");

    output = output.replaceAll(RegExp(r"(\u1086)(\u103a)(\u108a)"), r"$1$3");

    // Arr pot & arr yao
    output = output.replaceAllMapped(
        RegExp(r"(\u1963)([\u1970-\u1974\u00a8\u02c7\u02cb\u02d9\u02ca\u108a])"),
            (m) => "\u1083${m[2]}");
    output = output.replaceAll("\u1963", "\u1062");

    // Hoi (or) asai aryao
    output = output.replaceAllMapped(
        RegExp(r"(\u1969)([\u1970-\u1974\u00a8\u02c7\u02cb\u02d9\u02ca\u108a])"),
            (m) => "\u1031\u1083${m[2]}");

    // ဢေ
    output = output.replaceAllMapped(
        RegExp(r"(\u1965)([\u1970-\u1974\u00a8\u02c7\u02cb\u02d9\u02ca\u108a])"),
            (m) => "\u1031${m[2]}");

    output = output.replaceAll("\u1965", "\u1035"); // ဢဵ

    // ဢႄ
    output = output.replaceAllMapped(
        RegExp(r"(\u1966)([\u1970-\u1974\u00a8\u02c7\u02cb\u02d9\u02ca\u108a])"),
            (m) => "\u1084${m[2]}");
    output = output.replaceAll("\u1966", "\u1085"); // ဢႅ

    // ဢီ
    output = output.replaceAllMapped(
        RegExp(r"(\u1964)([\u1970-\u1974\u00a8\u02c7\u02cb\u02d9\u02ca\u108a])"),
            (m) => "\u102e${m[2]}");
    output = output.replaceAll("\u1964", "\u102d"); // ဢိ

    // Tone markers
    output = output.replaceAllMapped(
        RegExp(r"([\u1950-\u195f\u196d\u1962])([\u1971\u02c7])"),
            (m) => "${m[1]}\u103a\u1087");
    output = output.replaceAllMapped(
        RegExp(r"([\u1950-\u195f\u196d\u1962])([\u1972\u02cb])"),
            (m) => "${m[1]}\u103a\u1088");
    output = output.replaceAllMapped(
        RegExp(r"([\u1950-\u195f\u196d\u1962])([\u1970\u00a8])"),
            (m) => "${m[1]}\u103a\u1038");
    output = output.replaceAllMapped(
        RegExp(r"([\u1950-\u195f\u196d\u1962])([\u1973\u02d9])"),
            (m) => "${m[1]}\u103a\u1089");
    output = output.replaceAllMapped(
        RegExp(r"([\u1950-\u195f\u196d\u1962])([\u1974\u02ca])"),
            (m) => "${m[1]}\u103a\u5000");

    // Individual tone replacements
    output = output.replaceAll(RegExp(r"([\u1971\u02c7])"), "\u1087");
    output = output.replaceAll(RegExp(r"([\u1972\u02cb])"), "\u1088");
    output = output.replaceAll(RegExp(r"([\u1970\u00a8])"), "\u1038");
    output = output.replaceAll(RegExp(r"([\u1973\u02d9])"), "\u1089");
    output = output.replaceAll(RegExp(r"([\u1974\u02ca])"), "\u5000");

    // Tai lone consonants
    output = output.replaceAll("\u1950", "\u1075");
    output = output.replaceAll("\u1951", "\u1076");
    output = output.replaceAll("\u1952", "\u1004");
    output = output.replaceAll("\u1953", "\u1078");
    output = output.replaceAll("\u1954", "\u101e");
    output = output.replaceAll("\u1961", "\u101e\u103b");
    output = output.replaceAll("\u1960", "\u1076\u103b");
    output = output.replaceAll("\u196d", "\u107a");
    output = output.replaceAll("\u1956", "\u1010");
    output = output.replaceAll("\u1957", "\u1011");
    output = output.replaceAll("\u1962", "\u107c");
    output = output.replaceAll("\u1959", "\u1015");
    output = output.replaceAll("\u195a", "\u107d");
    output = output.replaceAll("\u195c", "\u107e");
    output = output.replaceAll("\u195b", "\u1019");
    output = output.replaceAll("\u1955", "\u101a");
    output = output.replaceAll("\u1958", "\u101c");
    output = output.replaceAll("\u195d", "\u101d");
    output = output.replaceAll("\u195e", "\u1081");
    output = output.replaceAll("\u195f", "\u1022");

    // Vowels / tones
    output = output.replaceAll("\u1967", "\u102f");
    output = output.replaceAll("\u1968", "\u1030");
    output = output.replaceAll("\u1969", "\u103d");

    // Kang king & others
    output = output.replaceAll("\u196c", "\u1082\u103a");
    output = output.replaceAll("\u196a", "\u102d\u102f");
    output = output.replaceAll("\u196b", "\u102d\u1030");

    // Yak khin fix
    output = output.replaceAllMapped(
        RegExp(r"([\u1087\u1088\u1038\u1089\u1037\u108a\u5000])(\u108a)"),
            (m) => "${m[1]}");

    // Fix 1: arr pot with vowels
    output = output.replaceAllMapped(
        RegExp(r"([\u1075-\u1081\u1004\u101e\u1010\u1011\u1015\u1019\u101a\u101b\u101c\u101d\u1022])(\u102f)([\u1087\u1088\u1038\u1089\u1037\u108a\u5000])"),
            (m) => "${m[1]}\u1030${m[3]}");

    // Remove temp & zero-width spaces
    output = output.replaceAll("\u5000", "");
    output = output.replaceAll("\u200b", "");

    return output;
  }

}
