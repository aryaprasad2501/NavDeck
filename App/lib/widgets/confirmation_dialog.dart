import 'package:flutter/material.dart';
import '../theme/navdeck_theme.dart';

/// Reusable confirmation dialog component following the NavDeck design system.
/// Returns `true` only when the user explicitly taps Confirm; returns `false` on
/// Cancel or barrier dismissal so cancelled actions leave all data unchanged.
class NavDeckConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final String cancelLabel;
  final String confirmLabel;
  final bool isDestructive;

  const NavDeckConfirmationDialog({
    super.key,
    required this.title,
    required this.message,
    this.cancelLabel = 'Cancel',
    this.confirmLabel = 'Confirm',
    this.isDestructive = false,
  });

  static Future<bool> show(
    BuildContext context, {
    required String title,
    required String message,
    String cancelLabel = 'Cancel',
    String confirmLabel = 'Confirm',
    bool isDestructive = false,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => NavDeckConfirmationDialog(
        title: title,
        message: message,
        cancelLabel: cancelLabel,
        confirmLabel: confirmLabel,
        isDestructive: isDestructive,
      ),
    );
    return result == true;
  }

  /// Shows the standard confirmation dialog before marking a question Out of Syllabus.
  static Future<bool> showMarkOutOfSyllabus(BuildContext context) {
    return show(
      context,
      title: 'Remove from study library?',
      message:
          'This question may not belong to the current syllabus. It will be removed from normal practice and marked as out of syllabus. You can recover it from Recently Deleted if needed.',
      cancelLabel: 'Cancel',
      confirmLabel: 'Confirm',
    );
  }

  /// Shows the confirmation dialog before restoring an Out-of-Syllabus question
  /// back to the active study library.
  static Future<bool> showRestoreToLibrary(BuildContext context) {
    return show(
      context,
      title: 'Restore to study library?',
      message:
          'This question will be restored to its subject and chapter in your active study library with all previous progress and tags intact.',
      cancelLabel: 'Cancel',
      confirmLabel: 'Confirm',
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return AlertDialog(
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w800,
        ),
      ),
      content: Text(
        message,
        style: TextStyle(
          fontSize: 14,
          height: 1.45,
          color: isDark ? NavDeckColors.darkInkMuted : NavDeckColors.inkDark,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(cancelLabel),
        ),
        FilledButton(
          style: isDestructive
              ? FilledButton.styleFrom(backgroundColor: Colors.red.shade700)
              : null,
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    );
  }
}
