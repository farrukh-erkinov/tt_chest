import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:tt_chest/components/bottom_nav_bar.dart';
import 'package:tt_chest/components/logo_widget.dart';
import 'package:tt_chest/state/logo_fill_state.dart';


@RoutePage(name: 'Page2Route')
class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {
  final ValueNotifier<int> _counter = ValueNotifier(0);

  void _increment() {
    _counter.value++;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ValueListenableBuilder<int>(
          valueListenable: _counter,
          builder: (_, value, _) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'counter: $value',
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(height: 24),
                LogoWidget(onTap: _increment, fillState: LogoFillState.none),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar:
          const BottomNavBar(activePage: ActivePage.page2),
    );
  }
}
