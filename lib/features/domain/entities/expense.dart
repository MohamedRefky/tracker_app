import 'package:equatable/equatable.dart';

class Expense extends Equatable {
  const Expense({
    required this.id,
    required this.amount,
    required this.date,
    required this.description,
  });
  final int id;
  final double amount;
  final String date;
  final String description;

  @override
  List<Object?> get props => [id, amount, date, description];
}
