import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class LayoutBuilderWidget extends StatelessWidget {
  const LayoutBuilderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context,constrains){
          if(constrains.maxWidth <=500){
            return const MobileLayout();
          }
          else{
            return const DesktopLayout();
          }
        }
    );
  }
}


class DesktopLayout extends StatelessWidget {
  const DesktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) {
              return Container(
                height: 50,
                margin: const EdgeInsets.all(5),
                alignment: Alignment.center,
                decoration: const BoxDecoration(color: Colors.teal),
                child: Text('box number $index'),
              );
            },
          ),
        ),
        const Gap(50),
        Expanded(
          child: ListView.builder(
            itemCount: 10,
            itemBuilder: (context, index) {
              return Container(
                height: 50,
                margin: const EdgeInsets.all(5),
                alignment: Alignment.center,
                decoration: const BoxDecoration(color: Colors.redAccent),
                child: Text('box number $index'),
              );
            },
          ),
        ),
      ],
    );
  }
}


class MobileLayout extends StatelessWidget {
  const MobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildCard(Colors.blue),
          _buildCard(Colors.teal),
          _buildCard(Colors.redAccent),
        ],
      ),
    );
  }

  Widget _buildCard(Color color) {
    return Container(
      height: 150,
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
