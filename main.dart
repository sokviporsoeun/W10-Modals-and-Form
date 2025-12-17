import 'package:flutter/material.dart';
import 'data/expense.dart';
import 'ui/expenseScreen.dart';

void main(){
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Expenses(expenses: expenses)
    )
  );
}







