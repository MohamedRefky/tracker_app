import 'package:tracker_app/features/domain/repository/base_expense_repository.dart';

class GetTotalExpensesUseCase {
  final BaseExpenseRepository repository;
  GetTotalExpensesUseCase(this.repository);
  Future<double> call() async {
    final expenses = await repository.getExpenses();

    double total = 0;

    for (final expense in expenses) {
      total += expense.amount;
    }

    return total;
  }
}
