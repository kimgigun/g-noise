import 'package:flutter/material.dart';

import '../../../app/theme.dart';

/// Bottom sheet for timer selection
class TimerSheet extends StatelessWidget {
  final int? currentTimer;
  final void Function(int?) onTimerSelected;

  const TimerSheet({
    super.key,
    required this.currentTimer,
    required this.onTimerSelected,
  });

  static const List<int?> timerOptions = [null, 15, 30, 45, 60, 90];

  static void show(
    BuildContext context, {
    required int? currentTimer,
    required void Function(int?) onTimerSelected,
  }) {
    showModalBottomSheet(
      context: context,
      builder: (context) => TimerSheet(
        currentTimer: currentTimer,
        onTimerSelected: (value) {
          onTimerSelected(value);
          Navigator.of(context).pop();
        },
      ),
    );
  }

  String _getTimerLabel(int? minutes) {
    if (minutes == null) return 'OFF';
    return '$minutes min';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.timer_rounded,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 12),
                const Text(
                  'Sleep Timer',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Automatically stop playback after',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: timerOptions.map((minutes) {
                final isSelected = currentTimer == minutes;
                return _TimerOptionChip(
                  label: _getTimerLabel(minutes),
                  isSelected: isSelected,
                  onTap: () => onTimerSelected(minutes),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _TimerOptionChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _TimerOptionChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.primary : AppColors.surfaceLight,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
