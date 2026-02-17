import 'package:app_name/core/services/navigation_service.dart';
import 'package:app_name/core/shared_widgets/my_widgets/webview_page.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/camera/index.dart';
import 'package:app_name/feature/camera/presentation/pages/custom_camera.dart';
import 'package:app_name/feature/contact_us/presentation/pages/contact_support_page.dart';
import 'package:app_name/feature/events/create_event/presention/pages/create_event_page.dart';
import 'package:app_name/feature/events/edite_event/presention/pages/edite_event_page.dart';
import 'package:app_name/feature/events/event_details/presention/pages/event_details_page.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/presention/pages/events_page.dart';
import 'package:app_name/feature/events/join/presentation/join_event_page.dart';
import 'package:app_name/feature/gifts/presention/pages/gift_page.dart';
import 'package:app_name/feature/media/presentation/pages/event_media_page.dart';

import 'package:app_name/feature/nav/presentation/pages/nav_page.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/pages/edit_profile_page.dart';
import 'package:app_name/feature/info/presentation/pages/help_center_page.dart';
import 'package:app_name/feature/chat/presentation/pages/messages_page.dart';
import 'package:app_name/feature/info/presentation/pages/terms_of_service_page.dart';
import 'package:app_name/feature/notification/presentation/pages/notification_list_page.dart';
import 'package:app_name/feature/transaction/presentation/pages/transaction_history_page.dart';
import 'package:app_name/feature/events/album/presentaion/pages/album_page.dart';
import 'package:app_name/feature/events/request_print/presention/pages/request_print_page.dart';
import 'package:app_name/feature/events/theme_name/presention/pages/theme_name_page.dart';
import 'package:app_name/feature/payment/presention/pages/payment_page.dart';
 
import 'package:app_name/feature/splash/presention/pages/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:app_name/feature/auth/presentation/pages/login_with_phone_page.dart';

import 'package:app_name/feature/profile/complete_profile/presentation/pages/complet_account_page.dart';
import 'package:app_name/feature/auth/presentation/pages/login_with_email_page.dart';
import 'package:app_name/feature/auth/presentation/pages/login_option_page.dart';
import 'package:app_name/feature/profile/select_intereted/presentation/pages/select_interested_Page.dart';
import 'package:app_name/feature/auth/presentation/pages/verify_phone_number_page.dart';
import 'package:app_name/feature/profile/view_profile/presentation/pages/profile_page.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String loginWithEmail = '/login_with_email';
  static const String loginWithPhone = '/login_with_phone';
  static const String completeAccount = '/complete_account';
  static const String selectintersted = '/select_intersted';

  static const String verifyphonenumber = '/verify_phone_number';
  static const String profile = '/profile';
  static const String editprofile = '/edit_profile';
  static const String nav = '/nav';
  static const String events = '/events';
  static const String eventDtaiels = '/eventDtaiels';
  static const String joinEvent = '/join_event';
  static const String guestJoinEvent = '/guest-join-event/:eventId';

  static const String messages = '/messages';
  static const String transactionhes = '/transaction_hestory';
  static const String helpcenter = '/help_center';
  static const String contantsupport = '/contant_support';
  static const String termofservice = '/term_of_service';
  static const String notification = '/notification';
  static const String media = '/media';

  static const String album = '/album';

   static const String requestPrint = '/requestPrint';
  static const String createEvent = '/createEvent';
  static const String themeName = '/themeName';
  static const String editeEvent = '/editeEvent';
  static const String payment = '/payment';
  static const String gift = '/gifts';
  static const String camera = '/camera';
  static const String webview = '/webview';
}

// GoRouter configuration
final appRouter = GoRouter(
  navigatorKey: NavigationService().navigatorKey,
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: AppRoutes.editeEvent,
      builder: (context, state) => EditeEventPage(
        state.extra as EventDatum),
    ),
    GoRoute(
      path: AppRoutes.createEvent,
      builder: (context, state) => CreateEventPage(state.extra as String),
    ),
    GoRoute(
      path: AppRoutes.payment,
      builder: (context, state) => PaymentPage(),
    ),
    GoRoute(
      path: AppRoutes.themeName,
      builder: (context, state) => ThemeNamePage(),
    ),
    GoRoute(
      path: AppRoutes.requestPrint,
      builder: (context, state) => RequestPrintPage(
        state.extra as String
      ),
    ),
    GoRoute(
      path: AppRoutes.album,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return AlbumViewPage(
          eventId: extra['eventId'] as String,
          mediaId: extra['mediaId'] as String,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.nav,
      builder: (context, state) => NavPage(),
    ),
    GoRoute(
      path: AppRoutes.events,
      builder: (context, state) => EventsPage(),
    ),
      GoRoute(
      path: AppRoutes.joinEvent,
      builder: (context, state) => JoinEventPage(
        state.extra as String
      ),
    ),
    GoRoute(
      path: AppRoutes.guestJoinEvent,
      builder: (context, state) => JoinEventPage(
        state.pathParameters['eventId'] ?? "",
      ),
    ),
    GoRoute(
      path: AppRoutes.eventDtaiels,
      builder: (context, state) => EventDetailsPage(
        state.extra as EventDatum,),
    ),
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => SplashPage(),
    ),
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => LoginOptionPage(),
    ),
    GoRoute(
      path: AppRoutes.loginWithEmail,
      builder: (context, state) => LoginWithEmailPage(),
    ),
    GoRoute(
      path: AppRoutes.loginWithPhone,
      builder: (context, state) => LoginWithPhonePage(),
    ),
    GoRoute(
      path: AppRoutes.completeAccount,
      builder: (context, state) => CompletAccountPage(),
    ),
    GoRoute(
      path: AppRoutes.selectintersted,
      builder: (context, state) => SelectInterstedPage(),
    ),
    GoRoute(
      path: AppRoutes.verifyphonenumber,
      builder: (context, state) => VerifyPhoneNumberPage(
        model: state.extra as AuthResponseModel,
      ),
    ),
    GoRoute(
      path: AppRoutes.profile,
      builder: (context, state) => ProfilePage(),
    ),
    GoRoute(
      path: AppRoutes.editprofile,
      builder: (context, state) => EditProfile(),
    ),
    GoRoute(
      path: AppRoutes.messages,
      builder: (context, state) => MessagesPage(eventId: state.extra as String),
    ),
    GoRoute(
      path: AppRoutes.transactionhes,
      builder: (context, state) => TransactionHistoryPage(),
    ),
    GoRoute(
      path: AppRoutes.helpcenter,
      builder: (context, state) => HelpCenterPage(),
    ),
    GoRoute(
      path: AppRoutes.contantsupport,
      builder: (context, state) => ContantSupportpage(),
    ),
    GoRoute(
      path: AppRoutes.termofservice,
      builder: (context, state) => TermOfServisce(),
    ),
    GoRoute(
      path: AppRoutes.notification,
      builder: (context, state) => const NotificationListPage(),
    ),
    GoRoute(
      path: AppRoutes.media,
      builder: (context, state) => MediaPage(),
    ),
    GoRoute(
      path: AppRoutes.gift,
      builder: (context, state) => GiftsPage(),
    ),
    GoRoute(
      path: AppRoutes.camera,
      builder: (context, state) {
        final event = state.extra;
        if (event != null) {
          return AppCameraPage(event: event as EventCamera);
        }
        return const Scaffold(
          body: Center(
            child: Text('No event provided'),
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.webview,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return WebViewPage(
          url: extra['url'] as String,
          title: extra['title'] as String? ?? "",
        );
      },
    ),
  ],
);
