import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/events/presention/pages/events_page.dart';
import 'package:app_name/feature/home/presention/pages/home_page.dart';
import 'package:app_name/feature/nav/presentation/widgets/animated_bottom_nav.dart';
import 'package:app_name/feature/profile/view_profile/presentation/pages/profile_page.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final pageIndexProvider = StateProvider<int>((ref) {
  return 0;
});

final pagesProvider = StateProvider<List<Widget>>((ref) {
  return [
    HomePage(),
    EventsPage(),
    ProfilePage(),
  ];
});

class NavPage extends ConsumerStatefulWidget {
  final int startIndex;

  const NavPage({super.key, this.startIndex = 0});

  @override
  ConsumerState<NavPage> createState() => _NavPageState();
}

class _NavPageState extends ConsumerState<NavPage> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.startIndex);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(pageIndexProvider.notifier).state = widget.startIndex;
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      pageIndexProvider,
      (previous, next) {
        if (_pageController.hasClients &&
            _pageController.page?.round() != next) {
          _pageController.jumpToPage(
            next,
          );
        }
      },
    );
    var pages = ref.watch(pagesProvider);

    return StatusbarWidget(
      child: Scaffold(
        extendBodyBehindAppBar: true,
        bottomNavigationBar: Container(
          height: 70.h,
          padding: EdgeInsets.zero,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(color: AppColors.black),
          child: AnimatedBottomNav(
            onChange: (p0) {
              ref.read(pageIndexProvider.notifier).state = p0;
            },
          ),
        ),
        body: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            ref.read(pageIndexProvider.notifier).state = index;
          },
          children: pages,
        ),
      ),
    );
  }
}
