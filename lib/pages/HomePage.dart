import 'package:expense_tracker/model/Account.dart';
import 'package:expense_tracker/pages/HistoryPage.dart';
import 'package:expense_tracker/pages/TransactionPage.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/services/AccountServices.dart';

class HomePage extends StatefulWidget {
  
  final String username;
  HomePage({super.key,required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<int> _balance;

  @override
  void initState() {
    super.initState();
    _balance = AccountServices.getBalance(widget.username);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: FutureBuilder(
        future: _balance,
        builder: (context, snapshot) {
          int balance = snapshot.data ?? 0;
          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Balance Card
                const Text(
                  "Current Balance",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 10),
                Text(
                  "\$ $balance",
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 60),
          
                // Navigation Buttons
                _MenuButton(
                  icon: Icons.add,
                  label: "Add Transaction",
                  color: Colors.black87,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => TransactionPage(
                          user:widget.username,
                          balance:balance,
                          onSaved: (){
                            setState(() {
                              _balance = AccountServices.getBalance(widget.username);
                            });
                          }
                        )
                      ),
                    );
                  
                    
                  },
                ),
                const SizedBox(height: 20),
                _MenuButton(
                  icon: Icons.history,
                  label: "View History",
                  color: Colors.teal,
                  isOutlined: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HistoryPage(username:widget.username)),
                    );
                  },
                ),
              ],
            ),
          );
        }
      ),
    );
  }
}

// Custom widget for the Big Buttons to keep code clean
class _MenuButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
  final bool isOutlined;

  const _MenuButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = Colors.black,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: isOutlined
          ? OutlinedButton.icon(
              onPressed: onTap,
              icon: Icon(icon, color: color),
              label: Text(label, style: TextStyle(color: color, fontSize: 18)),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: color),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            )
          : ElevatedButton.icon(
              onPressed: onTap,
              icon: Icon(icon, color: Colors.white),
              label: Text(label, style: const TextStyle(color: Colors.white, fontSize: 18)),
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
    );
  }
}