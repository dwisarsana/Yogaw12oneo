import 'package:flutter/cupertino.dart';
import '../mock/mock_data.dart';
import '../models/yoga_project_model.dart';
import '../services/shared_preferences_service.dart';
import 'production_screen.dart';

class HistoryDetailScreen extends StatelessWidget {
  final YogaProject project;
  const HistoryDetailScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: YogaColors.softSand,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: YogaColors.softSand,
        border: null,
        middle: Text(project.style),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          child: const Icon(CupertinoIcons.delete, color: CupertinoColors.destructiveRed),
          onPressed: () => _showDeleteDialog(context),
        ),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: YogaColors.softGradient,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: const Center(
                  child: Icon(CupertinoIcons.leaf_arrow_circlepath, size: 80, color: YogaColors.sageGreen),
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    project.style,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${project.createdAt.day}/${project.createdAt.month}/${project.createdAt.year}',
                    style: TextStyle(color: YogaColors.deepCharcoal.withOpacity(0.6)),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                'Metrics',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              _buildMetricsList(),
              const SizedBox(height: 32),
              const Text(
                'Configuration',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              _configRow('Flooring', project.flooring),
              _configRow('Lighting', project.lighting),
              _configRow('Nature', project.naturalElement),
              _configRow('Decor', project.decor),
              const SizedBox(height: 40),
              Row(
                children: [
                  Expanded(
                    child: CupertinoButton(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      color: YogaColors.sageGreen,
                      borderRadius: BorderRadius.circular(24),
                      onPressed: () {
                        Navigator.of(context).push(
                          CupertinoPageRoute(builder: (context) => ProductionScreen(initialStyle: project.style)),
                        );
                      },
                      child: const Text('Recreate This Style', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricsList() {
    return Column(
      children: [
        _metricItem('Calm Score', project.calmScore),
        _metricItem('Energy Balance', project.energyBalance),
        _metricItem('Visual Harmony', project.visualHarmony),
        _metricItem('Space Serenity', project.spaceSerenity),
      ],
    );
  }

  Widget _metricItem(String label, int value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(color: YogaColors.deepCharcoal)),
              Text('$value%', style: const TextStyle(fontWeight: FontWeight.bold, color: YogaColors.sageGreen)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Container(
              height: 4,
              width: double.infinity,
              color: YogaColors.warmLinen,
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: value / 100,
                child: Container(color: YogaColors.sageGreen),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _configRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: YogaColors.deepCharcoal)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, color: YogaColors.earthClay)),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Delete Design'),
        content: const Text('Are you sure you want to delete this yoga sanctuary?'),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancel'),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () async {
              await SharedPreferencesService.deleteProject(project.id);
              if (context.mounted) {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
