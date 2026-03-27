import 'package:flutter/material.dart';
 
class ErrorsWidget extends StatelessWidget {
  const ErrorsWidget({
    Key? key,
    required this.errorMessage,
    required this.onTap,
  }) : super(key: key);
  final String errorMessage;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'An error has occurred',
           // style: AppTheme.s16w400body,
          ),
          SizedBox(height: 6,),
          InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                'Tap To Retry',
              //  style: AppTheme.s16w400body,
              ),
            ),
          )
        ],
      ),
    );
  }
}
