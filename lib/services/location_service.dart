import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:async';

class LocationService {
  // Request location permission
  Future<bool> requestLocationPermission() async {
    PermissionStatus status = await Permission.location.request();
    
    if (status.isGranted) {
      return true;
    } else if (status.isDenied) {
      return false;
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    }
    return false;
  }

  // Get current location
  Future<Position?> getCurrentLocation() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are disabled. Please enable location in device settings or use manual address input.');
      }

      // Check permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permission denied. Please allow location access.');
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception('Location permissions are permanently denied. Enable in Settings or use manual address.');
      }

      // Get position with timeout
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 15),
      );
      return position;
    } on TimeoutException {
      throw Exception('Location request timed out. Make sure GPS is enabled or set location in emulator settings.');
    } catch (e) {
      if (e.toString().contains('timeout') || e.toString().contains('timed out')) {
        throw Exception('Location timeout. Try: 1) Enable GPS/Location Services 2) For emulator: set location in extended controls 3) Use manual address instead.');
      }
      rethrow;
    }
  }

  // Reverse geocoding: Convert coordinates to address
  Future<String> getAddressFromCoordinates(double latitude, double longitude) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);
      
      if (placemarks.isEmpty) {
        return 'Address not found';
      }

      Placemark place = placemarks[0];
      String address = '';
      
      if (place.street != null && place.street!.isNotEmpty) {
        address += '${place.street}, ';
      }
      if (place.locality != null && place.locality!.isNotEmpty) {
        address += '${place.locality}, ';
      }
      if (place.administrativeArea != null && place.administrativeArea!.isNotEmpty) {
        address += '${place.administrativeArea}, ';
      }
      if (place.country != null && place.country!.isNotEmpty) {
        address += place.country!;
      }

      return address.isNotEmpty ? address : 'Unknown location';
    } catch (e) {
      throw Exception('Error getting address: $e');
    }
  }

  // Forward geocoding: Convert address to coordinates
  Future<Map<String, double>> getCoordinatesFromAddress(String address) async {
    try {
      if (address.trim().isEmpty) {
        throw Exception('Address cannot be empty');
      }

      List<Location> locations = await locationFromAddress(address);
      
      if (locations.isEmpty) {
        throw Exception('No coordinates found for this address');
      }

      Location location = locations[0];
      return {
        'latitude': location.latitude,
        'longitude': location.longitude,
      };
    } catch (e) {
      throw Exception('Error getting coordinates: $e');
    }
  }
}
