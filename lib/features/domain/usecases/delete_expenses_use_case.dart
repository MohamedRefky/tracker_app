import 'package:tracker_app/features/domain/repository/base_expense_repository.dart';

class DeleteExpensesUseCase {
  final BaseExpenseRepository repository;
  DeleteExpensesUseCase(this.repository);
  Future<void> call(int id) {
    return repository.deleteExpense(id);
  }
}
