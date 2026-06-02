import 'package:flutter/material.dart';

import '../features/home/views/home_view.dart';
class FlowDashRoot extends StatelessWidget {
  const FlowDashRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: 'home_view',
      routes: {
        'home_view' : (context) => HomeView(),
      } ,
    );
  }
}
