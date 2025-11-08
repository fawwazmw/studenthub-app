import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/widgets/app_error.dart';
import '../../../../shared/widgets/app_loading.dart';
import '../providers/state/dashboard_notifier.dart';
import '../providers/state/dashboard_state.dart';

@RoutePage()
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(dashboardNotifierProvider.notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(dashboardNotifierProvider);
    final notifier = ref.read(dashboardNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => notifier.load(),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => notifier.load(),
        child: _buildBody(context, state),
      ),
    );
  }

  Widget _buildBody(BuildContext context, DashboardState state) {
    if (state.isLoading) {
      return const Center(child: AppLoading(message: 'Loading dashboard...'));
    }

    if (state.error != null) {
      return Center(child: AppError(message: state.error!));
    }

    if (state.data == null) {
      return const Center(child: Text('No data available'));
    }

    final data = state.data!;
    final user = data['user'] as Map<String, dynamic>?;
    final stats = user;
    final tasks = data['tasks'] as Map<String, dynamic>?;
    final quickStats = data['quickStats'] as Map<String, dynamic>?;
    final recentNotes = data['recentNotes'] as List<dynamic>? ?? [];
    final upcomingTasks = (tasks?['upcoming'] as List<dynamic>? ?? []);

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (user != null) ...[
            Text(
              'Welcome, ${user['name']}!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Here\'s your progress overview',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
            ),
            const SizedBox(height: 24),
          ],
          if (stats != null) ...[
            _buildStatsSection(context, stats),
            const SizedBox(height: 24),
          ],
          if (quickStats != null) ...[
            _buildQuickStatsSection(context, quickStats),
            const SizedBox(height: 24),
          ],
          if (tasks != null) ...[
            _buildProgressSection(context, tasks),
            const SizedBox(height: 24),
          ],
          if (upcomingTasks.isNotEmpty) ...[
            Text(
              'Upcoming Tasks',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            ...upcomingTasks.take(5).map((task) => _buildTaskItem(context, task as Map<String, dynamic>)),
            const SizedBox(height: 24),
          ],
          if (recentNotes.isNotEmpty) ...[
            Text(
              'Recent Notes',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            ...recentNotes.take(5).map((note) => _buildNoteItem(context, note as Map<String, dynamic>)),
          ],
        ],
      ),
    );
  }

  Widget _buildStatsSection(BuildContext context, Map<String, dynamic> stats) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            context,
            'Total Points',
            stats['totalPoints']?.toString() ?? '0',
            Icons.star,
            Colors.amber,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            context,
            'Streak',
            '${stats['currentStreak'] ?? 0} days',
            Icons.local_fire_department,
            Colors.orange,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickStatsSection(BuildContext context, Map<String, dynamic> stats) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final notesCount = (stats['notes'] as num?)?.toInt() ?? 0;
    final streakDays = (stats['streak'] as num?)?.toInt() ?? 0;
    final points = (stats['points'] as num?)?.toInt() ?? 0;
    final wellbeingValue = stats['wellbeingScore'];
    final wellbeingDisplay = wellbeingValue is num ? wellbeingValue.toStringAsFixed(1) : '0.0';

    final quickStatsData = [
      _QuickStatData(
        icon: Icons.note_alt_outlined,
        label: 'Notes',
        value: notesCount.toString(),
        color: colorScheme.primary,
      ),
      _QuickStatData(
        icon: Icons.favorite_border,
        label: 'Wellbeing',
        value: wellbeingDisplay,
        color: Colors.pinkAccent,
      ),
      _QuickStatData(
        icon: Icons.local_fire_department_outlined,
        label: 'Streak',
        value: '${streakDays}d',
        color: Colors.deepOrangeAccent,
      ),
      _QuickStatData(
        icon: Icons.emoji_events_outlined,
        label: 'Points',
        value: points.toString(),
        color: Colors.green,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Stats',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildQuickStatCard(context, quickStatsData[0])),
            const SizedBox(width: 12),
            Expanded(child: _buildQuickStatCard(context, quickStatsData[1])),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildQuickStatCard(context, quickStatsData[2])),
            const SizedBox(width: 12),
            Expanded(child: _buildQuickStatCard(context, quickStatsData[3])),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickStatCard(BuildContext context, _QuickStatData data) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(data.icon, color: data.color),
            const SizedBox(height: 8),
            Text(
              data.value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              data.label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressSection(BuildContext context, Map<String, dynamic> tasks) {
    final int total = (tasks['total'] as num?)?.toInt() ?? 0;
    final int completed = (tasks['completed'] as num?)?.toInt() ?? 0;
    final int upcomingCount = (tasks['upcoming'] as List<dynamic>?)?.length ?? 0;
    final int pending = total > completed ? total - completed : 0;
    final double progress = total > 0 ? (completed / total).clamp(0.0, 1.0) : 0.0;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Your Progress',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  total == 0 ? 'No tasks yet' : '$completed of $total tasks',
                  style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: colorScheme.surfaceVariant,
                valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildProgressMetric(context, 'Completed', completed, colorScheme.primary),
                const SizedBox(width: 12),
                _buildProgressMetric(context, 'Pending', pending, colorScheme.secondary),
                const SizedBox(width: 12),
                _buildProgressMetric(context, 'Upcoming', upcomingCount, colorScheme.tertiary),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressMetric(BuildContext context, String label, int value, Color color) {
    final theme = Theme.of(context);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value.toString(),
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskItem(BuildContext context, Map<String, dynamic> task) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Checkbox(
          value: task['isDone'] ?? false,
          onChanged: null,
        ),
        title: Text(task['title'] ?? ''),
        subtitle: Text(task['category'] ?? ''),
        trailing: Text(
          task['dueDate'] ?? '',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildNoteItem(BuildContext context, Map<String, dynamic> note) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.note),
        title: Text(note['title'] ?? ''),
        subtitle: Text(
          note['content'] ?? '',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Text(
          note['category'] ?? '',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ),
    );
  }
}

class _QuickStatData {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _QuickStatData({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });
}
