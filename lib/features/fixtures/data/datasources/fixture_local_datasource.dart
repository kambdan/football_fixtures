import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/fixture_model.dart';
import '../../../../core/constants/app_constants.dart';

/// Local data source for fixtures - Reads from JSON asset
abstract class FixtureLocalDataSource {
  Future<List<FixtureModel>> getFixtures();
}

class FixtureLocalDataSourceImpl implements FixtureLocalDataSource {
  @override
  Future<List<FixtureModel>> getFixtures() async {
    try {
      final String jsonString = await rootBundle.loadString(
        AppConstants.fixturesJsonPath,
      );

      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> fixturesJson = jsonData['response'];

      return fixturesJson
          .map((json) => FixtureModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to load fixtures from JSON: $e');
    }
  }
}
