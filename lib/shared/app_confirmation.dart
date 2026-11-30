import 'package:flutter/material.dart';

import '../core/theme.dart';
import 'widgets.dart' show DialogActionRow, SurfaceCard;

Future<bool> showAppConfirmation(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  required IconData icon,
  bool destructive = false,
}) async =>
    await showAppConfirmationDialog<bool>(
      context,
      title: title,
      message: message,
      icon: icon,
      destructive: destructive,
      primaryLabel: confirmLabel,
      primaryResult: true,
    ) ==
    true;

Future<T?> showAppConfirmationDialog<T>(
  BuildContext context, {
  required String title,
  required String message,
  required IconData icon,
  required String primaryLabel,
  required T primaryResult,
  ({String label, T result})? middleAction,
  bool destructive = false,
}) {
  final accent = destructive ? red : green;
  return showDialog<T>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: .16),
    builder: (context) => Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.all(16),
      constraints: const BoxConstraints(maxWidth: 420),
      child: SurfaceCard(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: .1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: accent, size: 18),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Semantics(
                      namesRoute: true,
                      child: Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                message,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: context.appColors.ink),
              ),
              const SizedBox(height: 12),
              Divider(height: 1, color: context.appColors.line),
              const SizedBox(height: 12),
              DialogActionRow(
                primaryLabel: Text(primaryLabel, textAlign: TextAlign.center),
                onPrimary: () => Navigator.pop(context, primaryResult),
                onSecondary: () => Navigator.pop(context),
                middleAction: middleAction == null
                    ? null
                    : (
                        label: middleAction.label,
                        onPressed: () =>
                            Navigator.pop(context, middleAction.result),
                      ),
                destructive: destructive,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
