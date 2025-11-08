import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/widgets/app_toast.dart';
import '../../../../shared/widgets/web3_decorations.dart';
import '../../../../shared/domain/providers/dio_network_service_provider.dart';
import '../../../profile/presentation/providers/state/profile_notifier.dart';
import '../../../dashboard/presentation/providers/state/dashboard_notifier.dart';
import '../providers/home_navigation_provider.dart';

class HomeDashboardScreen extends ConsumerStatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  ConsumerState<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends ConsumerState<HomeDashboardScreen> {
  @override
  void initState() {
    super.initState();
    // Load profile untuk ambil user data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(profileNotifierProvider.notifier).loadProfile();
      ref.read(dashboardNotifierProvider.notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileNotifierProvider);
    final user = profileState.user;
    final env = ref.watch(envInfoProvider);
    final dashboardState = ref.watch(dashboardNotifierProvider);
    final fileBaseUrl = env.connectionString.replaceFirst(RegExp(r'/api/?$'), '');
    final avatarPath = user?.avatarUrl;
    final avatarImageUrl = (avatarPath != null && avatarPath.isNotEmpty)
        ? (avatarPath.startsWith('http') ? avatarPath : '$fileBaseUrl$avatarPath')
        : null;
    final data = dashboardState.data;
    final tasksStats = data?['tasks'] as Map<String, dynamic>?;
    final quickStats = data?['quickStats'] as Map<String, dynamic>?;
    final totalTasks = (tasksStats?['total'] as num?)?.toInt() ?? 0;
    final completedTasks = (tasksStats?['completed'] as num?)?.toInt() ?? 0;
    final hasTaskStats = tasksStats != null;
    final hasQuickStats = quickStats != null;
    final isDashboardLoading = dashboardState.isLoading && !hasTaskStats;
    final isQuickStatsLoading = dashboardState.isLoading && !hasQuickStats;
    final double progressRatio = totalTasks > 0 ? (completedTasks / totalTasks).clamp(0.0, 1.0) : 0.0;
    final double? progressIndicatorValue = isDashboardLoading ? null : progressRatio;
    final String progressPercentLabel = isDashboardLoading
        ? '--%'
        : (totalTasks > 0 ? '${(progressRatio * 100).toStringAsFixed(0)}%' : '0%');
    final String progressSubtitle = isDashboardLoading
        ? 'Fetching latest tasks...'
        : (totalTasks > 0 ? '$completedTasks of $totalTasks tasks' : 'No tasks yet');
    final upcomingTaskItems = (tasksStats?['upcoming'] as List<dynamic>? ?? []).whereType<Map<String, dynamic>>().toList();
    final now = DateTime.now();
    final todaysTasksRaw = upcomingTaskItems.where((task) {
      final due = _parseDueDate(task['dueDate']);
      return due != null && _isSameDay(due, now);
    }).toList();
    final displayedTasks = (todaysTasksRaw.isNotEmpty ? todaysTasksRaw : upcomingTaskItems).take(3).toList();
    final bool hasTaskList = displayedTasks.isNotEmpty;
    final int notesCount = (quickStats?['notes'] as num?)?.toInt() ?? 0;
    final num? wellbeingScore = quickStats?['wellbeingScore'] as num?;
    final int streakDays = (quickStats?['streak'] as num?)?.toInt() ?? 0;
    final int points = (quickStats?['points'] as num?)?.toInt() ?? 0;
    final String notesValue = isQuickStatsLoading ? '--' : notesCount.toString();
    final String wellbeingValue = isQuickStatsLoading
        ? '--'
        : (wellbeingScore != null ? wellbeingScore.toStringAsFixed(1) : '0.0');
    final String streakValue = isQuickStatsLoading ? '--' : '${streakDays}d';
    final String pointsValue = isQuickStatsLoading ? '--' : points.toString();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    final hour = DateTime.now().hour;
    String greeting = 'Good Morning';
    String emoji = '🌅';
    if (hour >= 12 && hour < 17) {
      greeting = 'Good Afternoon';
      emoji = '☀️';
    } else if (hour >= 17) {
      greeting = 'Good Evening';
      emoji = '🌙';
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark 
              ? [AppColors.bgDark, const Color(0xFF1A1B3E), AppColors.bgDark]
              : [const Color(0xFFF5F7FA), const Color(0xFFE8EDF2), const Color(0xFFF5F7FA)],
          ),
        ),
        child: Stack(
          children: [
            // Static mesh gradient background
            if (isDark)
              Positioned.fill(
                child: CustomPaint(painter: _MeshGradientPainter()),
              ),

            // Main content
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '$greeting $emoji',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              GradientText(
                                text: user?.name ?? 'Student',
                                gradient: AppColors.gradientPurple,
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -1,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: () => context.router.pushNamed('/profile'),
                          child: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.primary,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.4),
                                  offset: const Offset(0, 4),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: avatarImageUrl != null
                                  ? Image.network(
                                      avatarImageUrl,
                                      width: 48,
                                      height: 48,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Container(
                                          decoration: const BoxDecoration(
                                            gradient: AppColors.gradientPurple,
                                          ),
                                          child: const Icon(
                                            Icons.person,
                                            color: Colors.white,
                                            size: 24,
                                          ),
                                        );
                                      },
                                    )
                                  : Container(
                                      decoration: const BoxDecoration(
                                        gradient: AppColors.gradientPurple,
                                      ),
                                      child: const Icon(
                                        Icons.person,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // Featured Stats Card
                    GlassContainer(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Your Progress',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  GradientText(
                                    text: progressPercentLabel,
                                    gradient: AppColors.gradientSuccess,
                                    style: const TextStyle(
                                      fontSize: 40,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: -2,
                                    ),
                                  ),
                                  Text(
                                    progressSubtitle,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.accent,
                                    width: 3,
                                  ),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.trending_up,
                                    size: 32,
                                    color: AppColors.accent,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          // Progress bar
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: progressIndicatorValue,
                              minHeight: 8,
                              backgroundColor: theme.colorScheme.surface.withOpacity(0.3),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.accent,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Quick Stats Grid
                    Text(
                      'Quick Stats',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.note_alt_outlined,
                            label: 'Notes',
                            value: notesValue,
                            gradient: AppColors.gradientWarning,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.favorite_border,
                            label: 'Wellbeing',
                            value: wellbeingValue,
                            gradient: AppColors.gradientPurple,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.local_fire_department_outlined,
                            label: 'Streak',
                            value: streakValue,
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF6B6B), Color(0xFFFF9500)],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.emoji_events_outlined,
                            label: 'Points',
                            value: pointsValue,
                            gradient: AppColors.gradientSuccess,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // Quick Actions
                    Text(
                      'Quick Actions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _ActionCard(
                            icon: Icons.add_task,
                            label: 'Add Task',
                            gradient: AppColors.gradientPurple,
                            onTap: () => ref.read(homeNavigationProvider.notifier).setTab(2),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ActionCard(
                            icon: Icons.note_add,
                            label: 'New Note',
                            gradient: AppColors.gradientWarning,
                            onTap: () => ref.read(homeNavigationProvider.notifier).setTab(1),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _ActionCard(
                            icon: Icons.favorite_border,
                            label: 'Check-in',
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF6B6B), Color(0xFFFF9500)],
                            ),
                            onTap: () => ref.read(homeNavigationProvider.notifier).setTab(3),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ActionCard(
                            icon: Icons.calendar_today,
                            label: 'Schedule',
                            gradient: AppColors.gradientCool,
                            onTap: () {
                              AppToast.info('Schedule - Coming soon');
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // Today's Tasks
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Today's Tasks",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: theme.textTheme.bodyLarge?.color,
                          ),
                        ),
                        TextButton(
                          onPressed: () => ref.read(homeNavigationProvider.notifier).setTab(2),
                          child: const Text(
                            'View All',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (!hasTaskList)
                      const _EmptyTaskPlaceholder()
                    else
                      Column(
                        children: [
                          for (int i = 0; i < displayedTasks.length; i++)
                            Padding(
                              padding: EdgeInsets.only(bottom: i == displayedTasks.length - 1 ? 0 : 12),
                              child: _TaskCard(
                                title: displayedTasks[i]['title']?.toString() ?? 'Untitled Task',
                                subtitle: _buildTaskSubtitle(displayedTasks[i]),
                                isDone: displayedTasks[i]['isDone'] == true,
                                gradient: _taskGradient(displayedTasks[i]['category']?.toString()),
                              ),
                            ),
                        ],
                      ),

                    const SizedBox(height: 32),

                    // Motivational Card
                    SizedBox(
                      width: double.infinity,
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: Web3Decorations.gradientCard(
                          gradient: AppColors.gradientCool,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Icon(
                              Icons.auto_awesome,
                              color: Colors.white,
                              size: 32,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Keep pushing forward!',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Every small step counts towards your success. You\'re doing amazing! 🚀',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  DateTime? _parseDueDate(dynamic raw) {
    if (raw == null) return null;
    if (raw is DateTime) return raw;
    try {
      return DateTime.parse(raw.toString()).toLocal();
    } catch (_) {
      return null;
    }
  }

  bool _isSameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

  String _buildTaskSubtitle(Map<String, dynamic> task) {
    final dueDate = _parseDueDate(task['dueDate']);
    if (dueDate == null) {
      return 'No due date';
    }

    final now = DateTime.now();
    final timeLabel = DateFormat('h:mm a').format(dueDate);
    if (_isSameDay(dueDate, now)) {
      return 'Due today at $timeLabel';
    }

    if (_isSameDay(dueDate, now.add(const Duration(days: 1)))) {
      return 'Tomorrow at $timeLabel';
    }

    return DateFormat('MMM d, h:mm a').format(dueDate);
  }

  Gradient _taskGradient(String? category) {
    switch (category) {
      case 'personal':
        return AppColors.gradientWarning;
      case 'work':
        return AppColors.gradientCool;
      case 'other':
        return AppColors.gradientSuccess;
      default:
        return AppColors.gradientPurple;
    }
  }
}

// Stat Card Widget
class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Gradient gradient;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return GlassContainer(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: gradient,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          GradientText(
            text: value,
            gradient: gradient,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              letterSpacing: -1,
            ),
          ),
        ],
      ),
    );
  }
}

// Action Card Widget
class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Gradient gradient;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.label,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onTap: onTap,
      child: GlassContainer(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: theme.textTheme.bodyLarge?.color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// Task Card Widget
class _TaskCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isDone;
  final Gradient gradient;

  const _TaskCard({
    required this.title,
    required this.subtitle,
    required this.isDone,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return GlassContainer(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              gradient: isDone ? gradient : null,
              shape: BoxShape.circle,
              border: isDone
                  ? null
                  : Border.all(color: theme.dividerColor, width: 2),
            ),
            child: isDone
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : null,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: theme.textTheme.bodyLarge?.color,
                    decoration: isDone
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 14,
                      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyTaskPlaceholder extends StatelessWidget {
  const _EmptyTaskPlaceholder();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GlassContainer(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: AppColors.gradientPurple,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.inbox, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'No tasks scheduled',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: theme.textTheme.bodyLarge?.color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Add a new task to keep your day on track.',
                  style: TextStyle(
                    fontSize: 13,
                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Static Mesh Gradient Painter
class _MeshGradientPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Create subtle static gradient blobs
    final positions = [
      {'x': 0.3, 'y': 0.25},
      {'x': 0.7, 'y': 0.5},
      {'x': 0.5, 'y': 0.75},
    ];

    for (int i = 0; i < positions.length; i++) {
      final x = size.width * positions[i]['x']!;
      final y = size.height * positions[i]['y']!;

      paint.shader =
          RadialGradient(
            colors: [
              AppColors.primary.withOpacity(0.04),
              AppColors.primary.withOpacity(0.0),
            ],
          ).createShader(
            Rect.fromCircle(center: Offset(x, y), radius: size.width * 0.45),
          );

      canvas.drawCircle(Offset(x, y), size.width * 0.45, paint);
    }
  }

  @override
  bool shouldRepaint(_MeshGradientPainter oldDelegate) => false;
}
