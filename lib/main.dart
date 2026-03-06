import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ExpensesHomePage(),
    );
  }
}

/// Part A - Home Screen with "Add" button
class ExpensesHomePage extends StatefulWidget {
  const ExpensesHomePage({super.key});

  @override
  State<ExpensesHomePage> createState() => _ExpensesHomePageState();
}

class _ExpensesHomePageState extends State<ExpensesHomePage> {
  // List to store expense titles
  final List<String> _expenses = [];

  /// Navigate to AddExpensePage and receive the result
  Future<void> _navigateToAddExpense() async {
    final title = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => const AddExpensePage()),
    );

    // If we got a result back (not null), show the SnackBar
    if (title != null && title.isNotEmpty) {
      setState(() {
        _expenses.add(title);
      });

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Added: $title')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Part A - Add button in AppBar
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _navigateToAddExpense,
            tooltip: 'Add Expense',
          ),
        ],
      ),
      body: _expenses.isEmpty
          ? const Center(
              child: Text(
                'No expenses yet.\nTap + to add an expense.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: _expenses.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.attach_money),
                  title: Text(_expenses[index]),
                );
              },
            ),
      // Part A - Alternative: FloatingActionButton
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddExpense,
        tooltip: 'Add Expense',
        child: const Icon(Icons.add),
      ),
    );
  }
}

/// Part B - Add Expense Screen with TextField and Save button
class AddExpensePage extends StatefulWidget {
  const AddExpensePage({super.key});

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final TextEditingController _titleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  /// Save the expense and return to Home
  void _saveExpense() {
    final title = _titleController.text.trim();

    // Part B - Validation: If empty, show error message
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter an expense title'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Part B - Return data back to Home using Navigator.pop
    Navigator.pop(context, title);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Expense'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Part B - TextField for expense title
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Expense title',
                border: OutlineInputBorder(),
                hintText: 'Enter expense title',
              ),
              textCapitalization: TextCapitalization.sentences,
              onSubmitted: (_) => _saveExpense(),
            ),
            const SizedBox(height: 24),
            // Part B - Save button
            ElevatedButton(
              onPressed: _saveExpense,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Save', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
