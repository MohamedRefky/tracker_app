import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tracker_app/features/domain/entities/expense.dart';
import 'package:tracker_app/features/domain/usecases/add_expense_use_case.dart';
import 'package:tracker_app/features/domain/usecases/delete_expenses_use_case.dart';
import 'package:tracker_app/features/domain/usecases/get_expenses_use_case.dart';

part 'expens_state.dart';

// ✅ Class جديد لتخزين Hive key مع المصروف
class ExpenseWithKey {
  final int key; // Hive auto key
  final Expense expense;
  ExpenseWithKey({required this.key, required this.expense});
}

class ExpenseCubit extends Cubit<ExpenseState> {
  final GetExpensesUseCase getExpensesUseCase;
  final AddExpenseUseCase addExpenseUseCase;
  final DeleteExpensesUseCase deleteExpenseUseCase;

  ExpenseCubit({
    required this.getExpensesUseCase,
    required this.addExpenseUseCase,
    required this.deleteExpenseUseCase,
  }) : super(ExpenseInitial());

  // تحميل كل المصاريف + المجموع
  Future<void> fetchExpenses() async {
    emit(ExpenseLoading());
    try {
      // استرجاع المصاريف مع Hive keys
      final expensesWithKey = await getExpensesUseCase.call(); 
      final total = expensesWithKey.fold<double>(
        0,
        (sum, e) => sum + e.expense.amount,
      );
      emit(ExpenseLoaded(expenses: expensesWithKey, total: total));
    } catch (e) {
      emit(ExpenseError(e.toString()));
    }
  }

  // إضافة مصروف
  Future<void> addExpense(Expense expense) async {
    try {
      await addExpenseUseCase.call(expense);
      fetchExpenses(); // إعادة تحميل البيانات بعد الإضافة
    } catch (e) {
      emit(ExpenseError(e.toString()));
    }
  }

  // حذف مصروف باستخدام Hive key
  Future<void> deleteExpense(int hiveKey) async {
    try {
      await deleteExpenseUseCase.call(hiveKey);
      fetchExpenses(); // إعادة تحميل البيانات بعد الحذف
    } catch (e) {
      emit(ExpenseError(e.toString()));
    }
  }
}