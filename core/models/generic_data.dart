// To parse this JSON data, do
//
//     final genericData = genericDataFromJson(jsonString);

import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'generic_data.freezed.dart';
part 'generic_data.g.dart';

GenericData genericDataFromJson(String str) =>
    GenericData.fromJson(json.decode(str));

String genericDataToJson(GenericData data) => json.encode(data.toJson());

// To parse this JSON data, do
//
//     final genericData = genericDataFromJson(jsonString);

@freezed
abstract class Translations with _$Translations {
  const factory Translations({
    @JsonKey(name: "select_your_languages") String? selectYourLanguages,
    @JsonKey(name: "choose_language") String? chooseLanguage,
    @JsonKey(name: "login") String? login,
    @JsonKey(name: "register") String? register,
    @JsonKey(name: "continue_as_guest") String? continueAsGuest,
    @JsonKey(name: "continue") String? translationsContinue,
    @JsonKey(name: "yes") String? yes,
    @JsonKey(name: "no") String? no,
    @JsonKey(name: "landline") String? landline,
    @JsonKey(name: "company") String? company,
    @JsonKey(name: "business_email_address") String? businessEmailAddress,
    @JsonKey(
        name:
            "please_enter_code_below_which_we_have_sent_you_on_your_mobile_number")
    String? pleaseEnterCodeBelowWhichWeHaveSentYouOnYourMobileNumber,
    @JsonKey(name: "confirmation") String? confirmation,
    @JsonKey(name: "face_fingerprint_description")
    String? faceFingerprintDescription,
    @JsonKey(name: "app_name") String? appName,
    @JsonKey(name: "welcome_to") String? welcomeTo,
    @JsonKey(name: "next") String? next,
    @JsonKey(name: "step") String? step,
    @JsonKey(name: "enter_otp") String? enterOtp,
    @JsonKey(name: "enter_otp_description") String? enterOtpDescription,
    @JsonKey(name: "enter_passcode") String? enterPasscode,
    @JsonKey(name: "reenter_passcode") String? reenterPasscode,
    @JsonKey(name: "skip_this_step") String? skipThisStep,
    @JsonKey(name: "send_again") String? sendAgain,
    @JsonKey(name: "enter_old_mobile_number") String? enterOldMobileNumber,
    @JsonKey(name: "enter_mobile_number") String? enterMobileNumber,
    @JsonKey(name: "verify_mobile_number") String? verifyMobileNumber,
    @JsonKey(name: "complete_you_details") String? completeYouDetails,
    @JsonKey(name: "complete_you_details_description")
    String? completeYouDetailsDescription,
    @JsonKey(name: "enter_old_mobile_number_description")
    String? enterOldMobileNumberDescription,
    @JsonKey(name: "enter_mobile_number_description")
    String? enterMobileNumberDescription,
    @JsonKey(name: "verify_mobile_number_description")
    String? verifyMobileNumberDescription,
    @JsonKey(name: "enter_passcode_description")
    String? enterPasscodeDescription,
    @JsonKey(name: "reenter_passcode_description")
    String? reenterPasscodeDescription,
    @JsonKey(name: "passcode_success") String? passcodeSuccess,
    @JsonKey(name: "passcode_success_description")
    String? passcodeSuccessDescription,
    @JsonKey(name: "set_a_deal") String? setADeal,
    @JsonKey(name: "full_name") String? fullName,
    @JsonKey(name: "date_of_birth") String? dateOfBirth,
    @JsonKey(name: "email") String? email,
    @JsonKey(name: "welcome_to_description") String? welcomeToDescription,
    @JsonKey(name: "add_a_request") String? addARequest,
    @JsonKey(name: "request_title") String? requestTitle,
    @JsonKey(name: "select_a_category") String? selectACategory,
    @JsonKey(name: "select_a_categories") String? selectACategories,
    @JsonKey(name: "select_sub_categories") String? selectSubCategories,
    @JsonKey(name: "other_details") String? otherDetails,
    @JsonKey(name: "lorem_add_request") String? loremAddRequest,
    @JsonKey(name: "Lorem_select_categories") String? loremSelectCategories,
    @JsonKey(name: "Lorem_ipsum_dolor_sit_amet_consectetur_istungu3")
    String? loremFields,
    @JsonKey(name: "Lorem_other_detail") String? loremOtherDetail,
    @JsonKey(name: "Lorem_login") String? loremLogin,
    @JsonKey(name: "lorem_select_cities") String? loremselectCities,
    @JsonKey(name: "slelect_location") String? loremSlelectLocation,
    @JsonKey(name: "e_g_i_wan_to_relocate") String? loremHintAddRequest,
    @JsonKey(name: "type") String? type,
    @JsonKey(name: "submit_request") String? submitRequest,
    @JsonKey(name: "date_time") String? dateTime,
    @JsonKey(name: "closing_date") String? closingDate,
    @JsonKey(name: "budget") String? budget,
    @JsonKey(name: "details") String? details,
    @JsonKey(name: "type_here") String? typeHere,
    @JsonKey(name: "add_photo_s") String? addPhotoS,
    @JsonKey(name: "back_to_home") String? backToHome,
    @JsonKey(name: "congratulation") String? congratulation,
    @JsonKey(name: "your_request_has_been_completed_and_request_id")
    String? yourRequestHasBeenCompletedAndRequestId,
    @JsonKey(name: "select_location") String? selectLocation,
    @JsonKey(name: "city") String? city,
    @JsonKey(name: "verify") String? verify,
    @JsonKey(name: "resend") String? resend,
    @JsonKey(name: "verify_phone_number") String? verifyPhoneNumber,
    @JsonKey(name: "select_cities") String? selectCities,
    @JsonKey(name: 'sending_otp') String? sendingOtp,
    @JsonKey(name: "weve_sent_an_sms_with_a_verification_code_to")
    String? weveSentAnSmsWithAVerificationCodeTo,
    @JsonKey(name: "listening_for_otp") String? listeningForOtp,
    @JsonKey(name: "my_account") String? myAccount,
    @JsonKey(name: "message_to_customer") String? messageToCustomer,
    @JsonKey(name: "home_rental") String? homeRental,
    @JsonKey(name: "show_requests") String? showRequests,
    @JsonKey(name: "to") String? to,
    @JsonKey(name: "please_enter_info_below") String? pleaseEnterInfoBelow,
    @JsonKey(name: "enter_provider_details") String? enterProviderDetails,
    @JsonKey(name: "to_do_you_provide_services") String? doYouProvideServices,
    @JsonKey(name: "decoration") String? decoration,
    @JsonKey(name: "car_rental") String? carRental,
    @JsonKey(name: "movers") String? movers,
    @JsonKey(name: "proposed") String? proposed,
    @JsonKey(name: "status") String? status,
    @JsonKey(name: "select_status") String? selectStatus,
    @JsonKey(name: "closed") String? closed,
    @JsonKey(name: "lorem_provider")
    String?
        loremProvider, //"Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer a tincidunt elit. Nam molestie convallis Phasellus in lobortis mauris. Etiam sed enim quis arcu lacinia suscipit at id felis. Quisque maximus nulla ac arcu rutrum.Morbi molestie metus massa, mattis convallis ex pretium in. Sed sit amet egestas neque. Integer quis diam sem. Sed non egestas ante."
    @JsonKey(name: "valid_till") String? validTill,
    @JsonKey(name: "created_on") String? createdOn,
    @JsonKey(name: "i_want_to_move_my_house_to_dubai_silicon_oasis_uae")
    String? iWantToMoveMyHouseToDubaiSiliconOasisUae,
    @JsonKey(name: "propose_an_offer") String? proposeAnOffer,
    @JsonKey(name: "withdraw_offer") String? withdrawOffer,
    @JsonKey(name: "editOffer") String? editOffer,
    @JsonKey(name: "hide") String? hide,
    @JsonKey(name: "escalate_report") String? escalateReport,
    @JsonKey(name: "flag") String? flag,
    @JsonKey(name: "select_an_option") String? selectAnOption,
    @JsonKey(name: "hide_from_list") String? hideFromList,
    @JsonKey(name: "attach_file") String? attachFile,
    @JsonKey(name: "propose_price") String? proposePrice,
    @JsonKey(name: "submit_offer") String? submitOffer,
    @JsonKey(name: "message_centre") String? messageCentre,
    @JsonKey(name: "login_by_face_id") String? loginByFaceId,
    @JsonKey(name: "change_language") String? changeLanguage,
    @JsonKey(name: "change_mobile_number") String? changeMobileNumber,
    @JsonKey(name: "this_will_the_delete_the_current_mobile_token")
    String? thisWillTheDeleteTheCurrentMobileToken,
    @JsonKey(name: "delete_my_account") String? deleteMyAccount,
    @JsonKey(name: "edit_profile") String? editProfile,
    @JsonKey(name: "register_as_a_vendor_cancel_regis")
    String? registerAsAVendorCancelRegis,
    @JsonKey(name: "contact_us") String? contactUs,
    @JsonKey(name: "logout") String? logout,
    @JsonKey(name: "dashboard") String? dashboard,
    @JsonKey(name: "setting") String? setting,
    @JsonKey(name: "eliminate") String? eliminate,
    @JsonKey(name: "escalate") String? escalate,
    @JsonKey(name: "new_offers_from_vendors") String? newoffersFromVendors,
    @JsonKey(name: "reset_filter") String? resetFilter,
    @JsonKey(name: "offers") String? offers,
    @JsonKey(name: "close_request") String? closeRequest,
    @JsonKey(
        name:
            "this_will_the_delete_all_the_information_to_your_profile_personal_offers_requests")
    String?
        thisWillTheDeleteAllTheInformationToYourProfilePersonalOffersRequests,
    @JsonKey(name: "awarded") String? awarded,
    @JsonKey(name: "show_results") String? showResults,
    @JsonKey(name: "price_min_max") String? priceMinMax,
    @JsonKey(name: "sort_by") String? sortBy,
    @JsonKey(name: "how_would_you_rate_the_high_class_movers")
    String? hoWouldYouRateTheHighClassMovers,
    @JsonKey(name: "notes") String? notes,
    @JsonKey(name: "or") String? or,
    @JsonKey(name: "shortlist") String? shortlist,
    @JsonKey(name: "message") String? message,
    @JsonKey(name: "contact") String? contact,
    @JsonKey(name: "high_class_movers") String? highClassMovers,
    @JsonKey(name: "new") String? neww,
    @JsonKey(name: "eliminated") String? eliminated,
    @JsonKey(name: "shortlisted") String? shortlisted,
    @JsonKey(name: "escalated") String? escalated,
    @JsonKey(name: "from") String? from,
    @JsonKey(name: "price_range") String? priceRange,
    @JsonKey(name: "category") String? category,
    @JsonKey(name: "filters") String? filters,
    @JsonKey(name: "guest") String? guest,
    @JsonKey(name: "welcome_back") String? welcomeBack,
    @JsonKey(name: "open") String? open,
    @JsonKey(name: "add_request") String? addRequest,
    @JsonKey(name: "you_can_post_a_request_by_clicking_on_below_button")
    String? youCanPostARequestByClickingOnBelowButton,
    @JsonKey(name: "you_havent_posted_any_post_yet")
    String? youHaventPostedAnyPostYet,
    @JsonKey(name: "seems_empty") String? seemsEmpty,
    @JsonKey(name: "all_requests") String? allRequests,
    @JsonKey(name: "offers_from_vendors") String? offersFromVendors,
    @JsonKey(name: "started_on") String? startedOn,
    @JsonKey(name: "i_want_to_move_my_house_to_dubai_silicon_oasis")
    String? iWantToMoveMyHouseToDubaiSiliconOasis,
    @JsonKey(name: "chat") String? chat,
    @JsonKey(name: "cities") String? cities,
    @JsonKey(name: "sub_categories") String? subCategories,
    @JsonKey(name: "save") String? save,
    @JsonKey(name: "plaze_select_categories") String? plazeSelectCategories,
    @JsonKey(name: "continuee") String? continuee,
    @JsonKey(name: "please_enter_6_digits_passcode_below")
    String? pleaseEnter6DigitsPasscodeBelow,
    @JsonKey(name: "enter_details") String? enterDetails,
    @JsonKey(name: "submit") String? submit,
    @JsonKey(name: "enter_new_passcode") String? enterNewPasscode,
    @JsonKey(name: "your_passcode_has_been_changes_successfully")
    String? yourPasscodeHasBeenChangesSuccessfully,
    @JsonKey(name: "please_enter_4_digits_passcode_below")
    String? pleaseEnter4DigitsPasscodeBelow,
    @JsonKey(name: "re_enter_password") String? reEnterPassword,
    @JsonKey(name: "authentication_failed") String? authenticationFailed,
    @JsonKey(name: "forget_passcode") String? forgetPasscode,
    @JsonKey(name: "passcode_error") String? passcodeError,
    @JsonKey(name: "enter_password") String? enterPassword,
    @JsonKey(name: "an_error_occurred") String? anErrorOccurred,
    @JsonKey(name: "something_went_wrong") String? somethingWentWrong,
    @JsonKey(name: "the_entered_otp_is_invalid") String? theEnteredOtpIsInvalid,
    @JsonKey(name: "invalid_phone_number") String? invalidPhoneNumber,
    @JsonKey(name: "phone_number_verified_successfully")
    String? phoneNumberVerifiedSuccessfully,
  }) = _Translations;

  factory Translations.fromJson(Map<String, dynamic> json) =>
      _$TranslationsFromJson(json);
}


@freezed
abstract class GenericData with _$GenericData {
  const factory GenericData({
    @JsonKey(name: "succeeded") bool? succeeded,
    @JsonKey(name: "data") BaseData? data,
    @JsonKey(name: "errors") List<dynamic>? errors,
    @JsonKey(name: "message") Message? message,
  }) = _GenericData;

  factory GenericData.fromJson(Map<String, dynamic> json) =>
      _$GenericDataFromJson(json);
}

@freezed
abstract class BaseData with _$BaseData {
  const factory BaseData({
    @JsonKey(name: "meta") Meta? meta,
    @JsonKey(name: "categories") List<Datum>? categories,
    @JsonKey(name: "cities") List<Datum>? cities,
    @JsonKey(name: "countries") List<Datum>? countries,
  }) = _BaseData;

  factory BaseData.fromJson(Map<String, dynamic> json) =>
      _$BaseDataFromJson(json);
}

@freezed
abstract class Datum with _$Datum implements PagingDataItem {
  const factory Datum({
    @JsonKey(name: "rtl") int? rtl,
    @JsonKey(name: "code") String? code,
    @JsonKey(name: "selected") bool? selected,
    @JsonKey(name: "dail_code") dynamic dailCode,
    @JsonKey(name: "flag") IconModel? flag,
    @JsonKey(name: "icon") IconModel? icon,
    @JsonKey(name: "id") int? id,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "parent") Datum? parent,
  }) = _Datum;

  factory Datum.fromJson(Map<String, dynamic> json) => _$DatumFromJson(json);
}

@freezed
abstract class IconModel with _$IconModel {
  const factory IconModel({
    @JsonKey(name: "id") int? id,
    @JsonKey(name: "file_name") String? fileName,
    @JsonKey(name: "original_name") String? originalName,
    @JsonKey(name: "size") int? size,
  }) = _IconModel;

  factory IconModel.fromJson(Map<String, dynamic> json) =>
      _$IconModelFromJson(json);
}

@freezed
abstract class Meta with _$Meta {
  const factory Meta({
    @JsonKey(name: "total") int? total,
    @JsonKey(name: "count") int? count,
    @JsonKey(name: "page_number") int? pageNumber,
  }) = _Meta;

  factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);
}

@freezed
abstract class Message with _$Message {
  const factory Message({
    @JsonKey(name: "code") String? code,
    @JsonKey(name: "message") String? message,
  }) = _Message;

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);
}
