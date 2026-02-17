/*
abstract class Validator {
  static String? phoneValidation(String? phone) {
    final phoneRegex = RegExp(r'^[0-9]{9}$');
    final phoneRegex2 = RegExp(r'^[0-9]{10}$');
    if (!phoneRegex.hasMatch(phone!) && !phoneRegex2.hasMatch(phone)) {
      return 'Phone is not valid'.tr;
    }
    return null;
  }

  static String? emailValidation(String? email) {
    email = email?.trim();
    bool valid = RegExp(
            r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
        .hasMatch(email!);
    return valid == false ? "Email is not valid".tr : null;
  }

  static String? moneyValidation(String? money) {
    money = money?.trim();
    bool valid = RegExp(r'^[0-9]+\.?[0-9]*$').hasMatch(money!);
    return valid == false ? "this value not money".tr : null;
  }

  static bool checkNumberIsMoney(String money) {
    money = money.trim();
    if (RegExp(r'^[0-9]+\.?[0-9]*$').hasMatch(money)) {
      return true;
    }
    return false;
  }

  static String? notNullValidation(String? str) =>
      (str == null || str == '') ? 'This Filed Is Required'.tr : null;

  static String? notNullValidationValue(String? str) =>
      (str == null || str == '') ? '' : null;

  static String? validateCode(String? value) {
    if (value == null || value == '' || value.length < 5) {
      return 'Enter a valid code'.tr;
    } else {
      return null;
    }
  }

  static String? validatePass(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter Password'.tr;
    } else if (value.length < 6 || value.length > 32) {
      return 'Password must not be less than 6 characters long'.tr;
    } else {
      return null;
    }
  }

  static String? validateConfirmPass(String value, String pass) {
    if (value != pass) return 'Password does not match'.tr;
    return null;
  }
}
*/

// password_validator.dart file

import 'package:formz/formz.dart';

enum GenericValidationError {
  invalid,
  empty;

  String getMessage() {
    switch (this) {
      case empty:
        return 'Required field';

      case invalid:
        return '';
    }
  }
}

class NonValidator extends FormzInput<String, GenericValidationError> {
  const NonValidator.pure() : super.pure('');

  const NonValidator.dirty([super.value = '']) : super.dirty();

  @override
  GenericValidationError? validator(String? value) {
    return null;
  }
}

class GenericValidator extends FormzInput<String, GenericValidationError> {
  const GenericValidator.pure() : super.pure('');

  const GenericValidator.dirty([super.value = '']) : super.dirty();

  @override
  GenericValidationError? validator(String? value) {
    try {
      if (!NonEmptyStringValidator().isValid(value!)) {
        return GenericValidationError.empty;
      }

      // ignore: empty_catches
    } catch (e) {}

    return null;
  }
}

enum DynamicValidationError {
  invalid,
  empty;

  String getMessage() {
    switch (this) {
      case empty:
        return 'Required field';

      case invalid:
        return '';
    }
  }
}

class DynamicValidator extends FormzInput<dynamic, DynamicValidationError> {
  const DynamicValidator.pure() : super.pure(null);

  const DynamicValidator.dirty([super.value]) : super.dirty();

  @override
  DynamicValidationError? validator(dynamic value) {
    try {
      if (value is List) {
      } else {
        if (!NonEmptyStringValidator().isValid(value?.toString() ?? '')) {
          return DynamicValidationError.empty;
        }
      }

      // ignore: empty_catches
    } catch (e) {}

    return null;
  }
}

enum CodeValidationError {
  invalid,

  empty;

  String getMessage() {
    switch (this) {
      case empty:
        return 'Verification code required';

      case invalid:
        return 'The verification code field must contain 4 digits.';
    }
  }
}

class CodeValidator extends FormzInput<String, CodeValidationError> {
  const CodeValidator.pure() : super.pure('');

  const CodeValidator.dirty([super.value = '']) : super.dirty();

  @override
  CodeValidationError? validator(String? value) {
    try {
      if (!NonEmptyStringValidator().isValid(value!)) {
        return CodeValidationError.empty;
      }
      if (!MinLengthStringValidator(4).isValid(value)) {
        return CodeValidationError.invalid;
      }

      // ignore: empty_catches
    } catch (e) {}

    return null;
  }
}

enum MobileValidationError {
  invalid,

  empty;

  String getMessage() {
    switch (this) {
      case empty:
        return 'Phone number required';

      case invalid:
        return 'The phone number field must contain 10 digits.';
    }
  }
}

class MobileValidator extends FormzInput<String, MobileValidationError> {
  const MobileValidator.pure() : super.pure('');

  const MobileValidator.dirty([super.value = '']) : super.dirty();

  @override
  MobileValidationError? validator(String? value) {
    try {
      if (!NonEmptyStringValidator().isValid(value!)) {
        return MobileValidationError.empty;
      }
      // if (!MinLengthStringValidator(10).isValid(value)) {
      // return MobileValidationError.invalid;
      //  }

      // ignore: empty_catches
    } catch (e) {}

    return null;
  }
}

enum PasswordValidationError {
  invalid,
  empty;

  String getMessage() {
    switch (this) {
      case empty:
        return 'Password required';

      case invalid:
        return 'Must contain letters and numbers';
    }
  }
}

enum ConfirmedPasswordValidationError {
  invalid,
  mismatch;

  String getMessage() {
    switch (this) {
      case ConfirmedPasswordValidationError.mismatch:
        return 'The passwords do not match';
      default:
        return 'Password required';
    }
  }
}

class ConfirmedPasswordValidator
    extends FormzInput<String, ConfirmedPasswordValidationError> {
  final String password;

  const ConfirmedPasswordValidator.pure({this.password = ''}) : super.pure('');

  const ConfirmedPasswordValidator.dirty(
      {required this.password, String value = ''})
      : super.dirty(value);

  @override
  ConfirmedPasswordValidationError? validator(String value) {
    if (value.isEmpty) {
      return ConfirmedPasswordValidationError.invalid;
    }
    return password == value ? null : ConfirmedPasswordValidationError.mismatch;
  }
}

enum MaxValidationError {
  invalid,

  empty;

  String getMessage() {
    switch (this) {
      case empty:
        return 'Required field';

      case invalid:
        return 'Field Must be greater than Min';
    }
  }
}

class MaxValidator extends FormzInput<String, MaxValidationError> {
  final String? min;

  const MaxValidator.pure({this.min = ''}) : super.pure('');

  const MaxValidator.dirty({required this.min, String value = ''})
      : super.dirty(value);

  @override
  MaxValidationError? validator(String value) {
    if (value.isEmpty) {
      return MaxValidationError.empty;
    }
    return double.parse(min ?? '0') < double.parse(value)
        ? null
        : MaxValidationError.invalid;
  }
}

extension Explanation on ConfirmedPasswordValidationError {
  String? get name {
    switch (this) {
      case ConfirmedPasswordValidationError.mismatch:
        return 'The passwords do not match';
      default:
        return null;
    }
  }
}

class PasswordValidator extends FormzInput<String, PasswordValidationError> {
  const PasswordValidator.pure() : super.pure('');

  const PasswordValidator.dirty([super.value = '']) : super.dirty();

  static final passwordRegExp =
      RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');

  @override
  PasswordValidationError? validator(String? value) {
    try {
      if (!NonEmptyStringValidator().isValid(value!)) {
        return PasswordValidationError.empty;
      }

      if (!PasswordSubmitRegexValidator().isValid(value)) {
        // return PasswordValidationError.invalid;
      }
      // ignore: empty_catches
    } catch (e) {}

    return null;
  }
}

enum EmailValidationError {
  invalid,
  empty;

  String getMessage() {
    switch (this) {
      case empty:
        return 'Email required';
      case invalid:
        return 'Invalid email';
    }
  }
}

class EmailValidator extends FormzInput<String, EmailValidationError> {
  const EmailValidator.pure() : super.pure('');
  const EmailValidator.dirty([super.value = '']) : super.dirty();

  static final RegExp emailRegExp = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );

  @override
  EmailValidationError? validator(String? value) {
    if (value == null || value == '') {
      return EmailValidationError.empty;
    } else if (!emailRegExp.hasMatch(value)) {
      return EmailValidationError.invalid;
    } else {
      return null;
    }
  }
}

abstract class StringValidator {
  bool isValid(String value);
}

class RegexValidator implements StringValidator {
  RegexValidator({required this.regexSource});

  final String regexSource;

  @override
  bool isValid(String value) {
    try {
      final RegExp regex = RegExp(regexSource);
      final Iterable<Match> matches = regex.allMatches(value);

      for (final match in matches) {
        if (match.start == 0 && match.end == value.length) {
          return true;
        }
      }

      return false;
    } catch (e) {
      assert(false, e.toString());
      return true;
    }
  }
}

class EmailSubmitRegexValidator extends RegexValidator {
  EmailSubmitRegexValidator()
      : super(
            regexSource: r'(^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$)');
}

class PasswordSubmitRegexValidator extends RegexValidator {
  PasswordSubmitRegexValidator()
      : super(
            regexSource:
                r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*();:,."-_/#?&])[A-Za-z\d@$!%*();:,."-_/#?&]{8,}$');
}

class NonEmptyStringValidator extends StringValidator {
  @override
  bool isValid(String value) {
    return value.isNotEmpty;
  }
}

class MinLengthStringValidator extends StringValidator {
  MinLengthStringValidator(this.minLength);
  final int minLength;

  @override
  bool isValid(String value) {
    return value.length >= minLength;
  }
}
