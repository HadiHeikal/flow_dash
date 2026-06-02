import 'package:flow_dash/features/home/views/layout_builder.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilderWidget(),
    );
  }
}

