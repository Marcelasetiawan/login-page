import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: Color.fromRGBO(143, 148, 251, .6),
      ),
      body: Center(
        child: Text(
          "Welcome to Dashboard",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}