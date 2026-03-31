import 'package:flutter/cupertino.dart';
import '../mock/mock_data.dart';
import '../models/yoga_project_model.dart';

class ResultScreen extends StatelessWidget {
  final YogaProject project;
  const ResultScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: YogaColors.softSand,
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: YogaColors.softSand,
        border: null,
        middle: Text('Final Sanctuary'),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 400,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: YogaColors.softGradient,
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: [
                    BoxShadow(
                      color: YogaColors.sageGreen.withOpacity(0.2),
                      blurRadius: 30,
                      offset: const Offset(0, 15),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(CupertinoIcons.sparkles, size: 80, color: YogaColors.sageGreen),
                          const SizedBox(height: 16),
                          Text(
                            project.style,
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 20,
                      right: 20,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: CupertinoColors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(CupertinoIcons.share, color: YogaColors.sageGreen),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Sanctuary Metrics',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: YogaColors.deepCharcoal),
              ),
              const SizedBox(height: 20),
              _buildMetricsGrid(),
              const SizedBox(height: 32),
              const Text(
                'Space Details',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: YogaColors.deepCharcoal),
              ),
              const SizedBox(height: 16),
              _detailRow('Flooring', project.flooring),
              _detailRow('Lighting', project.lighting),
              _detailRow('Nature', project.naturalElement),
              _detailRow('Decor', project.decor),
              const SizedBox(height: 40),
              Row(
                children: [
                  Expanded(
                    child: CupertinoButton(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      color: YogaColors.sageGreen,
                      borderRadius: BorderRadius.circular(24),
                      onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                      child: const Text('Save & Back Home', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return Column(
      children: [
        Row(
          children: [
            _metricCard('Calm Score', '${project.calmScore}', YogaColors.calmBlue),
            const SizedBox(width: 16),
            _metricCard('Energy Balance', '${project.energyBalance}', YogaColors.earthClay),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _metricCard('Visual Harmony', '${project.visualHarmony}', YogaColors.sageGreen),
            const SizedBox(width: 16),
            _metricCard('Space Serenity', '${project.spaceSerenity}', YogaColors.warmLinen),
          ],
        ),
      ],
    );
  }

  Widget _metricCard(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color == YogaColors.warmLinen ? YogaColors.deepCharcoal : color),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(fontSize: 14, color: YogaColors.deepCharcoal.withOpacity(0.6)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: YogaColors.deepCharcoal)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, color: YogaColors.sageGreen)),
        ],
      ),
    );
  }
}
