import 'dart:async';

import 'package:fitai/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

void disableGoogleFontsRuntimeFetching() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;
}

bool _isGoogleFontsAssetMiss(Object error) {
  final msg = error.toString();
  return msg.contains('google_fonts') ||
      msg.contains('was not found in the application assets') ||
      msg.contains('Failed to load font');
}

Widget accessibilityHarness(
  Widget child, {
  List<Override> overrides = const [],
  Brightness brightness = Brightness.light,
}) =>
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildTheme(brightness),
        home: child,
        locale: const Locale('es'),
        supportedLocales: const [Locale('es'), Locale('en')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
      ),
    );

/// Wraps a test body in a zone that swallows GoogleFonts asset-not-found
/// rejections. The font loader's `pendingFontFutures` are scheduled without
/// error handlers; under test the assets aren't bundled, so the rejection
/// surfaces as an uncaught Future error and fails the test. We don't care
/// about the actual font in accessibility tests — text falls back to the
/// platform default, which is fine for contrast/label checks.
Future<void> runIgnoringGoogleFontsErrors(
  Future<void> Function() body,
) async {
  final completer = Completer<void>();
  unawaited(
    runZonedGuarded<Future<void>>(
      () async {
        try {
          await body();
          if (!completer.isCompleted) completer.complete();
        } catch (e, s) {
          if (!completer.isCompleted) completer.completeError(e, s);
        }
      },
      (error, stack) {
        if (_isGoogleFontsAssetMiss(error)) return;
        if (!completer.isCompleted) completer.completeError(error, stack);
      },
    ) ??
        Future<void>.value(),
  );
  await completer.future;
}

Future<void> expectAccessibilityGuidelines(WidgetTester tester) async {
  final handle = tester.ensureSemantics();
  await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
  await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
  await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  await expectLater(tester, meetsGuideline(textContrastGuideline));
  handle.dispose();
}
