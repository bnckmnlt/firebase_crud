import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String buttonLabel;
  final Widget? icon;
  final String? variant;
  final double? size;

  const AppButton({
    super.key,
    required this.onPressed,
    required this.buttonLabel,
    this.icon,
    this.variant,
    this.size = 40.0,
  });

  @override
  Widget build(BuildContext context) {
    final ButtonStyle style;

    switch (variant) {
      case 'outline':
        style = ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          elevation: 0,
          minimumSize: Size.fromHeight(size ?? 40.0),
          backgroundColor: Theme.of(context).colorScheme.surface,
          foregroundColor: Theme.of(context).colorScheme.onSurface,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              color: Theme.of(context).colorScheme.outline,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          splashFactory: InkRipple.splashFactory,
        );
        break;
      case 'secondary':
        style = ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          elevation: 0,
          minimumSize: Size.fromHeight(size ?? 40.0),
          backgroundColor:
              Theme.of(context).colorScheme.secondary.withOpacity(0.8),
          foregroundColor: Theme.of(context).colorScheme.onSecondary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          splashFactory: InkRipple.splashFactory,
        );
        break;
      case 'destructive':
        style = ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          elevation: 0,
          minimumSize: Size.fromHeight(size ?? 40.0),
          backgroundColor: Theme.of(context).colorScheme.error,
          foregroundColor: Theme.of(context).colorScheme.onError,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          splashFactory: InkRipple.splashFactory,
        );
        break;
      case 'primary':
      default:
        style = ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          elevation: 1,
          minimumSize: Size.fromHeight(size ?? 40.0),
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          splashFactory: InkRipple.splashFactory,
        );
    }

    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: icon ?? Container(),
      label: Text(
        buttonLabel,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.4,
        ),
      ),
      style: style,
    );
  }
}
