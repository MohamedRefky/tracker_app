import 'package:tracker_app/features/data/model/expense_model.dart';

abstract class BaseExpenseLocalDataSource {
  Future<List<ExpenseModel>> getExpenses();
  Future<void> addExpense(ExpenseModel expense);
  Future<void> deleteExpense(int id);
  Future<double> getTotalExpenses();
    Future<List<int>> getKeys();
}
