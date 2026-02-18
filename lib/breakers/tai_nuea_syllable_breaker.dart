const String _engChar = "a-zA-Z0-9";

// "!-/:-@[-`{-~\s"
const String _otherChar = "\u1040-\u1049\u104a\u104b!-/:-@\\[-`\\{-~\\s";

String syllableBreak(String input) {
  String result = input;

  // Opening brackets → break after
  result = result.replaceAllMapped(
    RegExp(r"([\u0028\u005b\u007b\u003c])"),
    (m) => "${m[1]} ",
  );

  // Closing / punctuation → break before
  result = result.replaceAllMapped(
    RegExp(
      r"([\u104b\u104a\u002e\u002c\u0029\u005d\u007d\u003e\u003f\u0021\u003a\u003b\u0022\u0027\u002a\u005e])",
    ),
    (m) => " ${m[1]}",
  );

  bool con;
  int times = 0;
  List<String> arrs;

  do {
    result = _tm3WordBreaks(result);
    result = _checkWordBreak(result);
    result = _tm2WordBreaks(result);
    result = _checkWordBreak(result);

    arrs = result.split(" ");
    con = _continueConverting(arrs);
    times++;
  } while (con && times < 100);

  // Cleanup spacing around punctuation
  result = result.replaceAllMapped(
    RegExp(
      r"( )([\u104b\u104a\u002e\u002c\u0029\u005d\u007d\u003e\u003f\u0021\u003a\u003b\u0022\u0027\u002a\u005e])",
    ),
    (m) => m[2]!,
  );

  result = result.replaceAllMapped(
    RegExp(r"([\u0028\u005b\u007b\u003c])( )"),
    (m) => m[1]!,
  );

  // Break after tone marks / English / symbols
  result = result.replaceAllMapped(
    RegExp("([$_engChar$_otherChar])"),
    (m) => " ${m[1]} ",
  );

  // Normalize spaces
  result = result.replaceAll(RegExp(r"( )+"), " ");
  result = "${result.trim()} ";

  return result.trim();
}

List<String> syllableBreakAsList(String input) {
  return syllableBreak(input).split(" ");
}

// --------------------------------------------------------------------------

bool _continueConverting(List<String> tests) {
  for (final str in tests) {
    if (str.isEmpty) continue;

    final code = str.codeUnitAt(0);

    if (code >= 6480 && code <= 6509) {
      if (str.length == 4) {
        int consonantCount = 0;
        int vowelCount = 0;

        for (final c in str.codeUnits) {
          if (c >= 6480 && c <= 6498) consonantCount++;
          if (c >= 6499 && c <= 6508) vowelCount++;
        }

        if (consonantCount >= 3 || vowelCount >= 2) {
          return true;
        }
      }

      if (str.length > 4) {
        return true;
      }
    }
  }
  return false;
}

// --------------------------------------------------------------------------

String _checkWordBreak(String input) {
  String output = input;

  output = output.replaceAllMapped(
    RegExp(
      r"( )([\u02ca\u1974\u02c7\u1971\u02cb\u1972\u00a8\u1970\u02d9\u1973])",
    ),
    (m) => m[2]!,
  );

  output = output.replaceAllMapped(
    RegExp(
      r"( )([\u1963\u1964\u1965\u1966\u1969\u1967\u1968\u196a\u196b\u196c])",
    ),
    (m) => m[2]!,
  );

  output = output.replaceAllMapped(
    RegExp(
      r"( )([\u1950-\u1962\u196d])([\u02ca\u1974\u02c7\u1971\u02cb\u1972\u00a8\u1970\u02d9\u1973])",
    ),
    (m) => "${m[2]}${m[3]}",
  );

  output = output.replaceAllMapped(
    RegExp(
      r"( )([\u1950-\u1962\u196d])([\u1950-\u1962\u196d])([\u1963\u1964\u1965\u1966\u1969\u1967\u1968\u196a\u196b])",
    ),
    (m) => "${m[2]}${m[3]}${m[4]}",
  );

  output = output.replaceAllMapped(
    RegExp(r"( |\n)([\u1950-\u1962\u196d])( |\n)"),
    (m) => "${m[2]}${m[3]}",
  );

  output = output.replaceAllMapped(
    RegExp(
      r"( )([\u1950-\u1962\u196d])([\u1950-\u1962\u196d])([\u1950-\u1962\u196d])",
    ),
    (m) => "${m[2]} ${m[3]}${m[4]}",
  );

  output = output.replaceAllMapped(
    RegExp(
      r"( )([\u1950-\u1962\u196d])([\u1950-\u1962\u196d])([\u1963\u1964\u1965\u1966\u1969\u1967\u1968\u196a\u196b\u196c])( )",
    ),
    (m) => "${m[2]} ${m[3]}${m[4]}",
  );

  output = output.replaceAll(RegExp(r" +"), " ");
  return output;
}

// --------------------------------------------------------------------------

String _tm3WordBreaks(String input) {
  return input.replaceAllMapped(
    RegExp(
      r"([\u1950-\u1962\u196d])([\u1963\u1964\u1965\u1966\u1969\u1967\u1968\u196a\u196b])([\u1950\u1952\u196d\u1956\u1962\u1959\u195b\u195d])",
    ),
    (m) => "${m[1]}${m[2]}${m[3]} ",
  );
}

// --------------------------------------------------------------------------

String _tm2WordBreaks(String input) {
  String output = input.replaceAll("null", "");

  output = output.replaceAllMapped(
    RegExp(r"([\u02ca\u1974\u02c7\u1971\u02cb\u1972\u00a8\u1970\u02d9\u1973])"),
    (m) => "${m[1]} ",
  );

  output = output.replaceAllMapped(
    RegExp(
      r"(\u196c)([^\u02ca\u1974\u02c7\u1971\u02cb\u1972\u00a8\u1970\u02d9\u1973])",
    ),
    (m) => "${m[1]} ${m[2]}",
  );

  output = output.replaceAllMapped(
    RegExp(
      r"([\u1950-\u1962\u196d])([\u1963\u1964\u1965\u1966\u1969\u1967\u1968\u196a\u196b])([^\u02ca\u1974\u02c7\u1971\u02cb\u1972\u00a8\u1970\u02d9\u1973])",
    ),
    (m) => "${m[1]}${m[2]} ${m[3]}",
  );

  output = output.replaceAllMapped(
    RegExp(
      r"([\u1950-\u1962\u196d])([\u1950\u1952\u196d\u1956\u1959\u195b\u195d\u1962])",
    ),
    (m) => "${m[1]}${m[2]} ",
  );

  return output;
}
