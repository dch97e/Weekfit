import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fitai/core/widgets/app_logo.dart';

import '../helpers.dart';

void main() {
  group('AppLogo', () {
    testWidgets('small renders an SVG', (tester) async {
      await tester.pumpWidget(testApp(const AppLogo.small()));
      await tester.pumpAndSettle();

      expect(find.byType(SvgPicture), findsOneWidget);
    });

    testWidgets('medium renders an SVG', (tester) async {
      await tester.pumpWidget(testApp(const AppLogo.medium()));
      await tester.pumpAndSettle();

      expect(find.byType(SvgPicture), findsOneWidget);
    });

    testWidgets('large renders an SVG', (tester) async {
      await tester.pumpWidget(testApp(const AppLogo.large()));
      await tester.pumpAndSettle();

      expect(find.byType(SvgPicture), findsOneWidget);
    });

    testWidgets('has semantic label for accessibility', (tester) async {
      await tester.pumpWidget(testApp(const AppLogo.medium()));
      await tester.pumpAndSettle();

      final semantics = find.bySemanticsLabel('WeekFit logo');
      expect(semantics, findsOneWidget);
    });

    testWidgets('wordmark variant renders', (tester) async {
      await tester.pumpWidget(testApp(const AppLogo.wordmark()));
      await tester.pumpAndSettle();

      expect(find.byType(SvgPicture), findsOneWidget);
    });

    testWidgets('renders centered in a Column', (tester) async {
      await tester.pumpWidget(testApp(
        const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(child: AppLogo.medium()),
          ],
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.byType(AppLogo), findsOneWidget);
    });
  });
}
