import 'package:flutter/material.dart';

import '../../app/theme.dart';

/// Licenses screen (placeholder)
class LicensesScreen extends StatelessWidget {
  const LicensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Open Source Licenses'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _LicenseCard(
              name: 'just_audio',
              version: '0.9.40',
              license: 'MIT License',
            ),
            SizedBox(height: 12),
            _LicenseCard(
              name: 'flutter_riverpod',
              version: '2.4.9',
              license: 'MIT License',
            ),
            SizedBox(height: 12),
            _LicenseCard(
              name: 'go_router',
              version: '13.0.0',
              license: 'BSD-3-Clause',
            ),
            SizedBox(height: 12),
            _LicenseCard(
              name: 'font_awesome_flutter',
              version: '10.4.0',
              license: 'MIT License',
            ),
            SizedBox(height: 12),
            _LicenseCard(
              name: 'cupertino_icons',
              version: '1.0.6',
              license: 'MIT License',
            ),
            SizedBox(height: 32),
            Center(
              child: Text(
                'Full license texts available in the app bundle.',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Single license card
class _LicenseCard extends StatelessWidget {
  final String name;
  final String version;
  final String license;

  const _LicenseCard({
    required this.name,
    required this.version,
    required this.license,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'v$version',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              license,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
