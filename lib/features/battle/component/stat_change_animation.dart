import 'package:flutter/material.dart';

import 'package:policy_card_battle/core/theme/app_color.dart';

class StatChangeAnimation extends StatefulWidget {
  const StatChangeAnimation({
    super.key,
    required this.value,
    required this.onComplete,
  });

  final int value;
  final VoidCallback onComplete;

  @override
  State<StatChangeAnimation> createState() => _StatChangeAnimationState();
}

class _StatChangeAnimationState extends State<StatChangeAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _opacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _slide = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -1),
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward().then((_) => widget.onComplete());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPositive = widget.value > 0;
    return SlideTransition(
      position: _slide,
      child: FadeTransition(
        opacity: _opacity,
        child: Text(
          '${isPositive ? '+' : ''}${widget.value}',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isPositive ? AppColor.positive : AppColor.negative,
          ),
        ),
      ),
    );
  }
}
