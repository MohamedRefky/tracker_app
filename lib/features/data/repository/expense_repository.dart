import 'package:tracker_app/features/data/datasource/base_expense_local_datasource.dart';
import 'package:tracker_app/features/data/model/expense_model.dart';
import 'package:tracker_app/features/domain/entities/expense.dart';
import 'package:tracker_app/features/domain/repository/base_expense_repository.dart';
import 'package:tracker_app/features/presentation/controller/expens/expens_cubit.dart';

class ExpenseRepository extends BaseExpenseRepository {
  final BaseExpenseLocalDataSource localDataSource;

  ExpenseRepository(this.localDataSource);

  @override
  Future<void> addExpense(Expense expense) async {
    final model = ExpenseModel(
      id: expense.id,
      amount: expense.amount,
      date: expense.date,
      description: expense.description,
    );
    await localDataSource.addExpense(model);
  }

  @override
  Future<void> deleteExpense(int hiveKey) async {
    await localDataSource.deleteExpense(hiveKey);
  }

  @override
  Future<List<Expense>> getExpenses() async {
    final models = await localDataSource.getExpenses();
    return models; // Model يرث Entity
  }

  @override
  Future<double> getTotalExpenses() async {
    return await localDataSource.getTotalExpenses();
  }

  // ✅ النسخة الصحيحة: جلب expenses مع Hive keys
  @override
Future<List<ExpenseWithKey>> getExpensesWithKey() async {
  final expenses = await localDataSource.getExpenses();
  final keys = await localDataSource.getKeys();
  return List.generate(
    expenses.length,
    (i) => ExpenseWithKey(key: keys[i], expense: expenses[i]),
  );
}
}
