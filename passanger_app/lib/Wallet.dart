import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class TransactionModel {
  final String title;
  final String date;
  final String time;
  final double amount;
  final double balance;
  final bool isCredit;

  TransactionModel({
    required this.title,
    required this.date,
    required this.time,
    required this.amount,
    required this.balance,
    required this.isCredit,
  });
}

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WalletProvider>();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back),
                  ),
                  Expanded(
                    child: Text(
                      "Wallet",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 40),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xFFFFF3E0),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Wallet Balance",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "Rs. ${provider.walletBalance.toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.account_balance_wallet,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<WalletProvider>().addMoney(500);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        "Add Money",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 8),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 16),
                children: [

                  // TODAY
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text("Today",
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600)),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: provider.todayList.length,
                      itemBuilder: (context, index) {
                        final txn = provider.todayList[index];
                        return Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(14),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(txn.title,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14)),
                                      SizedBox(height: 4),
                                      Text(
                                        "${txn.date} | ${txn.time}",
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        txn.isCredit
                                            ? "+ Rs.${txn.amount.toStringAsFixed(2)}"
                                            : "- Rs.${txn.amount.toStringAsFixed(2)}",
                                        style: TextStyle(
                                          color: txn.isCredit
                                              ? Colors.green
                                              : Colors.red,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        "Balance Rs.${txn.balance.toStringAsFixed(2)}",
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            if (index != provider.todayList.length - 1)
                              Divider(height: 1, color: Colors.grey.shade200),
                          ],
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 8),

                  // YESTERDAY
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text("Yesterday",
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600)),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: provider.yesterdayList.length,
                      itemBuilder: (context, index) {
                        final txn = provider.yesterdayList[index];
                        return Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(14),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(txn.title,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14)),
                                      SizedBox(height: 4),
                                      Text(
                                        "${txn.date} | ${txn.time}",
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        txn.isCredit
                                            ? "+ Rs.${txn.amount.toStringAsFixed(2)}"
                                            : "- Rs.${txn.amount.toStringAsFixed(2)}",
                                        style: TextStyle(
                                          color: txn.isCredit
                                              ? Colors.green
                                              : Colors.red,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        "Balance Rs.${txn.balance.toStringAsFixed(2)}",
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            if (index != provider.yesterdayList.length - 1)
                              Divider(height: 1, color: Colors.grey.shade200),
                          ],
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 8),

                  // 22 SEPTEMBER
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text("22 September 2023",
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600)),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: provider.sep22List.length,
                      itemBuilder: (context, index) {
                        final txn = provider.sep22List[index];
                        return Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.all(14),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(txn.title,
                                          style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14)),
                                      SizedBox(height: 4),
                                      Text(
                                        "${txn.date} | ${txn.time}",
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        txn.isCredit
                                            ? "+ Rs.${txn.amount.toStringAsFixed(2)}"
                                            : "- Rs.${txn.amount.toStringAsFixed(2)}",
                                        style: TextStyle(
                                          color: txn.isCredit
                                              ? Colors.green
                                              : Colors.red,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        "Balance Rs.${txn.balance.toStringAsFixed(2)}",
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            if (index != provider.sep22List.length - 1)
                              Divider(height: 1, color: Colors.grey.shade200),
                          ],
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WalletProvider extends ChangeNotifier {
  double walletBalance = 12000.00;

  List<TransactionModel> todayList = [
    TransactionModel(
      title: "Money Added to Wallet",
      date: "24 September",
      time: "7:30 AM",
      amount: 46964.88,
      balance: 12000.00,
      isCredit: true,
    ),
  ];

  List<TransactionModel> yesterdayList = [
    TransactionModel(
      title: "Booking No #34234",
      date: "23 September",
      time: "5:30 AM",
      amount: 500.00,
      balance: 11250.00,
      isCredit: false,
    ),
  ];

  List<TransactionModel> sep22List = [
    TransactionModel(
      title: "Refund for Booking #34234",
      date: "22 September",
      time: "7:30 AM",
      amount: 500.00,
      balance: 11250.00,
      isCredit: true,
    ),
    TransactionModel(
      title: "Booking #34234",
      date: "22 September",
      time: "7:30 AM",
      amount: 250.00,
      balance: 11250.00,
      isCredit: false,
    ),
    TransactionModel(
      title: "Booking #34234",
      date: "22 September",
      time: "7:30 AM",
      amount: 250.00,
      balance: 11250.00,
      isCredit: false,
    ),
    TransactionModel(
      title: "Booking #34234",
      date: "22 September",
      time: "7:30 AM",
      amount: 250.00,
      balance: 11250.00,
      isCredit: false,
    ),
  ];

  void addMoney(double amount) {
    walletBalance += amount;
    notifyListeners();
  }
}