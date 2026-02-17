/*
import 'package:dartz/dartz.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';

import '../../../core/unified_api/error/failure.dart';
import '../helper.dart';
import 'locale_keys.dart';

class LocationService {
  static DataResponse<LocationData> getUserLocation() async {
    Location location = Location();

    bool serviceEnabled;
    PermissionStatus permissionGranted;
    LocationData locationData;

    serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return Left(
          ServerFailure(
            message: LocaleKeys.errorMassegePernssionlocationdeny.tr(),
          ),
        );
      }
    }

    permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted == PermissionStatus.deniedForever) {
        return Left(
          ServerFailure(
            message: LocaleKeys.errorMassegePernssionlocationalwaysdeny.tr(),
          ),
        );
      }
      if (permissionGranted != PermissionStatus.granted) {
        return Left(
          ServerFailure(
            message: LocaleKeys.errorMassegePernssionlocationdeny.tr(),
          ),
        );
      }
    }

    locationData = await location.getLocation();
    return Right(locationData);
  }

  static Future<List<geocoding.Placemark>> getAddressText(LatLng latLng) async {
    List<geocoding.Placemark> placemarks = await geocoding
        .placemarkFromCoordinates(latLng.latitude, latLng.longitude);
    return placemarks;
    // geocoding.Placemark place = placemarks[0];
    // String address = '${place.locality}, ${place.country} ';
    // return address;
  }
}
*/