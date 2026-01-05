import 'package:expense_tracker/services/AccountServices.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/services/TransactionServices.dart';

class TransactionPage extends StatefulWidget {

  String user;
  int balance;
  VoidCallback onSaved;
  TransactionPage({super.key,required this.user, required this.balance, required this.onSaved});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  // 0 = Income, 1 = Expense
  int _selectedType = 1; 
  final _amountController = TextEditingController();
  final _descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Transaction")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Toggle Switch
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedType = 0),
                    child: _TypeCard(
                      label: "Income", 
                      isSelected: _selectedType == 0, 
                      color: Colors.green
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedType = 1),
                    child: _TypeCard(
                      label: "Expense", 
                      isSelected: _selectedType == 1, 
                      color: Colors.redAccent
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            
            // Amount Input
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Amount",
                prefixText: "\$ ",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),

            // Description Input
            TextField(
              controller: _descController,
              decoration: InputDecoration(
                labelText: "Description (e.g. Coffee)",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            
            const Spacer(),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: FilledButton(
                onPressed: () async{
                  String? type;
                  if(_selectedType == 1){
                    type = 'Expense';
                  }else{
                    type = 'Income';
                  }
                  TransactionServices.insertTransaction(widget.user, type, int.parse(_amountController.text), _descController.text, widget.balance);
                  widget.onSaved();
                  print("Balance refreshed...");
                  if(context.mounted){
                    Navigator.pop(context);
                  }
                },
                child: const Text("Save Transaction", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Helper widget for the Income/Expense cards
class _TypeCard extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Color color;

  const _TypeCard({required this.label, required this.isSelected, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
        border: Border.all(
          color: isSelected ? color : Colors.grey.shade300,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? color : Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}