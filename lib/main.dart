import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tracker_app/features/domain/usecases/add_expense_use_case.dart';
import 'package:tracker_app/features/domain/usecases/delete_expenses_use_case.dart';
import 'package:tracker_app/features/domain/usecases/get_expenses_use_case.dart';
import 'package:tracker_app/features/presentation/controller/expens/expens_cubit.dart';
import 'package:tracker_app/features/presentation/screens/onboarding/onboarding_screen.dart';

import 'features/data/datasource/expense_local_datasource.dart';
import 'features/data/model/expense_model.dart';
import 'features/data/repository/expense_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ExpenseModelAdapter());
  final expenseBox = await Hive.openBox<ExpenseModel>('expenses');

  final localDataSource = ExpenseLocalDataSource(expenseBox);
  final repository = ExpenseRepository(localDataSource);

  final getExpensesUseCase = GetExpensesUseCase(repository);
  final addExpenseUseCase = AddExpenseUseCase(repository);
  final deleteExpenseUseCase = DeleteExpensesUseCase(repository);

  runApp(
    MyApp(
      cubit: ExpenseCubit(
        getExpensesUseCase: getExpensesUseCase,
        addExpenseUseCase: addExpenseUseCase,
        deleteExpenseUseCase: deleteExpenseUseCase,
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final ExpenseCubit cubit;
  const MyApp({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: MaterialApp(

        debugShowCheckedModeBanner: false,
        title: 'Expenses Tracker',
        themeMode: ThemeMode.dark,
        darkTheme: ThemeData(
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF0B0F0D),
            elevation: 0,
          ),
          scaffoldBackgroundColor: Color(0xFF0B0F0D)),
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const OnboardingSceen(),
      ),
    );
  }
}
