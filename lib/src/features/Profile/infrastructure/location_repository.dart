import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:soulee/src/features/Profile/domain/interface/i_location_repository.dart';
import 'package:soulee/src/features/Profile/domain/models/location_model.dart';
import 'package:soulee/src/features/auth/infrastructure/auth_repository.dart';

import '../../../core/helpers/dio_helper.dart';

class LocationRepository implements ILocationRepository {
  final String _apiKey;
  final FirebaseFirestore _firestore;

  LocationRepository(this._apiKey, this._firestore);

  @override
  Future<List<Location>> searchPlaces(String query) async {
    final data = {'textQuery': query};

    final headers = {
      'Content-Type': 'application/json',
      'X-Goog-Api-Key': _apiKey,
      'X-Goog-FieldMask': 'places.displayName,places.formattedAddress',
    };

    final response = await DioHelper.post(
      'places:searchText',
      data: data,
      headers: headers,
      overrideBaseUrl: 'https://places.googleapis.com/v1/',
    );

    final List results = response['places'] ?? [];

    return results.map((place) {
      final name = place['displayName']?['text'] ?? '';
      final address = place['formattedAddress'] ?? '';
      return Location(name: name, address: address);
    }).toList();
  }

  @override
  Future<void> saveLocation(Location location) async {
    print(await AuthRepository().getCurrentUserData());
    // await _firestore.collection('individuals').doc('').collection('locations').add(location.toJson());
  }
}
