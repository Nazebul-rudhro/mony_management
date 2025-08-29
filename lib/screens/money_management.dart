import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widget/buid_money_card.dart';

class MoneyManagement extends StatefulWidget {
  const MoneyManagement({super.key});

  @override
  State<StatefulWidget> createState() {
    return MoneyManagementState();
  }
}

class MoneyManagementState extends State<MoneyManagement> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Map<String, dynamic>> _earning = [];
  List<Map<String, dynamic>> _expance = [];

  double get totalEarning => _earning.fold(0, (sum, item)=>sum+item["amount"]);
  double get totalexpance => _expance.fold(0, (sum, item)=> sum+item["amount"]);
  double get totalblance => totalEarning - totalexpance;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  void _AddEntry(String title, double amount, DateTime date, bool isEarning) {
    setState(() {
      if (!isEarning && amount > totalblance) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Expense cannot exceed current balance!"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }





      if (isEarning) {
        _earning.add({
          "title": title,
          "amount": amount,
          "date": date,
          "isEarning": isEarning,
        });
      } else {
        _expance.add({
          "title": title,
          "amount": amount,
          "date": date,
          "isEarning": isEarning,
        });
      }
    });
  }

  void _showForm(BuildContext context, {required bool isEarning}) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isEarning ? "Add Earning" : "Expense",
                style: TextStyle(
                  fontSize: 28,
                  color: isEarning ? Colors.green : Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  hintText: "Title",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                keyboardType: TextInputType.number,
                controller: _amountController,
                decoration: InputDecoration(
                  hintText: "Amount",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_titleController.text.isEmpty || _amountController.text.isEmpty) return;

                    _AddEntry(
                      _titleController.text,
                      double.parse(_amountController.text),
                      DateTime.now(),
                      isEarning,
                    );

                    _titleController.clear();
                    _amountController.clear();
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isEarning ? Colors.green : Colors.redAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(isEarning ? "Add Earning" : "Expense"),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  void _ShowBttomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(40.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _showForm(context, isEarning: true);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: Text("Earning Button"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _showForm(context, isEarning: false);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                ),
                child: Text("Expense Button"),
              )
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(
          "Money Management",
          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(icon: Icon(Icons.arrow_upward, color: Colors.white), text: "Earning"),
            Tab(icon: Icon(Icons.arrow_downward, color: Colors.white), text: "Expense"),
          ],
        ),
      ),
      body: Column(
        children: [
          Row(
            children: [
              BuildMoneyCard(title: 'Earning', value: totalEarning, color: Colors.green),
              BuildMoneyCard(title: 'Expense', value: totalexpance, color: Colors.redAccent),
              BuildMoneyCard(title: 'Balance', value: totalblance, color: Colors.blueAccent),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                buildEarning(_earning, true),
                buildEarning(_expance, false),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _ShowBttomSheet(context),
        backgroundColor: Colors.teal,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

Widget buildEarning(List<Map<String, dynamic>> list, bool isEarning) {
  return ListView.builder(
    itemCount: list.length,
    itemBuilder: (context, index) {
      final item = list[index];
      return Card(
        child: ListTile(
          leading: CircleAvatar(
            child: Icon(
              isEarning ? Icons.arrow_upward : Icons.arrow_downward,
              color: isEarning ? Colors.green : Colors.redAccent,
            ),
          ),
          title: Text(item['title'].toString()),
          subtitle: Text(item['date'].toString().split(' ')[0]),
          trailing: Text(item['amount'].toString()),
        ),
      );
    },
  );
}
