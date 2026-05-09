import 'package:flutter/material.dart';

class ProductDetailCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color labelColor;
  final IconData? icon;

  const ProductDetailCard({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    required this.labelColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final displayValue = value.isNotEmpty ? value : label;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, color: labelColor, size: 18),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              displayValue,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: labelColor,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
