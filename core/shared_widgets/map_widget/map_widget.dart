import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/external_lib/map_location_picker/map_location_picker.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/core/shared_widgets/text_field/text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_webapi/geocoding.dart';

final mapLocationProvider = StateProvider.autoDispose<Location?>((ref) {
  return;
});

class MapWidget extends ConsumerStatefulWidget {
  final String? errorText;
  final bool isView;
  final double? lat;
  final double? lng;
  final Function(LatLng)? onLocationSet;

  const MapWidget(
      {super.key,
      this.errorText,
      this.isView = false,
      this.lat,
      this.lng,
      this.onLocationSet});

  @override
  createState() => _MapWidgetState();
}

class _MapWidgetState extends ConsumerState<MapWidget> {
  @override
  void initState() {
    Future(
      () {
        if (widget.lat != null) {
          ref.read(mapLocationProvider.notifier).state =
              Location(lat: widget.lat ?? 0, lng: widget.lng ?? 0);
        }
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      mapLocationProvider,
      (previous, next) {
        try {
          widget.onLocationSet?.call(LatLng(next!.lat, next.lng));
          // ignore: empty_catches
        } catch (e) {}
      },
    );
    return Column(
      children: [
        SizedBox(
          height: 327.h,
          width: double.infinity,
          child: Stack(
            children: [
              Container(
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(18.r)),
                child: MapLocationPicker(
                  radius: 18.r,
                  borderRadius: BorderRadius.circular(18.w),
                  bottomCardShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18.r)),
                  apiKey: '',
                  hideSearchBar: true,
                  key: const GlobalObjectKey('map'),
                  backButton: const SizedBox(),
                  compassEnabled: false,
                  hideMapTypeButton: true,
                  hideBottomCard: true,
                  hideBackButton: true,
                  hideLocationButton: true,
                  hideMoreOptions: true,
                ),
              ),
              InkWell(
                  onTap: widget.isView
                      ? null
                      : () {
                          selectNewLocation(context);
                        },
                  child: const SizedBox.expand()),
              InkWell(
                onTap: widget.isView
                    ? null
                    : () {
                        selectNewLocation(context);
                      },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: AppTextField(
                    isEnabled: false,
                    color: AppColors.white,
                    hint: "Location...",
                    hintStyle:
                        AppTextStyles.s14w500.copyWith(color: AppColors.black),
                    suffixIcon: Assets.icons.locationIcon.svg(),
                  ),
                ),
              ),
            ],
          ),
        ),
        ErrorText(
          errorText: widget.errorText,
        )
      ],
    );
  }

  void selectNewLocation(BuildContext context) {
    var temp = ref.read(mapLocationProvider.notifier).state;
    LatLng? init;
    if (temp != null) {
      init = LatLng(temp.lat, temp.lng);
    }
    showDialog(
      context: context,
      builder: (context) => Consumer(
        builder: (_, WidgetRef ref, __) {
          return MapLocationPicker(
            hideSearchBar: false,
            currentLatLng: init,
            hideMapTypeButton: true,
            forView: false,
            popOnNextButtonTaped: true,
            mapToolbarEnabled: true,
            apiKey: "",
            onNext: (GeocodingResult? result) {
              Future(
                () => ref.read(mapLocationProvider.notifier).state =
                    result?.geometry.location,
              );
            },
          );
        },
      ),
    );
  }

  LatLng? getInitLocation(Location? location) {
    try {
      return LatLng(location!.lat, location.lng);
      // ignore: empty_catches
    } catch (e) {}
    return null;
  }
}
