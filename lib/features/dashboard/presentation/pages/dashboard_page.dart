import 'package:flutter/material.dart';

import '../../../../shared/core_imports.dart';

@RoutePage()
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Dashboard Page')));
  }
}
