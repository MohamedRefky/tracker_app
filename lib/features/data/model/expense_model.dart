import 'package:hive/hive.dart';
import 'package:tracker_app/features/domain/entities/expense.dart';

part 'expense_model.g.dart';

@HiveType(typeId: 0)
class ExpenseModel extends Expense {
  const ExpenseModel({
    required this.id,
    required this.amount,
    required this.date,
    required this.description,
  }) : super(id: id, amount: amount, date: date, description: description);
  @HiveField(0)
  @override
  final int id;

  @HiveField(1)
  @override
  final double amount;

  @HiveField(2)
  @override
  final String date;

  @HiveField(3)
  @override
  final String description;
  factory ExpenseModel.fromJson(Map<String, dynamic> json) {
    return ExpenseModel(
      id: json['id'],
      amount: json['amount'],
      date: json['date'],
      description: json['description'],
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'date': date,
      'description': description,
    };
  }
}
