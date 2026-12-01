// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:guardians_of_health_project/main.dart';
import 'package:guardians_of_health_project/VM/security_ctrl.dart';
import 'package:guardians_of_health_project/VM/timer_ctrl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('app builds with configured theme', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    Get.testMode = true;
    Get.put(SecurityController());

    await tester.pumpWidget(const MyApp(false, 0));
    await tester.pump(const Duration(milliseconds: 3));

    expect(find.byType(PersistentTabView), findsOneWidget);

    final timerController = Get.find<TimerController>();
    timerController.animationController.stop();
    await tester.pumpWidget(const SizedBox.shrink());
    timerController.animationController.dispose();
  });
}
