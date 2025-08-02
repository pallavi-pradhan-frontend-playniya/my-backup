/// Represents a selectable topic with a title and selection state
/// Used for managing topic selection in gaming features
class Topic {
  final String title;
  final bool isSelected;

  Topic({required this.title, this.isSelected = false});

  /// Creates a copy of this topic with the given fields replaced with new values
  Topic copyWith({bool? isSelected}) {
    return Topic(title: title, isSelected: isSelected ?? this.isSelected);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Topic &&
          runtimeType == other.runtimeType &&
          title == other.title &&
          isSelected == other.isSelected;

  @override
  int get hashCode => title.hashCode ^ isSelected.hashCode;

  @override
  String toString() => 'Topic(title: $title, isSelected: $isSelected)';
}
