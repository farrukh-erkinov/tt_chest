import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tt_chest/state/logo_fill_state.dart';
import 'package:tt_chest/theme/app_colors.dart';



class LogoWidget extends StatelessWidget {
  final LogoFillState fillState;
  final VoidCallback? onTap;

  const LogoWidget({
    super.key,
    required this.fillState,
    this.onTap,
  });

  Color _leftColor() {
    if (fillState == LogoFillState.leftFilled ||
        fillState == LogoFillState.bothFilled) {
      return leftFillColor;
    }
    return inactiveColor;
  }

  Color _rightColor() {
    if (fillState == LogoFillState.bothFilled) {
      return rightFillColor;
    }
    return inactiveColor;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 120,
        height: 120,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              left: 8,
              child: SvgPicture.asset(
                'assets/svg/logo_left.svg',
                width: 64,
                height: 96,
                colorFilter: ColorFilter.mode(
                  _leftColor(),
                  BlendMode.srcIn,
                ),
              ),
            ),
            Positioned(
              right: 8,
              child: SvgPicture.asset(
                'assets/svg/logo_right.svg',
                width: 64,
                height: 96,
                colorFilter: ColorFilter.mode(
                  _rightColor(),
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
