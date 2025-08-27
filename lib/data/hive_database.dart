import 'package:expense_tracker_app/models/expense_item.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HiveDatabase {
  // reference our box
  final _mybox = Hive.box('new_expense_database');

  //write data
  void saveData(List<ExpenseItem> allExpense) {
    /* 
    
    hive can only store string, intiger and datetime. Not custome object like ExpenseIteam.
    so lets convert expenseItem object into types that can be store in our db

    allExpense =

    [
    
     ExpenseItem( name/ amount / dateTime)
     ....
    ]
    
    ->
    [ name, amount, dateTime ],
    .......
    
    */
    List<List<dynamic>> allExpenseFormatted = [];
    for (var expense in allExpense) {
      //lets convert each expenseItem into a list of storable types
      List<dynamic> expenseFormated = [
        expense.name,
        expense.amount,
        expense.dateTime,
      ];
      allExpenseFormatted.add(expenseFormated);
    }

    //finally we can store data in our database
    _mybox.put('ALL_EXPENSES', allExpenseFormatted);
  }

  //read data
  List<ExpenseItem> readData() {
    /* 
    
    Data is stored in Hive as a list of Strings + dateTime
    so lets convert our saved data into ExpenseItems object

    saveData =
    [
      [name, amount, dateTime],
      ....
    ]

    ->

    [

    ExpenseItem ( name/ amount / dateTime ),
    ...
    ]
    
    */

    List savedExpenses = _mybox.get('ALL_EXPENSES') ?? [];
    List<ExpenseItem> allExpenses = [];

    for (int i = 0; i < savedExpenses.length; i++) {
      //collect individual expxense data
      String name = savedExpenses[i][0];
      String amount = savedExpenses[i][1];
      DateTime dateTime = savedExpenses[i][2];

      // create expense item
      ExpenseItem expense = ExpenseItem(
        name: name,
        amount: amount,
        dateTime: dateTime,
      );

      //add expense to overall list of expenses
      allExpenses.add(expense);
    }
    return allExpenses;
  }
}
