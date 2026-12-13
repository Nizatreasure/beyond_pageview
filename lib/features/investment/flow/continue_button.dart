import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routing/app_route.dart';
import '../../../l10n/generated/app_localizations.dart';

class ContinueButton extends StatefulWidget {
  const ContinueButton({
    required this.nextStep,
    required this.onSave,
    super.key,
  });

  final AppRoute nextStep;
  final bool Function()? onSave;

  @override
  State<ContinueButton> createState() => _ContinueButtonState();
}

class _ContinueButtonState extends State<ContinueButton> {
  bool _opening = false;

  Future<void> _continue() async {
    // A second tap can arrive before Flutter redraws the disabled button.
    if (_opening || widget.onSave?.call() != true) return;

    setState(() => _opening = true);
    FocusScope.of(context).unfocus();
    try {
      await context.pushNamed<void>(widget.nextStep.name);
    } finally {
      if (mounted) setState(() => _opening = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: _opening || widget.onSave == null ? null : _continue,
      child: Text(AppLocalizations.of(context).continueLabel),
    );
  }
}
