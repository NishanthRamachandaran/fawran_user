import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:flutter/material.dart';

class WhiteCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;

  const WhiteCard({
    super.key,
    required this.child,
    this.margin,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return Container(
      margin: margin ?? EdgeInsets.symmetric(
        horizontal: w * 0.03,
        vertical: h * 0.01,
      ),
      padding: padding ?? EdgeInsets.fromLTRB(
        w * 0.05,
        h * 0.025,
        w * 0.05,
        h * 0.02,
      ),
      decoration: BoxDecoration(
        color: DefaultColors.white,
        borderRadius: BorderRadius.circular(h * 0.03),
      ),
      child: child,
    );
  }
}