/// Input validators.
library;

bool isValidEmail(String input) =>
    RegExp(r'^[\w.+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}$').hasMatch(input);

/// Returns the reasons a password is too weak. An empty list means it is fine.
List<String> passwordProblems(String input) => [
      if (input.length < 12) 'at least 12 characters',
      if (!RegExp(r'[A-Z]').hasMatch(input)) 'an uppercase letter',
      if (!RegExp(r'[a-z]').hasMatch(input)) 'a lowercase letter',
      if (!RegExp(r'\d').hasMatch(input)) 'a digit',
    ];

/// Validates an IBAN with the ISO 13616 mod-97 check.
bool isValidIban(String input) {
  final iban = input.replaceAll(' ', '').toUpperCase();
  if (!RegExp(r'^[A-Z]{2}\d{2}[A-Z0-9]{11,30}$').hasMatch(iban)) return false;
  final rearranged = iban.substring(4) + iban.substring(0, 4);
  var remainder = 0;
  for (final char in rearranged.split('')) {
    final code = char.codeUnitAt(0);
    final value = code >= 65 ? (code - 55).toString() : char;
    for (final digit in value.split('')) {
      remainder = (remainder * 10 + int.parse(digit)) % 97;
    }
  }
  return remainder == 1;
}

/// Accepts E.164 numbers such as +385911234567.
bool isValidPhone(String input) => RegExp(r'^\+[1-9]\d{6,14}$').hasMatch(input.replaceAll(' ', ''));
