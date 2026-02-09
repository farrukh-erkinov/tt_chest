import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:tt_chest/router/app_router.dart';


enum ActivePage {
  page1,
  page2,
}

class BottomNavBar extends StatelessWidget {
  final ActivePage activePage;

  const BottomNavBar({
    super.key,
    required this.activePage,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        height: 72,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: _NavButton(
                label: 'page1',
                isActive: activePage == ActivePage.page1,
                onTap: () {
                  if (activePage != ActivePage.page1) {
                    context.router.replace(const Page1Route());
                  }
                },
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _NavButton(
                label: 'page2',
                isActive: activePage == ActivePage.page2,
                onTap: () {
                  if (activePage != ActivePage.page2) {
                    context.router.replace(const Page2Route());
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFFD7BABA) 
              : const Color(0xFF8E8E8E),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
