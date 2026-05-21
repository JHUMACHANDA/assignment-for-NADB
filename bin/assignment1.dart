import 'dart:io';

void main() {

  stdout.write("Enter income: ");
  double income = double.parse(stdin.readLineSync()!);


  stdout.write("How many expenses ");
  int n = int.parse(stdin.readLineSync()!);

  double totalExpenses = 0;


  for (int i = 0; i < n; i++) {
    stdout.write("Enter expense ${i + 1} : ");
    String? input = stdin.readLineSync();


    double expense = double.tryParse(input ?? "") ?? 0;
    totalExpenses += expense;
  }


  double remaining = income - totalExpenses;
  double savingsPercent = (remaining / income) * 100;


  print("\n Finance Summary");
  print("Income: \$${income}");
  print("Total Expenses: \$${totalExpenses}");
  print("Remaining Balance: \$${remaining}");
  print("Savings Percentage: ${savingsPercent.toStringAsFixed(2)}%");
}