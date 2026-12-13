import 'package:flutter/material.dart';

class InvestmentStepLayout extends StatelessWidget {
  const InvestmentStepLayout({
    required this.children,
    required this.bottomButton,
    super.key,
  });

  final List<Widget> children;
  final Widget bottomButton;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: SafeArea(
          top: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: children,
                  ),
                ),
              ),
              Padding(padding: const EdgeInsets.all(16), child: bottomButton),
            ],
          ),
        ),
      ),
    );
  }
}
