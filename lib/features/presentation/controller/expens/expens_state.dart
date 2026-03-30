part of 'expens_cubit.dart';

abstract class ExpenseState extends Equatable {
  const ExpenseState();

  @override
  List<Object> get props => [];
}

// الحالة الابتدائية
class ExpenseInitial extends ExpenseState {}

// تحميل البيانات
class ExpenseLoading extends ExpenseState {}

// البيانات جاهزة
class ExpenseLoaded extends ExpenseState {
  final List<ExpenseWithKey> expenses;
  final double total;
  const ExpenseLoaded({required this.expenses, required this.total});

  @override
  List<Object> get props => [expenses, total];
}

// خطأ
class ExpenseError extends ExpenseState {
  final String message;

  const ExpenseError(this.message);

  @override
  List<Object> get props => [message];
}
