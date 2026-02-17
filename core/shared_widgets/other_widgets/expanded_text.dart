import 'package:flutter/widgets.dart';

class ExpandedText extends StatelessWidget {
  const ExpandedText({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: child)
      ],
    );
  }
}