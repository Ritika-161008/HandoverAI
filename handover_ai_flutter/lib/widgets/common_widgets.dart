// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/handover_models.dart';
import '../theme/app_theme.dart';

/// Soft, bordered Soft White surface card used consistently across screens.
class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.onTap,
    this.backgroundColor,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppThemePalette.of(context);
    final radius = BorderRadius.circular(AppSpacing.radiusLg);

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? colors.surface,
        borderRadius: radius,
        border: Border.all(color: borderColor ?? palette.border),
        boxShadow: AppSpacing.softShadow,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: onTap == null
            ? Padding(padding: padding, child: child)
            : InkWell(
                onTap: onTap,
                borderRadius: radius,
                hoverColor: palette.hoverSurface,
                splashColor: palette.splashSurface,
                child: Padding(padding: padding, child: child),
              ),
      ),
    );
  }
}

/// Constrains page content width and applies responsive outer padding.
class ResponsivePageBody extends StatelessWidget {
  const ResponsivePageBody({
    super.key,
    required this.child,
    this.maxWidth = AppSpacing.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= AppSpacing.desktopBreakpoint;
    final horizontalPadding = isDesktop ? 40.0 : 20.0;
    final verticalPadding = isDesktop ? 36.0 : 20.0;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        verticalPadding,
        horizontalPadding,
        isDesktop ? 56 : 40,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: child,
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.action,
  });

  final String title;
  final String? subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: textTheme.headlineSmall),
              if (subtitle != null) ...[
                const SizedBox(height: 3),
                Text(
                  subtitle!,
                  style: textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (action != null) ...[
          const SizedBox(width: AppSpacing.md),
          action!,
        ],
      ],
    );
  }
}

class PillBadge extends StatelessWidget {
  const PillBadge({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    this.icon,
    this.dotColor,
  });

  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final IconData? icon;
  final Color? dotColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dotColor != null) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ] else if (icon != null) ...[
            Icon(icon, size: 13, color: foregroundColor),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: foregroundColor,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Priority indicator following official brand semantics:
/// - High: Dark Clay (#8E5039)
/// - Medium: Burnt Terracotta (#B8795B)
/// - Low: Muted Sage (#7D8B70)
class PriorityBadge extends StatelessWidget {
  const PriorityBadge({super.key, required this.priority});

  final TaskPriority priority;

  @override
  Widget build(BuildContext context) {
    final palette = AppThemePalette.of(context);
    final (bg, fg, dot) = switch (priority) {
      TaskPriority.high => (
        palette.priorityHighSurface,
        palette.priorityHighForeground,
        palette.priorityHighAccent,
      ),
      TaskPriority.medium => (
        palette.priorityMediumSurface,
        palette.priorityMediumForeground,
        palette.priorityMediumAccent,
      ),
      TaskPriority.low => (
        palette.priorityLowSurface,
        palette.priorityLowForeground,
        palette.priorityLowAccent,
      ),
    };

    return PillBadge(
      label: '${priority.label} priority',
      backgroundColor: bg,
      foregroundColor: fg,
      dotColor: dot,
    );
  }
}

/// Report status badge:
/// - Approved: Muted Sage accent on Soft Sage tint with Deep Olive text
/// - Draft: Warm Beige with Deep Espresso text
class ReportStatusBadge extends StatelessWidget {
  const ReportStatusBadge({super.key, required this.status});

  final ReportStatus status;

  @override
  Widget build(BuildContext context) {
    return switch (status) {
      ReportStatus.approved => PillBadge(
        label: 'Approved',
        icon: Icons.check_circle_outline_rounded,
        backgroundColor: AppThemePalette.of(context).sageTint,
        foregroundColor: AppThemePalette.of(context).statusCompletedForeground,
      ),
      ReportStatus.draft => PillBadge(
        label: 'Draft',
        icon: Icons.edit_note_rounded,
        backgroundColor: AppThemePalette.of(context).statusPendingSurface,
        foregroundColor: AppThemePalette.of(context).statusPendingForeground,
      ),
    };
  }
}

class CategoryBadge extends StatelessWidget {
  const CategoryBadge({super.key, required this.category});

  final TaskCategory category;

  @override
  Widget build(BuildContext context) {
    return PillBadge(
      label: category.label,
      backgroundColor: AppThemePalette.of(context).categorySurface,
      foregroundColor: Theme.of(context).colorScheme.onSurface,
    );
  }
}

/// Task status indicator:
/// - Pending: Warm Beige with Deep Espresso text
/// - In Progress: Dusty Peach tint with Deep Espresso text & Burnt Terracotta icon
/// - Completed: Soft Sage tint with Deep Olive text & Muted Sage accent
class TaskStatusBadge extends StatelessWidget {
  const TaskStatusBadge({super.key, required this.status});

  final TaskStatus status;

  @override
  Widget build(BuildContext context) {
    final palette = AppThemePalette.of(context);
    final (bg, fg, icon) = switch (status) {
      TaskStatus.pending => (
        palette.statusPendingSurface,
        palette.statusPendingForeground,
        Icons.radio_button_unchecked_rounded,
      ),
      TaskStatus.inProgress => (
        palette.terracottaTint,
        palette.statusInProgressForeground,
        Icons.timelapse_rounded,
      ),
      TaskStatus.completed => (
        palette.sageTint,
        palette.statusCompletedForeground,
        Icons.check_circle_outline_rounded,
      ),
    };

    return PillBadge(
      label: status.label,
      icon: icon,
      backgroundColor: bg,
      foregroundColor: fg,
    );
  }
}

/// Quiet, honest banner explaining local sample state (no fake persistence/AI).
class PreviewNoticeBanner extends StatelessWidget {
  const PreviewNoticeBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final palette = AppThemePalette.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: palette.infoSurface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: palette.infoBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(
              Icons.info_outline_rounded,
              size: 16,
              color: colors.secondary,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onSurface,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyStateCard extends StatelessWidget {
  const EmptyStateCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.action,
  });

  final IconData icon;
  final String title;
  final String description;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final palette = AppThemePalette.of(context);

    return SurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: palette.emptyIconSurface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
              child: Icon(icon, color: palette.emptyIconForeground, size: 22),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              title,
              style: textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Text(
                description,
                style: textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ),
            if (action != null) ...[
              const SizedBox(height: AppSpacing.lg),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}
