import 'package:flutter/cupertino.dart';
import '../mock/mock_data.dart';
import '../services/shared_preferences_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String appearanceMode = 'Zen Light';
  String animationMode = 'Balanced';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final ap = await SharedPreferencesService.getAppearanceMode();
    final am = await SharedPreferencesService.getAnimationMode();
    if (mounted) {
      setState(() {
        appearanceMode = ap;
        animationMode = am;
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
        middle: Text('Settings'),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24.0),
          children: [
            const Text(
              'Appearance',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: YogaColors.deepCharcoal),
            ),
            const SizedBox(height: 16),
            _buildSelector('Appearance Mode', appearanceMode, ['Zen Light', 'Warm Calm', 'Minimal Zen'], (val) {
              setState(() => appearanceMode = val);
              SharedPreferencesService.saveAppearanceMode(val);
            }),
            const SizedBox(height: 32),
            const Text(
              'Animations',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: YogaColors.deepCharcoal),
            ),
            const SizedBox(height: 16),
            _buildSelector('Animation Flow', animationMode, ['Subtle', 'Balanced', 'Dynamic'], (val) {
              setState(() => animationMode = val);
              SharedPreferencesService.saveAnimationMode(val);
            }),
            const SizedBox(height: 48),
            CupertinoListSection.insetGrouped(
              backgroundColor: YogaColors.softSand,
              children: [
                CupertinoListTile(
                  title: const Text('Haptic Feedback'),
                  trailing: const CupertinoSwitch(value: true, onChanged: null, activeColor: YogaColors.sageGreen),
                ),
                CupertinoListTile(
                  title: const Text('Reset All Data'),
                  trailing: const Icon(CupertinoIcons.chevron_right, color: YogaColors.earthClay),
                  onTap: () => _showResetDialog(context),
                ),
              ],
            ),
            const SizedBox(height: 40),
            const Center(
              child: Text(
                'Yoga Room AI v1.0.0',
                style: TextStyle(color: YogaColors.earthClay, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelector(String label, String current, List<String> options, ValueChanged<String> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: YogaColors.deepCharcoal)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: options.map((opt) {
            final isSelected = opt == current;
            return GestureDetector(
              onTap: () => onChanged(opt),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? YogaColors.sageGreen : YogaColors.warmLinen,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  opt,
                  style: TextStyle(
                    color: isSelected ? CupertinoColors.white : YogaColors.deepCharcoal,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  void _showResetDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Reset All Data'),
        content: const Text('Are you sure you want to delete all saved yoga sanctuaries? This action cannot be undone.'),
        actions: [
          CupertinoDialogAction(
            child: const Text('Cancel'),
            onPressed: () => Navigator.of(context).pop(),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () async {
              await SharedPreferencesService.clearAll();
              if (context.mounted) {
                Navigator.of(context).pop();
                Navigator.of(context).popUntil((route) => route.isFirst);
              }
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}
