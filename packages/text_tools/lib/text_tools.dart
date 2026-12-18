/// Small text helpers.
library;

String slugify(String input) => input
    .toLowerCase()
    .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
    .replaceAll(RegExp(r'^-+|-+$'), '');

String truncate(String input, int max, {String ellipsis = '…'}) {
  if (input.length <= max) return input;
  if (max <= ellipsis.length) return ellipsis.substring(0, max);
  return input.substring(0, max - ellipsis.length) + ellipsis;
}

int wordCount(String input) => RegExp(r"[\p{L}\p{N}']+", unicode: true).allMatches(input).length;

String toTitleCase(String input) => input
    .split(RegExp(r'\s+'))
    .where((w) => w.isNotEmpty)
    .map((w) => w[0].toUpperCase() + w.substring(1).toLowerCase())
    .join(' ');

String toSnakeCase(String input) => input
    .replaceAllMapped(RegExp(r'([a-z0-9])([A-Z])'), (m) => '${m[1]}_${m[2]}')
    .replaceAll(RegExp(r'[\s-]+'), '_')
    .toLowerCase();

/// Replaces `{name}` placeholders with values from [values].
String fillTemplate(String template, Map<String, Object> values) =>
    template.replaceAllMapped(RegExp(r'\{(\w+)\}'), (m) {
      final key = m[1]!;
      if (!values.containsKey(key)) throw ArgumentError('Missing value for {$key}');
      return '${values[key]}';
    });
