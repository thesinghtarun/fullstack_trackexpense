import 'package:flutter/material.dart';
import 'package:frontendtrackexpense/const/privacy_policy_const.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("FAQs"), backgroundColor: Colors.transparent),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "1.What is Track Expense",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 5),
              Text(whoAreWe),
              SizedBox(height: 15),
              Text(
                "2.The problem which we are solving",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 5),
              Text(thePrblmWeWillSolve),
              SizedBox(height: 15),
              Text(
                "3.How can we help you",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 5),
              Text(howDoWeHelp),
              SizedBox(height: 15),
              Text(
                "4.How do we solve the problem",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 5),
              Text(whatWillWeDo),
              SizedBox(height: 15),
              Text(
                "5.Expense Tracking",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 5),
              Text(extraFunctioanlity),
              // Text(data)
            ],
          ),
        ),
      ),
    );
  }
}
