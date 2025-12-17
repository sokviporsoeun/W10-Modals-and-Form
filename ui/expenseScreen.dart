import 'package:flutter/material.dart';
import '../model/expense_model.dart';
import './expenseForm.dart';
import './expenseItem.dart';
class Expenses extends StatefulWidget {
  final List<Expense> expenses;
  const Expenses({required this.expenses, super.key});

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {
  List<Expense> _registeredExpenses = [];
  bool get isListEmpty => _registeredExpenses.isEmpty ? true : false;

  @override
  void initState(){
    super.initState();
    _registeredExpenses = widget.expenses;
  }
    
  void onAddPress() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ExpenseForm(onPressCreate: (expense){
        setState(() {
          _registeredExpenses.add(expense);
        });
      },),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("The-Best Expenses App", style: TextStyle(fontWeight: FontWeight.bold)) ,
        actions: <Widget>[
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: IconButton( 
              icon: Icon(Icons.add),
              onPressed: () {
                onAddPress();
              },
            ),
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: isListEmpty ? 
              Align(
                alignment: Alignment.bottomCenter,
                child: Text("No expenses found. Start adding some!"),
              ) 
              : 
              ListView.builder(
                  itemCount: _registeredExpenses.length,
                  itemBuilder: (context, index){
                    return Dismissible(
                      key: ValueKey(_registeredExpenses[index].id), 
                      child: ExpenseItem(expense: _registeredExpenses[index]),
                      onDismissed: (direction) {
                        final Expense removedExpense = _registeredExpenses[index];
                        setState(() {
                          _registeredExpenses.removeAt(index);
                        });
                        ScaffoldMessenger.of(context)
                          ..clearSnackBars()
                          ..showSnackBar(
                          SnackBar(
                            duration: Duration(seconds: 3),
                            content: Text("Expense deleted"),
                            action: SnackBarAction(
                              label: 'Undo',
                              onPressed: () {
                                setState(() {
                                  _registeredExpenses.insert(index, removedExpense);
                                });
                              },
                            ),
                          )
                        );
                      },
                    );
                  }
                ),
            )
          ],
        ),
      )
    );
  }


}