import 'package:app_name/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class AppSwitcher extends StatefulWidget {
  const AppSwitcher({
    super.key,
    required this.onChanged,
    this.initialValue = true,
    this.enabled = true,
    this.useInitialValue = false,
  });
  final void Function(bool val) onChanged;
  final bool initialValue;
  final bool enabled;
  final bool useInitialValue;

  @override
  State<AppSwitcher> createState() => _AppSwitcherState();
}

class _AppSwitcherState extends State<AppSwitcher> {
  late bool value;

  @override
  void initState() {
    super.initState();
    if (!widget.useInitialValue) value = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Switch.adaptive(
      inactiveTrackColor: Colors.grey,
      value: widget.useInitialValue ? widget.initialValue : value,
      onChanged: (val) {
        widget.onChanged(val);
        if (!widget.useInitialValue && widget.enabled) {
          setState(() {
            value = val;
          });
        }
      },
    );
  }
}
