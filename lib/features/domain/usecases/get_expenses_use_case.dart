import 'package:tracker_app/features/domain/repository/base_expense_repository.dart';
import 'package:tracker_app/features/presentation/controller/expens/expens_cubit.dart';

class GetExpensesUseCase {
  final BaseExpenseRepository repository;
  GetExpensesUseCase(this.repository);

 
  Future<List<ExpenseWithKey>> call() async {
    return repository.getExpensesWithKey(); // مهم جداً
  }
}

