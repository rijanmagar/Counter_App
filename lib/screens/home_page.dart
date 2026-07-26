import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../widgets/action_button.dart';
import '../widgets/counter_card.dart';
import '../widgets/custom_button.dart';
import 'second_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int counter = 0;

  void increaseCounter() {
    setState(() {
      counter++;
    });
  }

  void decreaseCounter() {
    setState(() {
      counter--;
    });
  }

  void resetCounter() {
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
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
                  "Counter App",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  " Welcome to Counter App!",
                  style: TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Increase or decrease the counter using the buttons below.",
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                CounterCard(counter: counter),

                const SizedBox(height: 25),

                Row(
                  children: [
                    ActionButton(
                      text: "Decrease",
                      icon: Icons.remove,
                      color: AppColors.decrease,
                      onPressed: decreaseCounter,
                    ),
                    const SizedBox(width: 15),
                    ActionButton(
                      text: "Increase",
                      icon: Icons.add,
                      color: AppColors.increase,
                      onPressed: increaseCounter,
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                CustomButton(
                  text: "Go to Reset Page",
                  icon: Icons.arrow_forward,
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SecondPage(
                          getCounter: () => counter,
                          onIncrease: increaseCounter,
                          onDecrease: decreaseCounter,
                          onReset: resetCounter,
                        ),
                      ),
                    );

                    setState(() {});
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