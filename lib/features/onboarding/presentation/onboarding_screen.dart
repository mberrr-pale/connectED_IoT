import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/localization/language_controller.dart';
import '../../../l10n/app_localizations.dart';
import 'role_selection_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToRoleSelection() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const RoleSelectionScreen()),
    );
  }

  void _nextPage(int totalPages) {
    if (_currentPage == totalPages - 1) {
      _goToRoleSelection();
      return;
    }

    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _changeLanguage(String languageCode) async {
    await LanguageController.instance.changeLanguage(languageCode);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final items = [
      _OnboardingItem(
        icon: Icons.lightbulb_outline_rounded,
        title: l10n.onboardingTitle1,
        description: l10n.onboardingDescription1,
        color: AppColors.primary,
        backgroundColor: AppColors.primaryLight,
      ),
      _OnboardingItem(
        icon: Icons.sensors_rounded,
        title: l10n.onboardingTitle2,
        description: l10n.onboardingDescription2,
        color: AppColors.cyan,
        backgroundColor: AppColors.cyanLight,
      ),
      _OnboardingItem(
        icon: Icons.route_rounded,
        title: l10n.onboardingTitle3,
        description: l10n.onboardingDescription3,
        color: AppColors.violet,
        backgroundColor: AppColors.violetLight,
      ),
    ];

    final item = items[_currentPage];
    final currentLanguage = LanguageController.instance.locale.languageCode;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(
            children: [
              // Pilihan bahasa di kanan atas.
              Align(
                alignment: Alignment.centerRight,
                child: PopupMenuButton<String>(
                  tooltip: l10n.languageSettings,
                  onSelected: _changeLanguage,
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'id',
                      child: Row(
                        children: [
                          const Icon(Icons.language_rounded, size: 20),
                          const SizedBox(width: 10),
                          Text(l10n.indonesian),
                          const Spacer(),
                          if (currentLanguage == 'id')
                            const Icon(
                              Icons.check_rounded,
                              color: AppColors.primary,
                              size: 18,
                            ),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'en',
                      child: Row(
                        children: [
                          const Icon(Icons.language_rounded, size: 20),
                          const SizedBox(width: 10),
                          Text(l10n.english),
                          const Spacer(),
                          if (currentLanguage == 'en')
                            const Icon(
                              Icons.check_rounded,
                              color: AppColors.primary,
                              size: 18,
                            ),
                        ],
                      ),
                    ),
                  ],
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.language_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          currentLanguage == 'id' ? 'ID' : 'EN',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                        const Icon(
                          Icons.arrow_drop_down_rounded,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: items.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final slide = items[index];

                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            color: slide.backgroundColor,
                            borderRadius: BorderRadius.circular(44),
                          ),
                          child: Icon(slide.icon, size: 88, color: slide.color),
                        ),

                        const SizedBox(height: 40),

                        Text(
                          slide.title,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                        ),

                        const SizedBox(height: 16),

                        Text(
                          slide.description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 16,
                            height: 1.6,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Indikator halaman.
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  items.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: index == _currentPage ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: index == _currentPage
                          ? item.color
                          : AppColors.border,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Tombol utama.
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => _nextPage(items.length),
                  child: Text(
                    _currentPage == items.length - 1
                        ? l10n.onboardingStart
                        : l10n.onboardingContinue,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // Tombol Lewati di bawah tombol utama.
              TextButton(
                onPressed: _goToRoleSelection,
                child: Text(l10n.onboardingSkip),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingItem {
  final IconData icon;
  final String title;
  final String description;
  final Color color;
  final Color backgroundColor;

  const _OnboardingItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.backgroundColor,
  });
}
