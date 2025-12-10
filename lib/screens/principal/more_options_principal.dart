import 'package:flutter/material.dart';

class MoreOptionsPrincipal extends StatelessWidget {
  final Map<String, dynamic>? args; // Added parameter

  const MoreOptionsPrincipal({
    super.key,
    this.args, // Added to constructor
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("More Options")),
      body: Center(
        child: Text("Options Arguments: $args"),
      ),
    );
  }
}