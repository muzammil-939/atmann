import 'package:flutter/material.dart';

import 'atmann_appbar.dart';

class AtmannScaffold extends StatelessWidget {
  final Widget child;

  const AtmannScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: const AtmannDrawer(),
      appBar: AtmannAppBar(),
      body: child,
    );
  }
}
