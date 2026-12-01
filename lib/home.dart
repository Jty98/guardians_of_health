/*
  기능: 앱의 공통적으로 띄워주는 위젯들(Appbar, Drawer, Tabbar)들을 분리해놓은 위젯
*/

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:guardians_of_health_project/Components/Appbar/myappbar.dart';
import 'package:guardians_of_health_project/View/calendar_view.dart';
import 'package:guardians_of_health_project/View/near_toilet_view.dart';
import 'package:guardians_of_health_project/View/setting_view.dart';
import 'package:guardians_of_health_project/VM/home_ctrl.dart';
import 'package:guardians_of_health_project/View/mainpage_view.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class Home extends StatelessWidget {
  final Function(ThemeMode) onChangeTheme;
  final Function(Color) onChangeThemeColor;
  const Home(
      {super.key,
      required this.onChangeTheme,
      required this.onChangeThemeColor});

  @override
  Widget build(BuildContext context) {
    final HomeController homecontroller = Get.put(HomeController());

    return Scaffold(
      appBar: const MyAppBar(),
      body: PersistentTabView(
        controller: homecontroller.tabController,
        tabs: _navBarsItems(context),
        navBarBuilder: (navBarConfig) => Style11BottomNavBar(
          navBarConfig: navBarConfig,
          navBarDecoration: NavBarDecoration(
            borderRadius: BorderRadius.circular(30.0.r),
          ),
          height: 80.h,
        ),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
    );
  }

  // ---------- Functions ----------

  // 탭바 디자인 설정 리스트 함수
  List<PersistentTabConfig> _navBarsItems(BuildContext context) {
    final screens = _buildScreens();
    return [
      PersistentTabConfig(
        screen: screens[0],
        item: ItemConfig(
          icon: const Icon(CupertinoIcons.home),
          title: "홈",
          textStyle: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSecondary),
          activeForegroundColor: Theme.of(context).colorScheme.onSecondary,
          inactiveForegroundColor: CupertinoColors.systemGrey,
        ),
      ),
      PersistentTabConfig(
        screen: screens[1],
        item: ItemConfig(
          icon: const Icon(CupertinoIcons.calendar),
          title: "쾌변기록",
          textStyle: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSecondary),
          activeForegroundColor: Theme.of(context).colorScheme.onSecondary,
          inactiveForegroundColor: CupertinoColors.systemGrey,
        ),
      ),
      PersistentTabConfig(
        screen: screens[2],
        item: ItemConfig(
          icon: const Icon(CupertinoIcons.map),
          title: "긴급지도",
          textStyle: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSecondary),
          activeForegroundColor: Theme.of(context).colorScheme.onSecondary,
          inactiveForegroundColor: CupertinoColors.systemGrey,
        ),
      ),
      PersistentTabConfig(
        screen: screens[3],
        item: ItemConfig(
          icon: const Icon(CupertinoIcons.settings),
          title: "설정",
          textStyle: TextStyle(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSecondary),
          activeForegroundColor: Theme.of(context).colorScheme.onSecondary,
          inactiveForegroundColor: CupertinoColors.systemGrey,
        ),
      ),
    ];
  }

  // 탭바 누르면 이동할 페이지
  List<Widget> _buildScreens() {
    return [
      MainPageView(
          onChangeTheme: onChangeTheme, onChangeThemeColor: onChangeThemeColor),
      const CalendarView(),
      const NearToiletView(), // 지도 페이지 추가시 바꾸기
      SettingView(
          onChangeTheme: onChangeTheme, onChangeThemeColor: onChangeThemeColor)
    ];
  }
} // End
