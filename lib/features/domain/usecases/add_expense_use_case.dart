import 'package:tracker_app/features/domain/entities/expense.dart';
import 'package:tracker_app/features/domain/repository/base_expense_repository.dart';

class AddExpenseUseCase {
  final BaseExpenseRepository repository;

  AddExpenseUseCase(this.repository);

  Future<void> call(Expense expense) {
    return repository.addExpense(expense);
  }
}