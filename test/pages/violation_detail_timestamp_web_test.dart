@TestOn('browser')
library;

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:visionnaire/l10n/app_localizations.dart';
import 'package:visionnaire/pages/violation_records/violation_detail_page.dart';
import 'package:visionnaire/providers/unified_auth_provider.dart';
import 'package:visionnaire/services/violation_image_cache.dart';

import '../test_helpers.dart';

void main() {
  testWidgets('detail displays the capture instant in Taipei time',
      (tester) async {
    const stamp = '2026-12-04T09:59:31.265+00:00';
    ViolationImageCache.debugLoader = (
            {required url, required token, required timeout}) async =>
        ViolationImageData(
            url: url,
            width: 1,
            height: 1,
            rawBytes: base64Decode(
              'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+jRZkAAAAASUVORK5CYII=',
            ));
    addTearDown(() {
      ViolationImageCache.debugLoader = null;
      ViolationImageCache.clear();
    });
    await tester.pumpWidget(ChangeNotifierProvider<UnifiedAuthProvider>(
      create: (_) => MockUnifiedAuthProvider(),
      child: MaterialApp(
        locale: const Locale('zh'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const ViolationDetailPage(
          token: 'test',
          violationItem: {
            'id': 1,
            'image_path': 'fixture.jpg',
            'detection_time': stamp,
          },
        ),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.textContaining('17:59:31.265 台北時間（UTC+08:00）'), findsOneWidget);
    expect(find.textContaining(stamp), findsNothing);
  });
}
