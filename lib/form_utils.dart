import 'package:flutter/material.dart';

/// Scrolls to the first invalid field in the form.
Future<void> validateAndScrollToError({
  required GlobalKey<FormState> formKey,
  required List<GlobalKey<FormFieldState>> fieldKeys,
  Duration scrollDuration = const Duration(milliseconds: 300),
  Curve scrollCurve = Curves.easeInOut,
}) async {
  final formState = formKey.currentState!;
  if (formState.validate()) return;

  await Future.delayed(const Duration(milliseconds: 100));

  for (final key in fieldKeys) {
    final context = key.currentContext;
    final state = key.currentState;
    if (context != null &&
        state != null &&
        state is FormFieldState &&
        state.hasError) {
      Scrollable.ensureVisible(
        context,
        duration: scrollDuration,
        curve: scrollCurve,
        alignment: 0.2,
      );
      break;
    }
  }
}
