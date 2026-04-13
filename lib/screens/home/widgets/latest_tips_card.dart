import 'package:flutter/material.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';

class LatestTipsCard extends StatelessWidget {
  const LatestTipsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.latestTips,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuBYUFsB3Yk1GvSJHyfjXjCudPJYN2PPvQ1ACMA8XP0TwvJw0OtBIFoB-c8k9pCxoEA9fn7bxhW4dOS7VOykQ_SYQdZkIRZFG8jxUubJSMINCQGH2IMt4ULInGrPuLA0TTjBQSxb4UdDyM2dKwO8DODqENtMzkoDDKF_pYbwMPBpmXrLjGbcxbE4SwTUJNvBIvuXo1teejzyAP9SRD7KEpjlNh3eCNlgcPW5z20dA30cKNGTWiIElJ6F-81crzLbSh_4w9MVyiAdY1Q',
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'EDUCATION',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5,
                          color: Color(0xFF10C44B),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Avoiding Cross-Contamination at Home',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Learn the best practices for organizing your kitchen to prevent accidental exposure...',
                        style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Text(
                            'Read Article',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.arrow_forward, size: 16),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
