import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key}); 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Лабораторна 2 - Розробити застосунок для відстеження особистих витрат')),
        body: const ExpenseForm(),
      ),
    );
  }
}
class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key});
  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}
class _ExpenseFormState extends State<ExpenseForm> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final List<String> _expensesList = [];
  double _totalSum = 0.0;
  void _handleAddExpense() {
    String title = _titleController.text;
    double amount = double.tryParse(_amountController.text) ?? 0.0;
    if (title.isNotEmpty && amount > 0) {
      setState(() {
        _expensesList.add('$title — $amount грн');
        _totalSum = _totalSum + amount;
      });

      _titleController.clear();
      _amountController.clear();
    }
  }
  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Що купили?'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _amountController,
            decoration: const InputDecoration(labelText: 'Скільки коштує (грн)'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: _handleAddExpense,
            child: const Text('Додати у список'),
          ),
          const SizedBox(height: 25),
          Text(
            'Всього витрачено: $_totalSum грн', 
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: ListView.builder(
              itemCount: _expensesList.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    title: Text(_expensesList[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}