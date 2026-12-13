enum LessonSectionType { text, image, bulletList }

class LessonSection {
  final String title;
  final String titleEn;

  final LessonSectionType type;

  final String content;
  final String contentEn;

  final String? imagePath;

  final String? caption;
  final String? captionEn;

  final List<String> bulletItems;
  final List<String> bulletItemsEn;

  const LessonSection({
    required this.title,
    this.titleEn = '',
    required this.type,
    this.content = '',
    this.contentEn = '',
    this.imagePath,
    this.caption,
    this.captionEn,
    this.bulletItems = const [],
    this.bulletItemsEn = const [],
  });

  String localizedTitle(String languageCode) {
    return languageCode == 'en' && titleEn.isNotEmpty ? titleEn : title;
  }

  String localizedContent(String languageCode) {
    return languageCode == 'en' && contentEn.isNotEmpty ? contentEn : content;
  }

  String? localizedCaption(String languageCode) {
    return languageCode == 'en' && captionEn != null && captionEn!.isNotEmpty
        ? captionEn
        : caption;
  }

  List<String> localizedBulletItems(String languageCode) {
    return languageCode == 'en' && bulletItemsEn.isNotEmpty
        ? bulletItemsEn
        : bulletItems;
  }
}
