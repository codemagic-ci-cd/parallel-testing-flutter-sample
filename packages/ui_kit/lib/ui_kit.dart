/// Small widgets.
library;

import 'package:flutter/material.dart';

class CountBadge extends StatelessWidget {
  const CountBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(8)),
      child: Text(count > 99 ? '99+' : '$count', style: const TextStyle(color: Colors.white)),
    );
  }
}

class PriceTag extends StatelessWidget {
  const PriceTag({super.key, required this.label, this.onSale = false});

  final String label;
  final bool onSale;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (onSale) const Icon(Icons.local_offer, key: Key('sale-icon')),
          Text(label),
        ],
      );
}

class StarRating extends StatelessWidget {
  const StarRating({super.key, required this.value, this.onChanged});

  final int value;
  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          5,
          (i) => IconButton(
            key: Key('star-$i'),
            icon: Icon(i < value ? Icons.star : Icons.star_border),
            onPressed: onChanged == null ? null : () => onChanged!(i + 1),
          ),
        ),
      );
}
