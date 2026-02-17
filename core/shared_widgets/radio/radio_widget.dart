import 'package:flutter/material.dart';

class RadioWidget extends StatefulWidget {
  final dynamic groupValue;
  final dynamic value;
  final void Function(dynamic val) onChanged;
  const RadioWidget(
      {super.key, this.groupValue, required this.onChanged, this.value});

  @override
  State<RadioWidget> createState() => _RadioWidgetState();
}

class _RadioWidgetState extends State<RadioWidget> {
  @override
  Widget build(BuildContext context) {
    return Radio(
      toggleable: true,
      value: widget.value,
      groupValue: widget.groupValue,
      onChanged: (val) {
        widget.onChanged(val);
      },
    );
  }
}
