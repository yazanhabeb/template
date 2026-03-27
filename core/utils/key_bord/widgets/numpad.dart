import 'package:app_name/core/utils/key_bord/extention/numbers.dart';
import 'package:app_name/core/utils/key_bord/widgets/num_botton.dart';
import 'package:app_name/core/utils/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';

class NumPad extends ConsumerStatefulWidget {
  const NumPad({
    super.key,
    required this.onType,
    this.mainAxisAlignment = MainAxisAlignment.spaceBetween,
    this.padding,
    required this.id,
    this.leftWidget,
    this.rightWidget,
    this.highlightColor,
    this.runSpace = 16,
    this.numberStyle,
    this.max,
    this.radius,
    this.arabicDigits,
    this.btn,
    this.returnItAsEnglish = false,
  });

  /// Callback when number pressed
  final void Function(String number) onType;

  /// for spacing horizontal default [MainAxisAlignment.spaceBetween]
  final MainAxisAlignment mainAxisAlignment;

  // padding over the whole layout default [horizontal = 30]
  final EdgeInsets? padding;
  final String id;

  /// the widget at the left of the 0
  final Widget? leftWidget;

  /// the widget at the right of the 0
  final Widget? rightWidget;

  /// on Holding pressed any number default [Color(0xFFC9C9C9)]
  final Color? highlightColor;

  /// spacing vertical default [40]
  final double runSpace;
  final int? max;

  /// custom number style
  final TextStyle? numberStyle;

  /// radius for the shape of the number default [45]
  final double? radius;

  /// Displays arabic digits if equal [true] default is [false] = english
  final bool? arabicDigits;

  /// it returns the digits as english even it's arabic digits default [false] it return it what it is
  final bool returnItAsEnglish;

  final Widget? btn;

  @override
  createState() => NumPadWidget();
}

final numPadProvider =
    StateProvider.family.autoDispose<String, String>((ref, id) {
  return '';
});

class NumPadWidget extends ConsumerState<NumPad> {
  void onTypeNumber(int number) {
    var myNumber = ref.read(numPadProvider(widget.id));
    String num = widget.arabicDigits == true
        ? number.toString().toArabicNumbers
        : number.toString();

    if (widget.max != null) {
      if (widget.max! < (myNumber + num).toString().length) {
        return;
      }
    }
    print('xxxxxxxx');
    myNumber = myNumber + num;
    ref.read(numPadProvider(widget.id).notifier).state = myNumber;
    widget.onType(widget.returnItAsEnglish == true
        ? myNumber.toEnglishNumbers
        : myNumber);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      numPadProvider(widget.id),
      (previous, next) {},
    );
    return Padding(
      padding: widget.padding ?? EdgeInsets.all(10),
      child: Column(
        children: [
          widget.btn ?? const SizedBox.shrink(),
          Row(
            mainAxisAlignment: widget.mainAxisAlignment,
            children: [
              for (int number = 1; number <= 3; number++)
                NumButton(
                  number: number.toString(),
                  highlightColor: widget.highlightColor,
                  numberStyle: widget.numberStyle,
                  radius: widget.radius,
                  arabicDigits: widget.arabicDigits,
                  onTap: () => onTypeNumber(number),
                ),
            ],
          ),
          SizedBox(
            height: widget.runSpace,
          ),
          Row(
            mainAxisAlignment: widget.mainAxisAlignment,
            children: [
              for (int number = 4; number <= 6; number++)
                NumButton(
                  number: number.toString(),
                  highlightColor: widget.highlightColor,
                  numberStyle: widget.numberStyle,
                  radius: widget.radius,
                  arabicDigits: widget.arabicDigits,
                  onTap: () => onTypeNumber(
                    number,
                  ),
                ),
            ],
          ),
          SizedBox(
            height: widget.runSpace,
          ),
          Row(
            mainAxisAlignment: widget.mainAxisAlignment,
            children: [
              for (int number = 7; number <= 9; number++)
                NumButton(
                  number: number.toString(),
                  highlightColor: widget.highlightColor,
                  numberStyle: widget.numberStyle,
                  radius: widget.radius,
                  arabicDigits: widget.arabicDigits,
                  onTap: () => onTypeNumber(number),
                ),
            ],
          ),
          SizedBox(
            height: widget.runSpace,
          ),
          Row(
            mainAxisAlignment: widget.mainAxisAlignment,
            children: [
              SizedBox(
                height: 50,
                width: 50,
                child: widget.leftWidget ?? const SizedBox(),
              ),
              NumButton(
                number: "0",
                highlightColor: widget.highlightColor,
                numberStyle: widget.numberStyle,
                radius: widget.radius,
                arabicDigits: widget.arabicDigits,
                onTap: () => onTypeNumber(0),
              ),
              SizedBox(
                  width: 50,
                  height: 50,
                  child: widget.rightWidget ??
                      IconButton(
                        icon: const Icon(Icons.backspace),
                        onPressed: () {
                          var myNumber = ref.read(numPadProvider(widget.id));
                          if (myNumber.isNotEmpty) {
                            myNumber =
                                myNumber.substring(0, myNumber.length - 1);
                            ref.read(numPadProvider(widget.id).notifier).state =
                                myNumber;
                            widget.onType(widget.returnItAsEnglish == true
                                ? myNumber.toEnglishNumbers
                                : myNumber);
                          }
                        },
                      ))
            ],
          ),
        ],
      ),
    );
  }
}
