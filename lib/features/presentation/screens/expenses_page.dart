import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tracker_app/features/presentation/controller/expens/expens_cubit.dart';
import 'package:tracker_app/features/presentation/screens/add_expense_dialog.dart';

class ExpensesPage extends StatelessWidget {
  const ExpensesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ExpenseCubit>();
    cubit.fetchExpenses();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daily Expenses',
          style: TextStyle(color: Color(0xFFA3E2C0)),
        ),
      ),
      body: BlocBuilder<ExpenseCubit, ExpenseState>(
        builder: (context, state) {
          if (state is ExpenseLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ExpenseLoaded) {
            final expenses = state.expenses;
            final total = state.total;
            if (expenses.isEmpty) {
              return const Center(
                child: Text(
                  'No expenses yet.',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              );
            }
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.only(left: 30),
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xFF1F5E44),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Total Expenses:',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            '\$${total.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Expanded(
                    child: ListView.builder(
                      itemCount: expenses.length,
                      itemBuilder: (context, index) {
                        final item = state.expenses[index]; // ExpenseWithKey
                        final expense = item.expense; // البيانات الحقيقية
                        final hiveKey = item.key;

                        return ListTile(
                          title: Text(
                            expense.description,
                            style: TextStyle(
                              color: Color(0xffe1e3df),
                              fontWeight: FontWeight.bold,
                              fontSize: 19,
                            ),
                          ),
                          subtitle: Text(
                            expense.date,
                            style: TextStyle(
                              color: Color(0xffC1C9C2),
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '\$${expense.amount.toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: Color(0xffE1E3DF),
                                  fontSize: 19,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Color.fromARGB(255, 18, 160, 101),
                                ),
                                onPressed: () {
                                  cubit.deleteExpense(
                                    hiveKey,
                                  ); // delete by hive key
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          } else if (state is ExpenseError) {
            return Center(child: Text('Error: ${state.message}'));
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromARGB(255, 13, 114, 72),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
        onPressed: () {
          showModalBottomSheet(
            backgroundColor: Color.fromARGB(255, 18, 21, 19),
            context: context,
            isScrollControlled: true,
            builder: (_) => const AddExpenseBottomSheet(),
          );
        },
      ),
    );
  }
}
