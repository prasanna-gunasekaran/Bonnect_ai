/// Type of financial transaction.
enum TransactionType { income, expense }

/// Recorded income or expense transaction.
class FinancialTransaction {
  const FinancialTransaction({
    required this.id,
    required this.amountInr,
    required this.category,
    required this.description,
    required this.date,
    required this.type,
    required this.createdAt,
  });

  final String id;
  final double amountInr;
  final String category;
  final String description;
  final DateTime date;
  final TransactionType type;
  final DateTime createdAt;

  FinancialTransaction copyWith({
    double? amountInr,
    String? category,
    String? description,
    DateTime? date,
    TransactionType? type,
  }) {
    return FinancialTransaction(
      id: id,
      amountInr: amountInr ?? this.amountInr,
      category: category ?? this.category,
      description: description ?? this.description,
      date: date ?? this.date,
      type: type ?? this.type,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'amountInr': amountInr,
    'category': category,
    'description': description,
    'date': date.toIso8601String(),
    'type': type.name,
    'createdAt': createdAt.toIso8601String(),
  };

  factory FinancialTransaction.fromJson(
    Map<String, dynamic> json,
  ) => FinancialTransaction(
    id: json['id'] as String,
    amountInr: (json['amountInr'] as num?)?.toDouble() ?? 0.0,
    category: json['category'] as String? ?? 'Other',
    description: json['description'] as String? ?? '',
    date: DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.now(),
    type: TransactionType.values.firstWhere(
      (t) => t.name == json['type'],
      orElse: () => TransactionType.income,
    ),
    createdAt:
        DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
  );
}

/// Monthly financial breakdown computed deterministically.
class MonthlyBreakdown {
  const MonthlyBreakdown({
    required this.year,
    required this.month,
    required this.incomeInr,
    required this.expenseInr,
  });

  final int year;
  final int month;
  final double incomeInr;
  final double expenseInr;

  double get cashSurplusInr => incomeInr - expenseInr;
}

/// Programmed financial summary.
/// Note: Recorded cash surplus is distinct from accounting profit.
class FinancialSummary {
  const FinancialSummary({
    required this.totalIncomeInr,
    required this.totalExpenseInr,
    required this.cashSurplusInr,
    required this.transactionCount,
    required this.monthlyBreakdowns,
  });

  final double totalIncomeInr;
  final double totalExpenseInr;
  final double cashSurplusInr;
  final int transactionCount;
  final List<MonthlyBreakdown> monthlyBreakdowns;

  bool get isEmpty => transactionCount == 0;
}
