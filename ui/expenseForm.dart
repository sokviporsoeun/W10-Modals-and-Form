import 'package:flutter/material.dart';
import '../model/expense_model.dart';

class ExpenseForm extends StatefulWidget {
  final Function(Expense) onPressCreate;
  
  const ExpenseForm({
    required this.onPressCreate,
    super.key,
    });

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  ExpenseType selectedCategory = ExpenseType.food;

  DateTime? selectedDate;

  String get getDate => selectedDate == null ? "No date selected" : "${selectedDate!.toLocal()}".split(' ')[0];

  void onCreate(){
    final String title = _titleController.text;
    final double? amount = double.tryParse(_amountController.text);

    if (title.isEmpty) {
      showWarningDialog("Invalid input", "The title cannot be empty");
      return;
    }
    if (amount == null || amount <= 0) {
      showWarningDialog(
        "Invalid input","The amount should be a positive number",
      );
      return;
    }
    if(selectedDate == null){
      showWarningDialog(
        "Invalid input", "The date must selected"
      );
      return;
    }
    Expense expense = Expense(title: title, amount: amount, date: selectedDate!, type: selectedCategory);
    widget.onPressCreate(expense);
    Navigator.pop(context);
  }

  void showWarningDialog(String title, String message) {
    showDialog(
      context: context, builder: (ctx) => AlertDialog(title: Text(title),content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx), 
            child: Text("Okay")),
        ],
      ),
    );
  }
  void onCloseModal() {
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2015, 8),
      lastDate: DateTime(2101)
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          TextField(
            maxLength: 50,
            decoration: InputDecoration(labelText: "Title"),
            controller: _titleController,
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 150,
                child: TextField(
                  keyboardType: TextInputType.number,
                  controller: _amountController,
                  decoration: InputDecoration(labelText: "Amount", prefixText: "\$", ),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(getDate, style: TextStyle(fontSize: 16),),
                  IconButton(onPressed: () => selectDate(), icon: Icon(Icons.calendar_month, size: 30,))
                ],
              )
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DropdownButton(
                value: selectedCategory,
                items: ExpenseType.values.map((t)=>
                  DropdownMenuItem(value: t, child: Text(t.name.toUpperCase()))
                ).toList(), 
                onChanged: (expenseType) {
                  setState(() {
                    selectedCategory = expenseType!;
                  });
                }
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: onCloseModal,
                    child: Text("Cancel"),
                  ),
                  SizedBox(width: 20),
                  FilledButton.tonal(
                    onPressed: onCreate,
                    child: Text("Save Expense"),
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}