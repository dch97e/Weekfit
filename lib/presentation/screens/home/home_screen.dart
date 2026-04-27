import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../providers/plan_provider.dart';
import '../../widgets/wf_tab_bar.dart';
import 'tabs/plan_tab.dart';
import 'tabs/today_tab.dart';
import 'tabs/progress_tab.dart';
import 'tabs/profile_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;

  static const _tabs = <Widget>[
    PlanTab(),
    TodayTab(),
    ProgressTab(),
    ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final plan = context.watch<PlanProvider>().currentPlan;

    if (plan == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        child: Stack(
          children: [
            IndexedStack(
              index: _tabIndex,
              children: _tabs,
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: WfTabBar(
                activeIndex: _tabIndex,
                onTap: (i) => setState(() => _tabIndex = i),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
