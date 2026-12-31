import 'package:flutter/material.dart';
import '../models/planet_model.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
class PlanetDetailsScreen extends StatelessWidget {
  final PlanetModel planet;

  const PlanetDetailsScreen({
    super.key,
    required this.planet,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 140,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/planet_header.png',
                    fit: BoxFit.cover,
                  ),

                  Center(
                    child: Padding(
                        padding: const EdgeInsets.only(bottom: 35),
                    child: Text(
                      planet.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ),
                  Positioned(
                    left: 15,
                    top: 20,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF4545),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    planet.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),
                  Center(
                    child: SizedBox(
                      width: 300,
                      height: 300,
                      child: ModelViewer(
                        src: planet.model3D,
                        autoRotate: true,
                        cameraControls: true,
                        backgroundColor: Colors.transparent,
                      ),
                    ),
                  ),
                  const SizedBox(height: 35),
                  const Text(
                    'About',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    planet.about,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 20),
                  buildInfo(
                    'Distance from Sun (km)',
                    planet.distance,
                  ),

                  buildInfo(
                    'Length of Day (hours)',
                    planet.lengthOfDay,
                  ),

                  buildInfo(
                    'Orbital Period (Earth years)',
                    planet.orbitalPeriod,
                  ),

                  buildInfo(
                    'Radius (km)',
                    planet.radius,
                  ),

                  buildInfo(
                    'Mass (kg)',
                    planet.mass,
                  ),

                  buildInfo(
                    'Gravity (m/s²)',
                    planet.gravity,
                  ),

                  buildInfo(
                    'Surface Area (km²)',
                    planet.surfaceArea,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInfo(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$title : ',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}