class SimulationCase {
  final String id;
  final int meetingNumber;

  final String title;
  final String titleEn;

  final String description;
  final String descriptionEn;

  final String scenario;
  final String scenarioEn;

  final List<String> tasks;
  final List<String> tasksEn;

  final String targetResult;
  final String targetResultEn;

  final List<SimulationStep> steps;

  final String code;
  final String wokwiUrl;

  const SimulationCase({
    required this.id,
    required this.meetingNumber,
    required this.title,
    this.titleEn = '',
    required this.description,
    this.descriptionEn = '',
    required this.scenario,
    this.scenarioEn = '',
    required this.tasks,
    this.tasksEn = const [],
    required this.targetResult,
    this.targetResultEn = '',
    required this.steps,
    required this.code,
    required this.wokwiUrl,
  });
}

class SimulationStep {
  final String title;
  final String titleEn;

  final String description;
  final String descriptionEn;

  const SimulationStep({
    required this.title,
    this.titleEn = '',
    required this.description,
    this.descriptionEn = '',
  });
}
