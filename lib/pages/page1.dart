import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:tt_chest/components/bottom_nav_bar.dart';
import 'package:tt_chest/components/logo_widget.dart';
import 'package:tt_chest/state/logo_fill_state.dart';


@RoutePage(name: 'Page1Route')
class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  final ValueNotifier<LogoFillState> _fillState =
      ValueNotifier(LogoFillState.none);

  void _onLogoTap() {
    switch (_fillState.value) {
      case LogoFillState.none:
        _fillState.value = LogoFillState.leftFilled;
        break;
      case LogoFillState.leftFilled:
        _fillState.value = LogoFillState.bothFilled;
        break;
      case LogoFillState.bothFilled:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ValueListenableBuilder<LogoFillState>(
          valueListenable: _fillState,
          builder: (_, state, _) {
            return LogoWidget(
              fillState: state,
              onTap: state == LogoFillState.bothFilled
                  ? null
                  : _onLogoTap,
            );
          },
        ),
      ),
      bottomNavigationBar:
          const BottomNavBar(activePage: ActivePage.page1),
    );
  }
}
