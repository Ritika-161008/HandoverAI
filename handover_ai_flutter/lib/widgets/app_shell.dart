// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../screens/create_handover_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/handover_report_screen.dart';
import '../screens/history_screen.dart';
import '../screens/tasks_screen.dart';
import '../state/handover_store.dart';
import '../theme/app_theme.dart';
import 'brand_mark.dart';

enum AppTab { dashboard, createHandover, tasks, history }

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.store});

  final HandoverStore store;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  AppTab _currentTab = AppTab.dashboard;
  String? _selectedReportId;
  AppTab _reportOriginTab = AppTab.dashboard;

  void _selectTab(AppTab tab) {
    setState(() {
      _currentTab = tab;
      _selectedReportId = null;
    });
  }

  void _openReport(String reportId, {required AppTab from}) {
    setState(() {
      _selectedReportId = reportId;
      _reportOriginTab = from;
    });
  }

  void _closeReport() {
    setState(() {
      _selectedReportId = null;
      _currentTab = _reportOriginTab;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) {
        final isDesktop =
            MediaQuery.sizeOf(context).width >= AppSpacing.desktopBreakpoint;
        final pendingCount = widget.store.pendingTasksCount;

        final content = _buildContent();

        if (isDesktop) {
          return Scaffold(
            backgroundColor: AppColors.warmIvory,
            body: Row(
              children: [
                _DesktopSidebar(
                  currentTab: _selectedReportId != null
                      ? _reportOriginTab
                      : _currentTab,
                  pendingTasksCount: pendingCount,
                  onSelectTab: _selectTab,
                ),
                Expanded(
                  child: SafeArea(
                    left: false,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      child: content,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.warmIvory,
          appBar: AppBar(
            backgroundColor: AppColors.softWhite,
            toolbarHeight: 62,
            titleSpacing: 20,
            shape: const Border(
              bottom: BorderSide(color: AppColors.warmBeige),
            ),
            title: const BrandMark(compact: true),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Center(
                  child: Text(
                    HandoverStore.restaurantName,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: SafeArea(
            top: false,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: content,
            ),
          ),
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.warmBeige)),
            ),
            child: NavigationBar(
              selectedIndex:
                  (_selectedReportId != null ? _reportOriginTab : _currentTab)
                      .index,
              onDestinationSelected: (index) =>
                  _selectTab(AppTab.values[index]),
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: 'Dashboard',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.add_circle_outline_rounded),
                  selectedIcon: Icon(Icons.add_circle_rounded),
                  label: 'Create',
                ),
                NavigationDestination(
                  icon: Badge(
                    isLabelVisible: pendingCount > 0,
                    backgroundColor: AppColors.burntTerracotta,
                    textColor: AppColors.softWhite,
                    label: Text('$pendingCount'),
                    child: const Icon(Icons.checklist_rounded),
                  ),
                  selectedIcon: Badge(
                    isLabelVisible: pendingCount > 0,
                    backgroundColor: AppColors.burntTerracotta,
                    textColor: AppColors.softWhite,
                    label: Text('$pendingCount'),
                    child: const Icon(Icons.checklist_rounded),
                  ),
                  label: 'Tasks',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.history_rounded),
                  selectedIcon: Icon(Icons.history_rounded),
                  label: 'History',
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent() {
    if (_selectedReportId != null) {
      final report = widget.store.reportById(_selectedReportId!);
      if (report != null) {
        return HandoverReportScreen(
          key: ValueKey('report-${report.id}'),
          store: widget.store,
          report: report,
          backLabel: _reportOriginTab == AppTab.history
              ? 'Back to History'
              : _reportOriginTab == AppTab.createHandover
              ? 'Back to Create Handover'
              : 'Back to Dashboard',
          onBack: _closeReport,
          onOpenTasks: () => _selectTab(AppTab.tasks),
        );
      }
    }

    return switch (_currentTab) {
      AppTab.dashboard => DashboardScreen(
        key: const ValueKey('tab-dashboard'),
        store: widget.store,
        onCreateHandover: () => _selectTab(AppTab.createHandover),
        onOpenReport: (id) => _openReport(id, from: AppTab.dashboard),
        onOpenTasks: () => _selectTab(AppTab.tasks),
        onOpenHistory: () => _selectTab(AppTab.history),
      ),
      AppTab.createHandover => CreateHandoverScreen(
        key: const ValueKey('tab-create'),
        store: widget.store,
        onReportCreated: (reportId) =>
            _openReport(reportId, from: AppTab.history),
      ),
      AppTab.tasks => TasksScreen(
        key: const ValueKey('tab-tasks'),
        store: widget.store,
      ),
      AppTab.history => HistoryScreen(
        key: const ValueKey('tab-history'),
        store: widget.store,
        onOpenReport: (id) => _openReport(id, from: AppTab.history),
        onCreateHandover: () => _selectTab(AppTab.createHandover),
      ),
    };
  }
}

/// Deep Espresso (#342820) desktop sidebar — anchors the 80% light / 20% dark
/// visual balance with Warm Ivory text and Burnt Terracotta active indicator.
class _DesktopSidebar extends StatelessWidget {
  const _DesktopSidebar({
    required this.currentTab,
    required this.pendingTasksCount,
    required this.onSelectTab,
  });

  final AppTab currentTab;
  final int pendingTasksCount;
  final ValueChanged<AppTab> onSelectTab;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: 252,
      color: AppColors.deepEspresso,
      child: SafeArea(
        right: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 28, 18, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 6),
                child: BrandMark(showSubtitle: true, onDark: true),
              ),
              const SizedBox(height: 16),
              Divider(
                color: AppColors.warmIvory.withValues(alpha: 0.12),
                height: 1,
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  'WORKSPACE',
                  style: textTheme.labelSmall?.copyWith(
                    letterSpacing: 1.0,
                    color: AppColors.warmIvory.withValues(alpha: 0.58),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              _SidebarNavItem(
                icon: Icons.home_outlined,
                selectedIcon: Icons.home_rounded,
                label: 'Dashboard',
                isSelected: currentTab == AppTab.dashboard,
                onTap: () => onSelectTab(AppTab.dashboard),
              ),
              const SizedBox(height: 4),
              _SidebarNavItem(
                icon: Icons.add_circle_outline_rounded,
                selectedIcon: Icons.add_circle_rounded,
                label: 'Create Handover',
                isSelected: currentTab == AppTab.createHandover,
                onTap: () => onSelectTab(AppTab.createHandover),
              ),
              const SizedBox(height: 4),
              _SidebarNavItem(
                icon: Icons.checklist_rounded,
                selectedIcon: Icons.checklist_rounded,
                label: 'Tasks',
                isSelected: currentTab == AppTab.tasks,
                badgeCount: pendingTasksCount,
                onTap: () => onSelectTab(AppTab.tasks),
              ),
              const SizedBox(height: 4),
              _SidebarNavItem(
                icon: Icons.history_rounded,
                selectedIcon: Icons.history_rounded,
                label: 'History',
                isSelected: currentTab == AppTab.history,
                onTap: () => onSelectTab(AppTab.history),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.softWhite.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(
                    color: AppColors.warmIvory.withValues(alpha: 0.12),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.mutedSage,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Local Preview',
                          style: textTheme.labelMedium?.copyWith(
                            color: AppColors.warmIvory,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Sample shift data stored in memory. Backend sync coming next.',
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        color: AppColors.warmIvory.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SidebarNavItem extends StatelessWidget {
  const _SidebarNavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.badgeCount = 0,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSpacing.radiusMd);

    return Material(
      color: isSelected
          ? AppColors.burntTerracotta.withValues(alpha: 0.20)
          : Colors.transparent,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        hoverColor: isSelected
            ? AppColors.burntTerracotta.withValues(alpha: 0.24)
            : AppColors.warmIvory.withValues(alpha: 0.08),
        splashColor: AppColors.burntTerracotta.withValues(alpha: 0.18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
          child: Row(
            children: [
              // Terracotta active vertical indicator pill
              AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: 3,
                height: isSelected ? 20 : 0,
                decoration: BoxDecoration(
                  color: AppColors.burntTerracotta,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                ),
              ),
              const SizedBox(width: 9),
              Icon(
                isSelected ? selectedIcon : icon,
                size: 20,
                color: isSelected
                    ? AppColors.dustyPeach
                    : AppColors.warmIvory.withValues(alpha: 0.72),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isSelected
                        ? AppColors.warmIvory
                        : AppColors.warmIvory.withValues(alpha: 0.84),
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
              if (badgeCount > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.burntTerracotta
                        : AppColors.softWhite.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  ),
                  child: Text(
                    '$badgeCount',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.softWhite,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
