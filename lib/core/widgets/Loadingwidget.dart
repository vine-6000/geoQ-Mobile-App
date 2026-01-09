import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/Decoration/Textstyles.dart';

// class Loadingwidget extends StatefulWidget {
//   const Loadingwidget({super.key});

//   @override
//   State<Loadingwidget> createState() => _LoadingwidgetState();
// }

// class _LoadingwidgetState extends State<Loadingwidget> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: MediaQuery.of(context).size.width,
//       height: MediaQuery.of(context).size.height,
//       color: Colors.black38,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           CircularProgressIndicator(
//             strokeWidth: 4.5,
//             color: Appcolors.defTextColor,
//             backgroundColor: Colors.transparent,
//           ),
//           SizedBox(height: 10),
//           boldlato("Laoading...", Appcolors.white, 14, 2),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'dart:math' as math;

class Loadingwidget extends StatefulWidget {
  const Loadingwidget({super.key});

  @override
  State<Loadingwidget> createState() => _LoadingwidgetState();
}

class _LoadingwidgetState extends State<Loadingwidget>
    with TickerProviderStateMixin {
  late AnimationController _carController;
  late AnimationController _pulseController;
  late Animation<double> _carAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    // Car movement animation
    _carController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _carAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _carController, curve: Curves.easeInOut));

    // Pulse animation for geofence
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _carController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      color: Colors.black54,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Animated geofence and car
          SizedBox(
            width: 200,
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Pulsing geofence circles
                AnimatedBuilder(
                  animation: _pulseAnimation,
                  builder: (context, child) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        // Outer pulse
                        Container(
                          width: 160 * _pulseAnimation.value,
                          height: 160 * _pulseAnimation.value,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.blue.withOpacity(0.3),
                              width: 2,
                            ),
                          ),
                        ),
                        // Middle pulse
                        Container(
                          width: 120 * (1.2 - (_pulseAnimation.value - 0.8)),
                          height: 120 * (1.2 - (_pulseAnimation.value - 0.8)),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.blue.withOpacity(0.5),
                              width: 2,
                            ),
                          ),
                        ),
                        // Inner geofence
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blue.withOpacity(0.1),
                            border: Border.all(color: Colors.blue, width: 3),
                          ),
                        ),
                      ],
                    );
                  },
                ),

                // Moving car around the circle
                AnimatedBuilder(
                  animation: _carAnimation,
                  builder: (context, child) {
                    final angle = -(_carAnimation.value * 2 * math.pi);
                    final radius = 50.0;
                    final x = radius * math.cos(angle);
                    final y = radius * math.sin(angle);

                    return Transform.translate(
                      offset: Offset(x, y),
                      child: Transform.rotate(
                        angle: angle + math.pi / 2,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.5),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Text("🚗", style: TextStyle(fontSize: 30)),

                          // const Icon(
                          //   Icons.four_g_plus_mobiledata,
                          //   color: Colors.blue,
                          //   size: 24,
                          // ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Loading text
          const Text(
            'Tracking Location...',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),

          const SizedBox(height: 8),

          // Dots animation
          AnimatedBuilder(
            animation: _carController,
            builder: (context, child) {
              final progress = (_carController.value * 3).floor();
              String dots = '.' * ((progress % 3) + 1);
              return Text(
                'Please wait$dots',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 14,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
