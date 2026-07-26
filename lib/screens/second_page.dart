import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../widgets/counter_card.dart';
import '../widgets/custom_button.dart';

class SecondPage extends StatefulWidget {
  final int Function() getCounter;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onReset;

  const SecondPage({
    super.key,
    required this.getCounter,
    required this.onIncrease,
    required this.onDecrease,
    required this.onReset,
  });

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  void refresh(VoidCallback action) {
    action();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final counter = widget.getCounter();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Reset Page"),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 500,
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Counter Control",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Manage your counter here.",
                  style: TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 25),

                CounterCard(counter: counter),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () => refresh(widget.onReset),
                    icon: const Icon(Icons.restart_alt),
                    label: const Text("Reset Counter"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.reset,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                CustomButton(
                  text: "Back to Home",
                  icon: Icons.arrow_back,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}