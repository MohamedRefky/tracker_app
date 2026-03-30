import 'package:tracker_app/features/domain/entities/expense.dart';
import 'package:tracker_app/features/presentation/controller/expens/expens_cubit.dart';

abstract class BaseExpenseRepository {
  Future<List<Expense>> getExpenses();
  Future<List<ExpenseWithKey>> getExpensesWithKey();
  Future<void> addExpense(Expense expense);

  Future<void> deleteExpense(int id);
  Future<double> getTotalExpenses();
}
