import 'package:flutter/cupertino.dart';
import '../mock/mock_data.dart';
import '../models/yoga_project_model.dart';
import '../services/shared_preferences_service.dart';
import 'production_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  YogaProject? lastProject;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadLastProject();
  }

  Future<void> _loadLastProject() async {
    final project = await SharedPreferencesService.getLastProject();
    if (mounted) {
      setState(() {
        lastProject = project;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: YogaColors.softSand,
      child: CustomScrollView(
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: const Text('Yoga Sanctuary'),
            backgroundColor: YogaColors.softSand.withOpacity(0.8),
            border: null,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Design your peaceful space.',
                    style: TextStyle(
                      color: YogaColors.deepCharcoal,
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildHeroCard(),
                  const SizedBox(height: 32),
                  _buildQuickActions(),
                  const SizedBox(height: 40),
                  const Text(
                    'Inspiration',
                    style: TextStyle(
                      color: YogaColors.deepCharcoal,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildInspirationCarousel(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard() {
    if (isLoading) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: YogaColors.warmLinen,
          borderRadius: BorderRadius.circular(32),
        ),
        child: const Center(child: CupertinoActivityIndicator()),
      );
    }

    if (lastProject == null) {
      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: YogaColors.softGradient,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: YogaColors.earthClay.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            const Icon(CupertinoIcons.sparkles, size: 48, color: YogaColors.sageGreen),
            const SizedBox(height: 16),
            const Text(
              'No designs yet',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Start creating your first yoga sanctuary.',
              textAlign: TextAlign.center,
              style: TextStyle(color: YogaColors.deepCharcoal),
            ),
            const SizedBox(height: 20),
            CupertinoButton(
              color: YogaColors.sageGreen,
              borderRadius: BorderRadius.circular(16),
              onPressed: () {
                Navigator.of(context).push(
                  CupertinoPageRoute(builder: (context) => const ProductionScreen()),
                );
              },
              child: const Text('Start Designing'),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: YogaColors.warmLinen,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: YogaColors.earthClay.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                lastProject!.style,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: YogaColors.deepCharcoal,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: YogaColors.sageGreen.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Calm Score: ${lastProject!.calmScore}',
                  style: const TextStyle(
                    color: YogaColors.sageGreen,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Lighting: ${lastProject!.lighting}',
            style: const TextStyle(color: YogaColors.deepCharcoal),
          ),
          const SizedBox(height: 24),
          CupertinoButton(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            color: YogaColors.sageGreen,
            borderRadius: BorderRadius.circular(16),
            onPressed: () {
              Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) => const ProductionScreen()),
              );
            },
            child: const Text('Continue Designing'),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: _quickActionButton(
            'Create New',
            CupertinoIcons.add_circled,
            () {
              Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) => const ProductionScreen()),
              );
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _quickActionButton(
            'History',
            CupertinoIcons.time,
            () {
               Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) => const HistoryScreen()),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _quickActionButton(String title, IconData icon, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: YogaColors.sageGreen,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            Icon(icon, color: CupertinoColors.white, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                color: CupertinoColors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInspirationCarousel() {
    return SizedBox(
      height: 200,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: YogaStyles.styles.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final style = YogaStyles.styles[index];
          return GestureDetector(
            onTap: () {
               Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) => ProductionScreen(initialStyle: style)),
              );
            },
            child: Container(
              width: 160,
              decoration: BoxDecoration(
                color: YogaColors.warmLinen,
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: YogaColors.earthClay.withOpacity(0.2)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(CupertinoIcons.leaf_arrow_circlepath, size: 40, color: YogaColors.earthClay),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(
                      style,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: YogaColors.deepCharcoal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
