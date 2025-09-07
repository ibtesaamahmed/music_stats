part of 'extensions.dart';

extension StringX on String {
  String get getMoodName {
    switch(this) {
      case 'positive':
        return 'Positive';
      case 'sad':
        return 'Sad';
      case 'neutral':
        return 'Neutral';
    }
    return '';
  }
}