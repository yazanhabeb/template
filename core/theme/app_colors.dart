import 'package:flutter/material.dart';

class AppColors {
  static const Color startColor = Color(0xffac0a3d); // Deep Reddish-Pink
  static const Color middleColor = Color(0xFFF88B4C); // Orange/Yellow
  static const Color endColor = Color(0xFF3BADC7);
  static const Color endColor2 = Color(0xFF46afab);
  static const Color blackGradient1 = Color(0xff00030B);
  static const Color blackGradient2 = Color(0xff0B0E17);
  static const Color greenBox = Color(0xff34C759);
  static const Color green2Box = Color(0xff8FFFAB);
  static const Color blackBox = Color(0xff01040C);

  static const Color bgDark = Color(0xFF00030A); // خلفية الشاشة //#0a0d14
  static const Color greyBar = Color(0xFF78797d);
  static const Color blueCyan = Color(0xFF3FC7D3); // Gradient 1
  static const Color blueDarkPurple = Color(0xFF2B267E); // Gradient 2
  static const Color greyButton1 = Color(0xFF4F4F4F); // زر فاتح
  static const Color greyButton2 = Color(0xFF131313); // زر داكن
  static const Color white = Colors.white; // نصوص بيضاء
  static const Color white8080 = Color(0xff808080);
  static const Color white70 = Colors.white70; // نصوص باهتة
  static const Color borderWhite20 = Color(0x33FFFFFF); // حدود شفافة
  static const Color grey7 = Color(0xff767676); // نصوص ثانوية
  static const Color red02 = Color(0xffDF3F57); // لون الأخطاء
  static const Color white50 = Color(0x80FFFFFF);
  static const Color fieldBackground = Color(0x0AFFFFFF); // 4% White
  static const Color fieldBorder = Color(0x14FFFFFF); // 8% White
  static const Color bgbottom = Color(0x1FFFFFFF);
  static Color bottomkeyboard = Color(0xFFF6F6F6);
  static const Color RemoveRed = Color(0xFFFF8F8F); //لون زر الحذف
  static const Color lightRedWithLowOpacity = Color(0x14FF8F8F);
  static const Color bular_image1 = Color(0x8000030B);
  static const Color bular_image2 = Color(0xAA00030B);
  static const Color bgCountBottom = Color(0x1FFFFFFF); // 12%
  static const Color myDynamicColor = Color(0x5201040C);

  static const myLowOpacityWhite = Color(0x05FFFFFF);
  static const Color lowOpacityWhiteBorder = Color(0x0AFFFFFF);
  static const Color mediumOpacityBlackBackground =
      Color(0x80000000); // شفافية اسود لbottom sheet
  static const Color veryLowOpacityWhite = Color(0x0AFFFFFF);
//4%
  static const Color lowOpacityWhiteBorder1 =
      Color(0x1AFFFFFF); // #FFFFFF1A (تقريباً 10% شفافية)
  static const Color lowOpacityWhiteBackground = Color(0x05FFFFFF);
  static const Color semiTransparentDarkBlue = Color(0x5201040C);

  static const Color primary = Colors.black;

  static const Color black = Colors.black;
  static const Color grey = Colors.grey;

  static List<BoxShadow> boxShadow16 = [
    BoxShadow(
      offset: const Offset(0, 3),
      blurRadius: 6,
      color: Colors.black.withValues(alpha: 0.16),
    ),
  ];

  static const scaffoldColor = Color(0xff060443);
  static const dividerColor = Color(0xffD3D2DF);
  static const blueDark = Color(0xff040239);
  static const blueDark2 = Color(0xff05033F);
  static const white00 = Color(0xffA7A7A7);
  static const black5 = Color(0xffe0e0e0);
  static const black6 = Color(0xffDFDFDF);
  static const grey01 = Color(0xff666666);
  static const grey02 = Color(0xff08244A);
  static const grey03 = Color(0xff08244A);
  static const grey04 = Color(0xff0E0B53);
  static const grey05 = Color(0xfff5f5f8);
  static const grey06 = Color(0xff999999);
  static const grey08 = Color(0xffB0AFC6);
  static const grey09 = Color(0xff040239);
  static const grey001 = Color(0xff28303F);
  static const grey002 = Color(0xff666666);
  static const grey003 = Color(0xffC1C1D1);
  static const grey006 = Color(0xffd5d5d5);
  static const plure01 = Color(0xff8381A3);
  static const plure02 = Color(0xff8E8CC9);
  static const green01 = Color(0xff6FCD83);
  static const green02 = Color(0xff154D21);
  static const green03 = Color(0xff3EA354);
  static const green04 = Color(0xff44AF5B);
  static const green05 = Color(0xff247635);
  static const red01 = Color(0xff541616);
  static const brown01 = Color(0xffDFA553);
  static const brown02 = Color(0xffC94A4A);
  static const yellow1 = Color(0xffe4cb50);
  static const plure2 = Color(0xff4055DF);

  static const gold = Color(0xffF1D754);

  static const textFieldGrey = Colors.grey;
  static const lightGrey = Colors.blueGrey;
  static const grry1 = Color(0xff787880);
  static const gery01 = Color(0xffF5F5F5);
  static const white1 = Color(0xFFF2F2F7);
  static const white2 = Color(0xffe3e3e3);
  static const white3 = Color(0xffEFEFEF);
  static const white4 = Color(0xFFB9A6A6);
  static const white5 = Color(0xFFD9D9D9);
  static const white6 = Color(0xffF5F5F5);
  static const white7 = Color(0xffA4A4A4);
  static const plure1 = Color(0xFF9D28AC);
  static const green1 = Color(0xFF009689);
  static const amber1 = Color(0xFFFF981F);
  static const amber2 = Color(0xFFFF924D);
  static const brown1 = Color(0xFFA1A1A1);
  static const wallazCardColor = Color(0xFFFAFFF3);

  static const green2 = Color(0xFF168A4E);
  static const green3 = Color(0xFFF0FFDC);
  static const green4 = Color(0xFF0E6C3B);
  static const green5 = Color(0xffC7F168);
  static const green6 = Color(0xff1FBF67);
  static const black2 = Color(0xff282828);
  static const black3 = Color(0xff383838);
  static const red = Color(0xFFDE0000);
  static const grey2 = Color(0xFFC5C5C5);
  static const grey3 = Color(0xFFF5F5F5);
  static const grey4 = Color(0xFF767676);
  static const grey5 = Color(0xFFEFEFEF);
  static const grey6 = Color(0xffA6B481);
  static const grey8 = Color(0xffEFEFEF);
  static const grey9 = Color(0xff666666);
  static const grey10 = Color(0xffECECEC);

  static const background = Color(0xffFAFFF3);
}
