import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/domain/models/wellbeing_entry.dart';
import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/widgets/app_toast.dart';
import '../../../../shared/widgets/web3_decorations.dart';
import '../providers/state/wellbeing_notifier.dart';

@RoutePage()
class WellbeingScreen extends ConsumerStatefulWidget {
  const WellbeingScreen({super.key});

  @override
  ConsumerState<WellbeingScreen> createState() => _WellbeingScreenState();
}

class _WellbeingScreenState extends ConsumerState<WellbeingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  int currentMood = 0;
  int currentEnergy = 0;
  int currentSleep = 0;
  final selectedActivities = <String>[];
  final noteCtrl = TextEditingController();

  final activities = const [
    _Activity('study', 'Study', AppColors.primary, Icons.book_outlined),
    _Activity('exercise', 'Exercise', Color(0xFFFF6B6B), Icons.fitness_center_outlined),
    _Activity('friends', 'Friends', AppColors.warning, Icons.group_outlined),
    _Activity('relax', 'Relax', AppColors.accent, Icons.self_improvement_outlined),
    _Activity('sleep', 'Sleep', Color(0xFFDDA0DD), Icons.nightlight_outlined),
    _Activity('outdoor', 'Nature', Color(0xFFFFA500), Icons.park_outlined),
  ];

  final moodEmojis = const ['😢', '😕', '😐', '😊', '😄'];
  final moodLabels = const ['Sad', 'Down', 'Okay', 'Good', 'Great'];
  final energyLabels = const ['Very Low', 'Low', 'Medium', 'High', 'Very High'];
  final sleepLabels = const ['Poor', 'Fair', 'Good', 'Great', 'Excellent'];
  
  // Cat images for each category (1-5 levels)
  final feelingCatImages = const [
    'assets/images/cats/cat_feeling_1.png',
    'assets/images/cats/cat_feeling_2.png',
    'assets/images/cats/cat_feeling_3.png',
    'assets/images/cats/cat_feeling_4.png',
    'assets/images/cats/cat_feeling_5.png',
  ];
  
  final energyCatImages = const [
    'assets/images/cats/cat_energy_1.png',
    'assets/images/cats/cat_energy_2.png',
    'assets/images/cats/cat_energy_3.png',
    'assets/images/cats/cat_energy_4.png',
    'assets/images/cats/cat_energy_5.png',
  ];
  
  final sleepCatImages = const [
    'assets/images/cats/cat_sleep_1.png',
    'assets/images/cats/cat_sleep_2.png',
    'assets/images/cats/cat_sleep_3.png',
    'assets/images/cats/cat_sleep_4.png',
    'assets/images/cats/cat_sleep_5.png',
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 60),
      vsync: this,
    )..repeat();
    
    // Load entries from API
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(wellbeingNotifierProvider.notifier).loadEntries();
      ref.read(wellbeingNotifierProvider.notifier).loadStats();
    });
  }

  @override
  void dispose() {
    noteCtrl.dispose();
    _animationController.dispose();
    super.dispose();
  }

  double getWeeklyAverage() {
    final state = ref.read(wellbeingNotifierProvider);
    final stats = state.stats;
    if (stats == null) return 0.0;
    
    // Check if averages object exists
    final averages = stats['averages'] as Map<String, dynamic>?;
    if (averages == null) return 0.0;
    
    // Get mood average, default to 0.0 if not found
    final moodAvg = averages['mood'];
    if (moodAvg is num) return moodAvg.toDouble();
    
    return 0.0;
  }

  void toggleActivity(String key) {
    setState(() {
      if (selectedActivities.contains(key)) {
        selectedActivities.remove(key);
      } else {
        selectedActivities.add(key);
      }
    });
  }

  Future<void> saveEntry() async {
    if (currentMood == 0) {
      AppToast.warning('Please select your mood first');
      return;
    }

    final notifier = ref.read(wellbeingNotifierProvider.notifier);
    final success = await notifier.createEntry(
      date: DateTime.now(),
      mood: currentMood,
      energy: currentEnergy,
      sleep: currentSleep,
      activities: selectedActivities.isEmpty ? null : List.from(selectedActivities),
      note: noteCtrl.text.isEmpty ? null : noteCtrl.text,
    );

    if (success) {
      setState(() {
        currentMood = 0;
        currentEnergy = 0;
        currentSleep = 0;
        selectedActivities.clear();
        noteCtrl.clear();
      });
      AppToast.success('Check-in saved successfully!');
    } else {
      final state = ref.read(wellbeingNotifierProvider);
      AppToast.error(state.error ?? 'Failed to save check-in');
    }
  }

  Color moodColor(int mood) {
    const colors = [
      Color(0xFFFF6B6B),
      Color(0xFFFFA500),
      AppColors.warning,
      AppColors.accent,
      Color(0xFF2ECC71),
    ];
    return colors[(mood - 1).clamp(0, 4)];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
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
            // Animated mesh gradient
            if (isDark)
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return CustomPaint(
                      painter: _MeshGradientPainter(_animationController.value),
                    );
                  },
                ),
              ),

            // Main content
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        GradientText(
                          text: 'Wellbeing',
                          gradient: LinearGradient(
                            colors: [
                              Color(0xFFFF6B6B),
                              AppColors.accent,
                            ],
                          ),
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Track your daily wellness',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Weekly Average Card
                    GlassContainer(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [AppColors.accent, Color(0xFF2ECC71)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.favorite,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Weekly Average',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    GradientText(
                                      text: getWeeklyAverage().toStringAsFixed(1),
                                      gradient: const LinearGradient(
                                        colors: [
                                          AppColors.accent,
                                          Color(0xFF2ECC71)
                                        ],
                                      ),
                                      style: const TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.w900,
                                        letterSpacing: -1,
                                      ),
                                    ),
                                    Text(
                                      ' / 5.0',
                                      style: TextStyle(
                                        fontSize: 16,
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
                    ),

                    const SizedBox(height: 32),

                    // How are you feeling?
                    Text(
                      'How are you feeling?',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Mood Selection
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(5, (i) {
                        final moodVal = i + 1;
                        final selected = currentMood == moodVal;
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => currentMood = moodVal),
                            child: Container(
                              margin: EdgeInsets.symmetric(
                                horizontal: i == 0 ? 0 : 4,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                gradient: selected
                                    ? LinearGradient(
                                        colors: [
                                          moodColor(moodVal),
                                          moodColor(moodVal).withOpacity(0.7),
                                        ],
                                      )
                                    : null,
                                color: selected ? null : (isDark ? AppColors.bgCard : Colors.white),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: selected
                                      ? moodColor(moodVal)
                                      : (isDark ? AppColors.border : Colors.grey.shade300),
                                  width: 2,
                                ),
                                boxShadow: selected
                                    ? [
                                        BoxShadow(
                                          color: moodColor(moodVal)
                                              .withOpacity(0.4),
                                          blurRadius: 12,
                                          offset: const Offset(0, 4),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Cat image instead of emoji
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.asset(
                                      feelingCatImages[i],
                                      width: 48,
                                      height: 48,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    moodLabels[i],
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: selected
                                          ? Colors.white
                                          : theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 32),

                    // Energy Level
                    Text(
                      'Energy Level',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(5, (i) {
                        final level = i + 1;
                        final active = currentEnergy >= level;
                        return GestureDetector(
                          onTap: () => setState(() => currentEnergy = level),
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              gradient: active
                                  ? const LinearGradient(
                                      colors: [
                                        AppColors.warning,
                                        Color(0xFFFFE66D)
                                      ],
                                    )
                                  : null,
                              color: active ? null : (isDark ? AppColors.bgCard : Colors.white),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: active
                                    ? AppColors.warning
                                    : (isDark ? AppColors.border : Colors.grey.shade300),
                                width: 2,
                              ),
                              boxShadow: active
                                  ? [
                                      BoxShadow(
                                        color:
                                            AppColors.warning.withOpacity(0.4),
                                        blurRadius: 12,
                                        offset: const Offset(0, 4),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(6),
                              child: ClipOval(
                                child: Image.asset(
                                  energyCatImages[i],
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: Text(
                        currentEnergy > 0
                            ? energyLabels[currentEnergy - 1]
                            : 'Tap to rate your energy',
                        style: TextStyle(
                          color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                          fontSize: 13,
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Sleep Quality
                    Text(
                      'Sleep Quality',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(5, (i) {
                        final level = i + 1;
                        final active = currentSleep >= level;
                        return GestureDetector(
                          onTap: () => setState(() => currentSleep = level),
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              gradient: active
                                  ? const LinearGradient(
                                      colors: [
                                        AppColors.primary,
                                        Color(0xFFA78BFA)
                                      ],
                                    )
                                  : null,
                              color: active ? null : (isDark ? AppColors.bgCard : Colors.white),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color:
                                    active ? AppColors.primary : (isDark ? AppColors.border : Colors.grey.shade300),
                                width: 2,
                              ),
                              boxShadow: active
                                  ? [
                                      BoxShadow(
                                        color: AppColors.primary.withOpacity(0.4),
                                        blurRadius: 12,
                                        offset: const Offset(0, 4),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(6),
                              child: ClipOval(
                                child: Image.asset(
                                  sleepCatImages[i],
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: Text(
                        currentSleep > 0
                            ? sleepLabels[currentSleep - 1]
                            : 'How was your sleep?',
                        style: TextStyle(
                          color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                          fontSize: 13,
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Today's Activities
                    Text(
                      "Today's Activities",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: activities.map((a) {
                        final active = selectedActivities.contains(a.key);
                        return GestureDetector(
                          onTap: () => toggleActivity(a.key),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: active ? a.color : AppColors.bgCard,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: a.color,
                                width: 2,
                              ),
                              boxShadow: active
                                  ? [
                                      BoxShadow(
                                        color: a.color.withOpacity(0.4),
                                        blurRadius: 12,
                                        offset: const Offset(0, 4),
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  a.icon,
                                  color: active ? Colors.white : a.color,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  a.label,
                                  style: TextStyle(
                                    color: active ? Colors.white : a.color,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 32),

                    // Notes
                    Text(
                      'Notes (Optional)',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: theme.textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: noteCtrl,
                      maxLines: 4,
                      style: TextStyle(
                        color: theme.textTheme.bodyLarge?.color,
                        fontSize: 15,
                        height: 1.5,
                      ),
                      decoration: InputDecoration(
                        hintText:
                            'How was your day? Any thoughts or reflections...',
                        hintStyle: TextStyle(
                          color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                        ),
                        filled: true,
                        fillColor: isDark ? AppColors.bgCard : Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: isDark ? AppColors.border : Colors.grey.shade300,
                            width: 1,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: isDark ? AppColors.border : Colors.grey.shade300,
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: AppColors.accent,
                            width: 1.5,
                          ),
                        ),
                        contentPadding: const EdgeInsets.all(16),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Save Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: currentMood == 0
                              ? null
                              : const LinearGradient(
                                  colors: [
                                    Color(0xFFFF6B6B),
                                    AppColors.accent,
                                  ],
                                ),
                          color: currentMood == 0 ? AppColors.bgCard : null,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: currentMood == 0
                              ? null
                              : [
                                  BoxShadow(
                                    color: AppColors.accent.withOpacity(0.4),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                        ),
                        child: ElevatedButton(
                          onPressed: saveEntry,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.favorite,
                                color: currentMood == 0
                                    ? AppColors.textTertiary
                                    : Colors.white,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                "Save Today's Check-in",
                                style: TextStyle(
                                  color: currentMood == 0
                                      ? AppColors.textTertiary
                                      : Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Recent Check-ins
                    Consumer(
                      builder: (context, ref, child) {
                        final state = ref.watch(wellbeingNotifierProvider);
                        final entries = state.entries;
                        
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Recent Check-ins',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: theme.textTheme.bodyLarge?.color,
                              ),
                            ),
                            if (entries.isNotEmpty)
                              Text(
                                '${entries.length} ${entries.length == 1 ? 'entry' : 'entries'}',
                                style: TextStyle(
                                  color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                                  fontSize: 13,
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 16),

                    // Entries List
                    Consumer(
                      builder: (context, ref, child) {
                        final state = ref.watch(wellbeingNotifierProvider);
                        final entries = state.entries;
                        
                        if (state.isLoading && entries.isEmpty) {
                          return GlassContainer(
                            padding: const EdgeInsets.all(40),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }
                        
                        if (entries.isEmpty) {
                          return GlassContainer(
                            padding: const EdgeInsets.all(40),
                            child: Center(
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.favorite_border,
                                    size: 48,
                                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'No check-ins yet',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Start tracking your wellbeing today!',
                                    style: TextStyle(
                                      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.5),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                        
                        return Column(
                          children: entries.map(
                            (e) => _EntryCard(
                              entry: e,
                              moodLabels: moodLabels,
                              moodColor: moodColor,
                              activities: activities,
                              feelingCatImages: feelingCatImages,
                            ),
                          ).toList(),
                        );
                      },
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
}

// Entry Card Widget
class _EntryCard extends StatelessWidget {
  final WellbeingEntry entry;
  final List<String> moodLabels;
  final Color Function(int) moodColor;
  final List<_Activity> activities;
  final List<String> feelingCatImages;

  const _EntryCard({
    required this.entry,
    required this.moodLabels,
    required this.moodColor,
    required this.activities,
    required this.feelingCatImages,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: GlassContainer(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date and Mood
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDate(entry.date),
                  style: TextStyle(
                    fontSize: 14,
                    color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Cat image instead of emoji
                    Transform.translate(
                      offset: const Offset(0, -8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          feelingCatImages[entry.mood - 1],
                          width: 48,
                          height: 48,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Text(
                      moodLabels[entry.mood - 1],
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: moodColor(entry.mood),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Stats
            Row(
              children: [
                _StatChip(
                  icon: Icons.bolt,
                  label: 'Energy',
                  value: entry.energy,
                  color: AppColors.warning,
                ),
                const SizedBox(width: 12),
                _StatChip(
                  icon: Icons.nightlight_round,
                  label: 'Sleep',
                  value: entry.sleep,
                  color: AppColors.primary,
                ),
              ],
            ),

            // Activities
            if (entry.activities.isNotEmpty) ...[
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: entry.activities.map((k) {
                  final a = activities.firstWhere((x) => x.key == k);
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: a.color.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: a.color.withOpacity(0.4)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(a.icon, size: 14, color: a.color),
                        const SizedBox(width: 6),
                        Text(
                          a.label,
                          style: TextStyle(
                            color: a.color,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],

            // Note
            if (entry.note != null && entry.note!.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.bgCardLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  entry.note ?? '',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];

    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

// Stat Chip Widget
class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final Color color;

  const _StatChip({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 12,
              color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
            ),
          ),
          Text(
            '$value/5',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// Activity Model
class _Activity {
  final String key;
  final String label;
  final Color color;
  final IconData icon;

  const _Activity(this.key, this.label, this.color, this.icon);
}

// Mesh Gradient Painter
class _MeshGradientPainter extends CustomPainter {
  final double animation;

  _MeshGradientPainter(this.animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Create subtle animated gradient blobs with smoother animation
    for (int i = 0; i < 3; i++) {
      final offset = (animation + i * 0.33) % 1.0;
      
      // Smoother movement using sine wave
      final x = size.width * (0.3 + i * 0.2 + math.sin(offset * 2 * math.pi) * 0.1);
      final y = size.height * (0.3 + math.sin(offset * 2 * math.pi + i) * 0.15);

      paint.shader = RadialGradient(
        colors: [
          AppColors.accent.withOpacity(0.04),
          AppColors.accent.withOpacity(0.0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(x, y),
          radius: size.width * 0.45,
        ),
      );

      canvas.drawCircle(Offset(x, y), size.width * 0.45, paint);
    }
  }

  @override
  bool shouldRepaint(_MeshGradientPainter oldDelegate) => true;
}
