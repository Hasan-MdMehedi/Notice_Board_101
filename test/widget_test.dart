import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/presentation/widgets/message_view.dart';

void main() {
  testWidgets('error MessageView shows text and calls Retry', (tester) async {
    var retried = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: MessageView(
            icon: Icons.warning_amber_rounded,
            isError: true,
            title: "Couldn't load notices",
            message: 'Check your connection and try again.',
            actionLabel: 'Retry',
            onAction: () => retried = true,
          ),
        ),
      ),
    );

    expect(find.text("Couldn't load notices"), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(retried, isTrue);
  });
}
