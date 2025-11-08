import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/task_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TaskProvider>(context);
    final total = provider.tasks.length;
    final completed = provider.completedTasks;
    final pending = provider.pendingTasks;

    return Scaffold(
      appBar: AppBar
        (backgroundColor: Colors.lightGreen,
          centerTitle: true,
          title: const Text('DASHBOARD',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCard('Total', total, Colors.blue),
                _buildCard('Completed', completed, Colors.green),
                _buildCard('Pending', pending, Colors.red),
              ],
            ),
            const SizedBox(height: 30),
            Expanded(
              child: PieChart(
                PieChartData(
                  sections: [
                    PieChartSectionData(
                        color: Colors.green,
                        value: completed.toDouble(),
                        title: 'Done'),
                    PieChartSectionData(
                        color: Colors.red,
                        value: pending.toDouble(),
                        title: 'Pending'),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String label, int value, Color color) => Card(
        elevation: 2,
        color: color.withOpacity(0.1),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(value.toString(),
                  style: TextStyle(color: color, fontSize: 18)),
            ],
          ),
        ),
      );
}
