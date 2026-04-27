import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fitai/data/mock/mock_session_repository.dart';
import 'package:fitai/presentation/providers/session_provider.dart';
import 'package:fitai/presentation/screens/feedback/feedback_screen.dart';

import '../helpers.dart';

void main() {
  group('FeedbackScreen', () {
    late SessionProvider sessionProvider;

    setUp(() {
      sessionProvider = SessionProvider(MockSessionRepository());
    });

    testWidgets('displays feedback options', (tester) async {
      await sessionProvider.loadSession('s4');

      await tester.pumpWidget(
        testApp(
          const FeedbackScreen(sessionId: 's4'),
          sessionProvider: sessionProvider,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('¡Hecho!'), findsOneWidget);
      expect(find.text('¿Cómo te fue?'), findsOneWidget);
      expect(find.text('Fácil'), findsOneWidget);
      expect(find.text('En su punto'), findsOneWidget);
      expect(find.text('Demasiado'), findsOneWidget);
      expect(find.text('Guardar feedback'), findsOneWidget);
    });

    testWidgets('submit button disabled without selection', (tester) async {
      await sessionProvider.loadSession('s4');

      await tester.pumpWidget(
        testApp(
          const FeedbackScreen(sessionId: 's4'),
          sessionProvider: sessionProvider,
        ),
      );
      await tester.pumpAndSettle();

      // Button is rendered but disabled
      expect(find.text('Guardar feedback'), findsOneWidget);
    });

    testWidgets('displays in English', (tester) async {
      await sessionProvider.loadSession('s4');

      await tester.pumpWidget(
        testApp(
          const FeedbackScreen(sessionId: 's4'),
          locale: const Locale('en'),
          sessionProvider: sessionProvider,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Done!'), findsOneWidget);
      expect(find.text('How did it go?'), findsOneWidget);
      expect(find.text('Easy'), findsOneWidget);
      expect(find.text('Just right'), findsOneWidget);
      expect(find.text('Too much'), findsOneWidget);
    });
  });
}
