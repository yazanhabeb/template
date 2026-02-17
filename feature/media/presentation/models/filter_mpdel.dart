class FilterItem {
  final String label;
  final bool isSelected;

  const FilterItem({required this.label, this.isSelected = false});
}

// نموذج لقسم التصفية بالكامل (مثل "Type Filter")
class TypeFilterSection {
  final String title;
  final List<FilterItem> items;

  const TypeFilterSection({
    required this.title, 
    required this.items
  });
}