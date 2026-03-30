import 'package:hive/hive.dart';
import 'package:tracker_app/features/data/model/expense_model.dart';

import 'base_expense_local_datasource.dart';

class ExpenseLocalDataSource implements BaseExpenseLocalDataSource {
  final Box<ExpenseModel> expenseBox;

  ExpenseLocalDataSource(this.expenseBox);

  @override
  Future<void> addExpense(ExpenseModel expense) async {
    await expenseBox.add( expense);
  }

 @override
Future<void> deleteExpense(int key) async {
  await expenseBox.delete(key);
}

  @override
  Future<List<ExpenseModel>> getExpenses() async {
    return expenseBox.values.toList();
  }

  @override
  Future<double> getTotalExpenses() async {
    final expenses = expenseBox.values.toList();
    final total = expenses.fold<double>(
      0,
      (total, expense) => total + expense.amount,
    );
    return total;
  }
  
   @override
  Future<List<int>> getKeys() async {
    return expenseBox.keys.cast<int>().toList();
  }
}
