import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Portfolio builder')),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  'Build an example portfolio',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Explore your attitude to risk, choose a fictional portfolio '
                  'and decide how to allocate an example investment.',
                ),
                const SizedBox(height: 24),
                const Text(
                  'This is an educational simulation using fictional data. '
                  'No money will be invested. It is not financial advice.',
                ),
                const SizedBox(height: 24),
                // Enabled when the investment shell and its routes are added.
                const FilledButton(
                  onPressed: null,
                  child: Text('Start investment journey'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
