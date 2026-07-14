import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_dimensions.dart';

/// The single card style used everywhere in the app (account rows, loan
/// summaries, profile sections...). Change the shadow / border / radius
/// here once to restyle every card in the app.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding = AppDimensions.cardPadding,
    this.margin = EdgeInsets.zero,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final decoration = BoxDecoration(
      color: colors.surface0,
      borderRadius: BorderRadius.circular(AppRadius.md),
      border: Border.all(color: colors.borderSubtle),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 2)),
      ],
    );

    if (onTap == null) {
      return Container(margin: margin, padding: padding, decoration: decoration, child: child);
    }

    return Container(
      margin: margin,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(AppRadius.md)),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Container(padding: padding, decoration: decoration, child: child),
        ),
      ),
    );
  }
}
