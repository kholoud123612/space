import 'package:flutter/services.dart';
import 'package:csv/csv.dart';
import '../models/planet_model.dart';

Future<List<PlanetModel>> loadPlanets() async {
  final csvData = await rootBundle.loadString(
    'assets/Solar System Data - Sheet1.csv',
  );

  final rows = const CsvToListConverter(
    eol: '\n',
    shouldParseNumbers: false,
  ).convert(csvData);

  return rows.skip(1).map((row) {
    return PlanetModel(
      name: row[0].toString(),
      image: 'assets/${row[1]}',
      model3D: 'assets/models/${row[2]}',
      title: row[3].toString(),
      about: row[4].toString(),
      distance: row[5].toString(),
      lengthOfDay: row[6].toString(),
      orbitalPeriod: row[7].toString(),
      radius: row[8].toString(),
      mass: row[9].toString(),
      gravity: row[10].toString(),
      surfaceArea: row[11].toString(),
    );
  }).toList();
}