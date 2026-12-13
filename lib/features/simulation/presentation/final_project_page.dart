import 'package:flutter/material.dart';

import '../data/final_project_criteria.dart';
import '../models/final_project_progress.dart';
import '../services/final_project_storage.dart';
import '../../../l10n/app_localizations.dart';

class FinalProjectPage extends StatefulWidget {
  const FinalProjectPage({super.key});

  @override
  State<FinalProjectPage> createState() => _FinalProjectPageState();
}

class _FinalProjectPageState extends State<FinalProjectPage> {
  FinalProjectProgress _progress = FinalProjectProgress();
  bool _isLoading = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    try {
      final progress = await FinalProjectStorage.load();

      if (!mounted) return;

      setState(() {
        _progress = progress;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      final l10n = AppLocalizations.of(context)!;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.finalProjectLoadError)));
    }
  }

  Future<void> _toggleCriteria(int index, bool checked) async {
    if (_isSaving) return;

    setState(() {
      _progress.toggleCriteria(index, checked);
      _isSaving = true;
    });

    try {
      await FinalProjectStorage.save(_progress);
    } catch (_) {
      if (!mounted) return;

      final l10n = AppLocalizations.of(context)!;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.finalProjectSaveError)));
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    final criteria = isEnglish ? finalProjectCriteriaEn : finalProjectCriteria;

    final projectTitle = isEnglish
        ? 'IoT-Based Room Temperature and Humidity Monitoring System'
        : 'Sistem Monitoring Suhu dan Kelembapan Ruangan Berbasis IoT';

    final projectDescription = isEnglish
        ? 'Use the following checklist to track the completion of your final project.'
        : 'Gunakan checklist berikut untuk memantau penyelesaian proyek akhir.';

    final savingText = isEnglish
        ? 'Saving progress...'
        : 'Menyimpan progres...';

    return Scaffold(
      appBar: AppBar(title: Text(l10n.finalProjectTitle)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  projectTitle,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(projectDescription),
                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.finalProjectProgress,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      l10n.finalProjectProgressCount(
                        _progress.completedCount,
                        FinalProjectProgress.totalCriteria,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                LinearProgressIndicator(value: _progress.completionRate),
                const SizedBox(height: 20),

                Text(
                  l10n.finalProjectChecklist,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                ...List.generate(FinalProjectProgress.totalCriteria, (index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: CheckboxListTile(
                      value: _progress.isChecked(index),
                      onChanged: _isSaving
                          ? null
                          : (value) {
                              _toggleCriteria(index, value ?? false);
                            },
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(criteria[index]),
                    ),
                  );
                }),

                if (_isSaving)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Center(child: Text(savingText)),
                  ),
              ],
            ),
    );
  }
}
