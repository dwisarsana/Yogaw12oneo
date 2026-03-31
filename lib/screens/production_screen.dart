import 'package:flutter/cupertino.dart';
import 'dart:math';
import '../mock/mock_data.dart';
import '../models/yoga_project_model.dart';
import '../services/shared_preferences_service.dart';
import '../widgets/yoga_style_selector.dart';
import '../widgets/lighting_ambience_picker.dart';
import '../widgets/nature_element_selector.dart';
import '../widgets/floor_material_picker.dart';
import '../widgets/mood_slider.dart';
import 'result_screen.dart';

class ProductionScreen extends StatefulWidget {
  final String? initialStyle;
  const ProductionScreen({super.key, this.initialStyle});

  @override
  State<ProductionScreen> createState() => _ProductionScreenState();
}

class _ProductionScreenState extends State<ProductionScreen> {
  int currentStep = 0;
  bool isUploading = false;
  bool isGenerating = false;

  // Customization state
  late String selectedStyle;
  String selectedFlooring = YogaStyles.floorings[0];
  String selectedNaturalElement = YogaStyles.naturalElements[0];
  String selectedLighting = YogaStyles.lightings[0];
  String selectedDecor = YogaStyles.decors[0];
  double calmIntensity = 0.7;
  double warmthLevel = 0.6;
  double minimalismLevel = 0.8;

  @override
  void initState() {
    super.initState();
    selectedStyle = widget.initialStyle ?? YogaStyles.styles[0];
  }

  void _nextStep() {
    if (currentStep < 2) {
      setState(() {
        currentStep++;
      });
    } else {
      _generateYogaRoom();
    }
  }

  void _previousStep() {
    if (currentStep > 0) {
      setState(() {
        currentStep--;
      });
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _simulateUpload() async {
    setState(() {
      isUploading = true;
    });
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        isUploading = false;
        currentStep = 1;
      });
    }
  }

  Future<void> _generateYogaRoom() async {
    setState(() {
      isGenerating = true;
    });
    // Cinematic animation duration
    await Future.delayed(const Duration(seconds: 4));

    final random = Random();
    final newProject = YogaProject(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: '$selectedStyle Sanctuary',
      style: selectedStyle,
      flooring: selectedFlooring,
      naturalElement: selectedNaturalElement,
      lighting: selectedLighting,
      decor: selectedDecor,
      calmIntensity: calmIntensity,
      warmthLevel: warmthLevel,
      minimalismLevel: minimalismLevel,
      createdAt: DateTime.now(),
      calmScore: 85 + random.nextInt(15),
      energyBalance: 80 + random.nextInt(20),
      visualHarmony: 85 + random.nextInt(15),
      spaceSerenity: 88 + random.nextInt(12),
    );

    await SharedPreferencesService.saveProject(newProject);

    if (mounted) {
      setState(() {
        isGenerating = false;
      });
      Navigator.of(context).pushReplacement(
        CupertinoPageRoute(builder: (context) => ResultScreen(project: newProject)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isGenerating) {
      return _buildGenerationScreen();
    }

    return CupertinoPageScaffold(
      backgroundColor: YogaColors.softSand,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: YogaColors.softSand.withOpacity(0.8),
        border: null,
        middle: Text(
          _getStepTitle(),
          style: const TextStyle(color: YogaColors.deepCharcoal),
        ),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          child: const Icon(CupertinoIcons.back, color: YogaColors.deepCharcoal),
          onPressed: _previousStep,
        ),
        trailing: currentStep > 0
            ? CupertinoButton(
                padding: EdgeInsets.zero,
                child: Text(
                  currentStep == 2 ? 'Generate' : 'Next',
                  style: const TextStyle(color: YogaColors.sageGreen, fontWeight: FontWeight.w600),
                ),
                onPressed: _nextStep,
              )
            : null,
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildStepIndicator(),
            Expanded(
              child: _buildCurrentStepContent(),
            ),
          ],
        ),
      ),
    );
  }

  String _getStepTitle() {
    switch (currentStep) {
      case 0:
        return 'Upload';
      case 1:
        return 'Styling';
      case 2:
        return 'Preview';
      default:
        return '';
    }
  }

  Widget _buildStepIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 40.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(3, (index) {
          final isActive = index == currentStep;
          final isCompleted = index < currentStep;
          return Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isCompleted || isActive ? YogaColors.sageGreen : YogaColors.warmLinen,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: isCompleted
                      ? const Icon(CupertinoIcons.check_mark, size: 16, color: CupertinoColors.white)
                      : Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: isActive ? CupertinoColors.white : YogaColors.deepCharcoal,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
              if (index < 2)
                Container(
                  width: 40,
                  height: 2,
                  color: index < currentStep ? YogaColors.sageGreen : YogaColors.warmLinen,
                ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildCurrentStepContent() {
    switch (currentStep) {
      case 0:
        return _buildUploadStep();
      case 1:
        return _buildStylingStep();
      case 2:
        return _buildPreviewStep();
      default:
        return const SizedBox();
    }
  }

  Widget _buildUploadStep() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Upload your room photo.',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: YogaColors.deepCharcoal),
          ),
          const SizedBox(height: 12),
          const Text(
            'Recommended: empty or semi-empty room with natural lighting.',
            textAlign: TextAlign.center,
            style: TextStyle(color: YogaColors.deepCharcoal, fontSize: 14),
          ),
          const SizedBox(height: 48),
          GestureDetector(
            onTap: isUploading ? null : _simulateUpload,
            child: Container(
              width: double.infinity,
              height: 300,
              decoration: BoxDecoration(
                color: YogaColors.warmLinen,
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: YogaColors.earthClay.withOpacity(0.3), width: 2, style: BorderStyle.none),
              ),
              child: Center(
                child: isUploading
                    ? const CupertinoActivityIndicator()
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(CupertinoIcons.camera_fill, size: 64, color: YogaColors.earthClay.withOpacity(0.5)),
                          const SizedBox(height: 16),
                          const Text('Tap to upload room photo', style: TextStyle(color: YogaColors.earthClay)),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStylingStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          YogaStyleSelector(
            selectedStyle: selectedStyle,
            onStyleSelected: (val) => setState(() => selectedStyle = val),
          ),
          const SizedBox(height: 32),
          FloorMaterialPicker(
            selectedFlooring: selectedFlooring,
            onFlooringSelected: (val) => setState(() => selectedFlooring = val),
          ),
          const SizedBox(height: 32),
          NatureElementSelector(
            selectedElement: selectedNaturalElement,
            onElementSelected: (val) => setState(() => selectedNaturalElement = val),
          ),
          const SizedBox(height: 32),
          LightingAmbiencePicker(
            selectedLighting: selectedLighting,
            onLightingSelected: (val) => setState(() => selectedLighting = val),
          ),
          const SizedBox(height: 32),
          const Text(
            'Mood & Energy',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: YogaColors.deepCharcoal),
          ),
          const SizedBox(height: 16),
          MoodSlider(
            label: 'Calm Intensity',
            value: calmIntensity,
            onChanged: (val) => setState(() => calmIntensity = val),
          ),
          const SizedBox(height: 16),
          MoodSlider(
            label: 'Warmth Level',
            value: warmthLevel,
            onChanged: (val) => setState(() => warmthLevel = val),
          ),
          const SizedBox(height: 16),
          MoodSlider(
            label: 'Minimalism',
            value: minimalismLevel,
            onChanged: (val) => setState(() => minimalismLevel = val),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildPreviewStep() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: YogaColors.warmLinen,
                borderRadius: BorderRadius.circular(32),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(CupertinoIcons.eye, size: 64, color: YogaColors.sageGreen),
                        const SizedBox(height: 16),
                        Text(
                          'Swipe to preview transformations',
                          style: TextStyle(color: YogaColors.deepCharcoal.withOpacity(0.6)),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: CupertinoColors.white.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selectedStyle,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          const SizedBox(height: 4),
                          Text('$selectedLighting • $selectedNaturalElement'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          _buildMetricsGrid(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return Row(
      children: [
        _metricItem('Calm', '92%'),
        _metricItem('Energy', '85%'),
        _metricItem('Harmony', '90%'),
        _metricItem('Serenity', '94%'),
      ],
    );
  }

  Widget _metricItem(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: YogaColors.sageGreen),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: YogaColors.deepCharcoal.withOpacity(0.6)),
          ),
        ],
      ),
    );
  }

  Widget _buildGenerationScreen() {
    return CupertinoPageScaffold(
      backgroundColor: YogaColors.softSand,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(seconds: 4),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: const Icon(CupertinoIcons.sparkles, size: 100, color: YogaColors.sageGreen),
                );
              },
            ),
            const SizedBox(height: 40),
            const Text(
              'Creating your peaceful space…',
              style: TextStyle(
                fontSize: 20,
                color: YogaColors.deepCharcoal,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 24),
            const CupertinoActivityIndicator(radius: 12),
          ],
        ),
      ),
    );
  }
}
