enum ExpenseCategory { rent, salary, transport, utilities, miscellaneous }

class ExpenseModel {
  final String id;
  final ExpenseCategory category;
  final double amount;
  final String? note;
  final DateTime date;
  final DateTime createdAt;

  const ExpenseModel({
    required this.id,
    required this.category,
    required this.amount,
    this.note,
    required this.date,
    required this.createdAt,
  });

  String get categoryLabel {
    switch (category) {
      case ExpenseCategory.rent:
        return 'ভাড়া';
      case ExpenseCategory.salary:
        return 'বেতন';
      case ExpenseCategory.transport:
        return 'পরিবহন';
      case ExpenseCategory.utilities:
        return 'ইউটিলিটি';
      case ExpenseCategory.miscellaneous:
        return 'বিবিধ';
    }
  }
}
