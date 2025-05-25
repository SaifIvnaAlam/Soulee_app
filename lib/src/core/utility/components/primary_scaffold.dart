import 'package:flutter/material.dart';

class PrimaryScaffold extends StatelessWidget {
  PrimaryScaffold({super.key, required this.body, this.scaffoldPadding = 20});

  double scaffoldPadding;
  Widget body;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Padding(padding: EdgeInsets.symmetric(horizontal: scaffoldPadding), child: body)),
    );
  }
}
