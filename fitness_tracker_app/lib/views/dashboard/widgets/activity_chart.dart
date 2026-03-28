import 'dart:ui';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../models/activity_model.dart';

class ActivityChart extends StatelessWidget {
  final List<ActivityModel> data;
  const ActivityChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    // Adding dummy data if list is empty for visual effect
    final list = data.isEmpty ? _getDummyData() : data.reversed.toList();
    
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
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('WEEKLY PROGRESS', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 1)),
            const SizedBox(height: 32),
            AspectRatio(aspectRatio: 2, child: BarChart(BarChartData(
              gridData: const FlGridData(show: false), 
              borderData: FlBorderData(show: false),
              titlesData: FlTitlesData(
                leftTitles: const AxisTitles(), topTitles: const AxisTitles(), rightTitles: const AxisTitles(),
                bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, m) {
                  final i = v.toInt();
                  if (i < 0 || i >= list.length) return const SizedBox();
                  return SideTitleWidget(meta: m, child: Text(DateFormat('E').format(DateTime.parse(list[i].date)), style: const TextStyle(fontSize: 10, color: Colors.white38, fontWeight: FontWeight.bold)));
                })),
              ),
              barGroups: list.asMap().entries.map((e) => BarChartGroupData(x: e.key, barRods: [
                BarChartRodData(
                  toY: e.value.steps.toDouble(), 
                  color: const Color(0xFFD4FF00), 
                  width: 16, 
                  borderRadius: BorderRadius.circular(4),
                  backDrawRodData: BackgroundBarChartRodData(show: true, toY: 10000, color: Colors.white.withValues(alpha: 0.05)),
                )
              ])).toList(),
            ))),
          ]),
        ),
      ),
    );
  }

  List<ActivityModel> _getDummyData() {
    return List.generate(7, (index) => ActivityModel(
      id: '$index',
      date: DateTime.now().subtract(Duration(days: 6 - index)).toIso8601String(),
      steps: [4500, 8900, 6700, 9200, 5100, 7800, 3400][index],
      calories: 0,
      water: 0,
    ));
  }
}
