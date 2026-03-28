import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/activity_model.dart';
import '../../models/workout_model.dart';
import '../../view_models/activity_provider.dart';
import '../logging/log_activity_sheet.dart';
import 'widgets/activity_chart.dart';
import 'widgets/main_progress_card.dart';
import 'widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('TRACK FIT', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2, fontSize: 18)),
        backgroundColor: Colors.transparent,
      ),
      body: Stack(
        children: [
          // Cinematic Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1517836357463-d25dfeac3438?q=80&w=2070&auto=format&fit=crop'),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.7),
                    Colors.black.withValues(alpha: 0.9),
                  ],
                ),
              ),
            ),
          ),
          
          LayoutBuilder(builder: (context, constraints) {
            final isWide = constraints.maxWidth > 800;
            return Consumer<ActivityProvider>(builder: (context, provider, _) {
              if (provider.isLoading) return const Center(child: CircularProgressIndicator());
              final today = provider.todayActivity!;
              
              return SingleChildScrollView(
                padding: const EdgeInsets.only(left: 24, right: 24, top: 120, bottom: 120),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('READY FOR\nYOUR GOALS ?', style: TextStyle(fontSize: 42, fontWeight: FontWeight.w900, height: 1, letterSpacing: -1)),
                        const SizedBox(height: 40),
                        
                        if (isWide) ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 3, child: MainProgressCard(steps: today.steps)),
                              const SizedBox(width: 24),
                              Expanded(flex: 2, child: _buildStatGrid(today, isWide: true)),
                            ],
                          ),
                        ] else ...[
                          MainProgressCard(steps: today.steps),
                          const SizedBox(height: 24),
                          _buildStatGrid(today),
                        ],
                        
                        const SizedBox(height: 24),
                        ActivityChart(data: provider.weeklyActivities),
                        const SizedBox(height: 24),
                        _buildRecentWorkouts(context, provider.workouts),
                      ],
                    ),
                  ),
                ),
              );
            });
          }),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () => showModalBottomSheet(
          context: context, 
          isScrollControlled: true, 
          backgroundColor: Colors.transparent, 
          builder: (_) => const LogActivitySheet()
        ),
        backgroundColor: const Color(0xFFD4FF00),
        child: const Icon(Icons.bolt, color: Colors.black, size: 32),
      ),
      bottomNavigationBar: _buildActionToolbar(context),
    );
  }

  Widget _buildStatGrid(ActivityModel today, {bool isWide = false}) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: isWide ? 1 : 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: isWide ? 3.0 : 1.1,
      children: [
        StatCard(label: 'CALORIES', value: '${today.calories.toInt()} kcal', icon: Icons.local_fire_department, color: Colors.orange),
        StatCard(label: 'WATER', value: '${today.water.toStringAsFixed(1)} L', icon: Icons.water_drop, color: Colors.blue),
      ],
    );
  }

  Widget _buildRecentWorkouts(BuildContext context, List<WorkoutModel> workouts) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('RECENT ACTIVITY', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1)),
              const SizedBox(height: 20),
              if (workouts.isEmpty) const Text('No activity yet.', style: TextStyle(color: Colors.white38))
              else ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(), // Main screen handle scroll
                itemCount: workouts.length, // Show all items
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.03),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: const Color(0xFFD4FF00).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
                          child: const Icon(Icons.fitness_center, color: Color(0xFFD4FF00), size: 20),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(workouts[i].type, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              Text('${workouts[i].duration.toInt()} min session', style: const TextStyle(color: Colors.white54, fontSize: 12)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('+${workouts[i].caloriesBurned.toInt()}', style: const TextStyle(color: Color(0xFFD4FF00), fontWeight: FontWeight.w900, fontSize: 16)),
                            const Text('kcal', style: TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionToolbar(BuildContext context) {
    final provider = context.read<ActivityProvider>();
    return Container(
      height: 80,
      margin: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: const Icon(Icons.refresh, color: Colors.white70), 
                onPressed: () => provider.init(),
                tooltip: 'Sync Sensors',
              ),
              const SizedBox(width: 60), // Center gap for Floating Action Button
              IconButton(
                icon: const Icon(Icons.water_drop_outlined, color: Colors.white70), 
                onPressed: () => provider.updateWater(0.25),
                tooltip: 'Add 250ml Water',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
