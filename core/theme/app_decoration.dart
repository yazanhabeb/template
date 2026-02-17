import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';

class MyBoxDecoration {
  
  //==============================================================
  //  PRIMARY BUTTON DECORATION (Cyan → Purple)
  //==============================================================
  static BoxDecoration b1 = BoxDecoration(
    gradient: MyGradient.primaryButtonGradient,
    borderRadius: BorderRadius.circular(10),
    border: Border.all(
      color: Colors.white.withOpacity(0.85),
      width: 0,
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.08),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );

  //==============================================================
  //  DARK BUTTON DECORATION (Grey → Black)
  //==============================================================
  static const BoxDecoration b2 = BoxDecoration(
    gradient: MyGradient.darkButtonGradient,
    borderRadius: BorderRadius.all(Radius.circular(10)),
    border: Border.fromBorderSide(
      BorderSide(
        color: AppColors.borderWhite20,
        width: 1.2,
      ),
    ),
  );
  //////////===========const color=========
  static BoxDecoration b3 = BoxDecoration(
    color: AppColors.bgbottom,
    borderRadius: BorderRadius.circular(10),
    border: Border.all(
      color: AppColors.bgbottom,
      width: 0,
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.08),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );
  ////////////////شفافية للصورة//////////////
  static BoxDecoration b4 = BoxDecoration(
    borderRadius: BorderRadius.circular(12.r),
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        AppColors.bular_image1,
        AppColors.bular_image2,
      ],
    ),
  );
  static BoxDecoration b6 = BoxDecoration(
    color: AppColors.bgCountBottom, //     12%
    borderRadius: BorderRadius.all(Radius.circular(10)),
  );
  static BoxDecoration b7 = BoxDecoration(
    color: AppColors.bgbottom, //     
    borderRadius: BorderRadius.all(Radius.circular(10),),
    border: Border.all(
      color: AppColors.white50,
      width: 0,
    ),
    
  );
  static BoxDecoration b8 = BoxDecoration(
        color: AppColors.bgDark,
        borderRadius: BorderRadius.circular(4.r),   
            
      
    
  );
  ////////////////// attachmentbottomdeco///////
   static BoxDecoration b9 = BoxDecoration(
         color: AppColors.bgbottom,    
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: AppColors.borderWhite20, // حدود خفيفة
            width: 1.w,
          ),
            
      
    
  );
}
