import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:convert';
import 'package:safe_allergy/l10n/app_localizations.dart';

class HomeHeader extends StatelessWidget {
  final VoidCallback onProfileTap;

  const HomeHeader({super.key, required this.onProfileTap});

  Widget _buildAvatarImage(String? photoUrl, String displayName) {
    if (photoUrl == null || photoUrl.isEmpty) {
      return Container(
        color: const Color(0xFFD4E7D6),
        alignment: Alignment.center,
        child: Text(
          displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF13EC5B),
          ),
        ),
      );
    }

    if (photoUrl.startsWith('data:image')) {
      try {
        final base64String = photoUrl.split(',').last;
        return Image.memory(
          base64Decode(base64String),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
        );
      } catch (e) {
        return const Icon(Icons.error);
      }
    }

    return Image.network(
      photoUrl,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;
    // Use displayName, falling back to the part before '@' in the email.
    final displayName = (user?.displayName?.isNotEmpty == true)
        ? user!.displayName!
        : (user?.email?.split('@').first ?? 'User');
    final photoUrl = user?.photoURL;

    return InkWell(
      onTap: onProfileTap,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: (user == null || user.isAnonymous)
                    ? null
                    : Border.all(color: const Color(0xFF13EC5B), width: 2),
              ),
              child: ClipOval(
                child: (user == null || user.isAnonymous)
                    ? Image.asset(
                        'assets/images/not_logged_in_icon.png',
                        fit: BoxFit.cover,
                      )
                    : StreamBuilder<DocumentSnapshot>(
                        stream: FirebaseFirestore.instance
                            .collection('users')
                            .doc(user.uid)
                            .snapshots(),
                        builder: (context, snapshot) {
                          final userData = snapshot.data?.data() as Map<String, dynamic>?;
                          final firestorePhotoUrl = userData?['photoUrl'] as String?;
                          return _buildAvatarImage(firestorePhotoUrl ?? photoUrl, displayName);
                        },
                      ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    (user == null || user.isAnonymous)
                        ? l10n.guestGreeting
                        : l10n.helloName(displayName),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
