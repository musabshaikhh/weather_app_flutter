import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class NeomorphicCard extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final bool isInset;
  final VoidCallback? onTap;

  const NeomorphicCard({
    super.key,
    required this.child,
    this.borderRadius = 16,
    this.padding,
    this.isInset = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final deco = isInset
        ? AppTheme.neomorphicInset(radius: borderRadius)
        : AppTheme.neomorphicRaised(radius: borderRadius);
    final content = Container(
      decoration: deco,
      padding: padding,
      child: child,
    );
    return onTap != null
        ? GestureDetector(onTap: onTap, child: content)
        : content;
  }
}
