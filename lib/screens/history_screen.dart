import 'package:flutter/cupertino.dart';
import '../mock/mock_data.dart';
import '../models/yoga_project_model.dart';
import '../services/shared_preferences_service.dart';
import 'history_detail_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<YogaProject> projects = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  Future<void> _loadProjects() async {
    final list = await SharedPreferencesService.getProjects();
    if (mounted) {
      setState(() {
        projects = list;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: YogaColors.softSand,
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: YogaColors.softSand,
        border: null,
        middle: Text('History'),
      ),
      child: SafeArea(
        child: isLoading
            ? const Center(child: CupertinoActivityIndicator())
            : projects.isEmpty
                ? _buildEmptyState()
                : ListView.separated(
                    padding: const EdgeInsets.all(24),
                    itemCount: projects.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final project = projects[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute(builder: (context) => HistoryDetailScreen(project: project)),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: YogaColors.warmLinen,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: YogaColors.earthClay.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 80,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: YogaColors.sageGreen.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(CupertinoIcons.leaf_arrow_circlepath, color: YogaColors.sageGreen),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      project.style,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${project.createdAt.day}/${project.createdAt.month}/${project.createdAt.year}',
                                      style: TextStyle(color: YogaColors.deepCharcoal.withOpacity(0.6), fontSize: 14),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Calm Score: ${project.calmScore}',
                                      style: const TextStyle(color: YogaColors.sageGreen, fontWeight: FontWeight.w600, fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(CupertinoIcons.chevron_right, color: YogaColors.earthClay),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(CupertinoIcons.square_list, size: 64, color: YogaColors.earthClay),
          const SizedBox(height: 16),
          const Text(
            'No history yet',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Your sanctuary designs will appear here.'),
        ],
      ),
    );
  }
}
