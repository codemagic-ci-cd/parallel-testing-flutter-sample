/// Integer-cent money arithmetic.
library;

class Money implements Comparable<Money> {
  const Money(this.cents, this.currency);

  factory Money.parse(String amount, String currency) {
    final negative = amount.startsWith('-');
    final parts = amount.replaceFirst('-', '').split('.');
    final whole = int.parse(parts[0]);
    final fraction = parts.length > 1 ? int.parse(parts[1].padRight(2, '0').substring(0, 2)) : 0;
    final cents = whole * 100 + fraction;
    return Money(negative ? -cents : cents, currency);
  }

  final int cents;
  final String currency;

  Money operator +(Money other) {
    _check(other);
    return Money(cents + other.cents, currency);
  }

  Money operator -(Money other) {
    _check(other);
    return Money(cents - other.cents, currency);
  }

  /// Multiplies by [factor], rounding half away from zero.
  Money times(num factor) => Money(roundHalfAwayFromZero(cents * factor), currency);

  /// Splits into [parts] amounts that differ by at most one cent.
  List<Money> allocate(int parts) {
    final base = cents ~/ parts;
    final remainder = cents % parts;
    return List.generate(parts, (i) => Money(base + (i < remainder ? 1 : 0), currency));
  }

  /// Applies a tax [rate] such as 0.25 and returns the gross amount.
  Money withTax(double rate) => this + times(rate);

  /// Converts with an exchange [rate] into [target].
  Money convert(double rate, String target) => Money(roundHalfAwayFromZero(cents * rate), target);

  void _check(Money other) {
    if (other.currency != currency) {
      throw ArgumentError('Currency mismatch: $currency and ${other.currency}');
    }
  }

  @override
  int compareTo(Money other) {
    _check(other);
    return cents.compareTo(other.cents);
  }

  @override
  bool operator ==(Object other) => other is Money && other.cents == cents && other.currency == currency;

  @override
  int get hashCode => Object.hash(cents, currency);

  @override
  String toString() {
    final sign = cents < 0 ? '-' : '';
    final abs = cents.abs();
    return '$sign${abs ~/ 100}.${(abs % 100).toString().padLeft(2, '0')} $currency';
  }
}

int roundHalfAwayFromZero(num value) => value < 0 ? -((-value) + 0.5).floor() : (value + 0.5).floor();
