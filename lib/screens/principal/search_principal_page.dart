import 'package:flutter/material.dart';

class SearchPrincipalPage extends StatelessWidget {
  const SearchPrincipalPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: const Center(child: Text('Principal Search Page')),
    );
  }
}