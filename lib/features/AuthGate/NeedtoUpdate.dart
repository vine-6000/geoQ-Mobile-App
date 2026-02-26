import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/core/Decoration/Colors.dart';
import 'package:mobile_geofencing_app/core/widgets/Snakcbar.dart';
import 'package:mobile_geofencing_app/features/AuthGate/Opeenningpage.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateRequiredPage extends StatefulWidget {
  final String currentVersion;
  final String requiredVersion;

  const UpdateRequiredPage({
    super.key,
    required this.currentVersion,
    required this.requiredVersion,
  });

  @override
  State<UpdateRequiredPage> createState() => _UpdateRequiredPageState();
}
// ... existing imports

class _UpdateRequiredPageState extends State<UpdateRequiredPage> {
  Future<void> _launchURL() async {
    final Uri url = Uri.parse(
      'https://drive.google.com/drive/folders/1wg6ZC0CEqFYO7vw7fPwiJSWGfxAziU8a',
    );

    try {
      // mode: LaunchMode.externalApplication is the best choice here
      // as it avoids Google Drive login issues inside an in-app webview.
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        throw Exception('Could not launch $url');
      }
    } catch (e) {
      if (mounted) {
        showBeautifulSnackBar(
          context,
          message: "Could not open the link. Please check your internet.",
          type: SnackBarType.error,
        );
      }
      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQueryData = MediaQuery.of(context);

    return MediaQuery(
      data: mediaQueryData.copyWith(textScaler: TextScaler.noScaling),
      child: PopScope(
        canPop: false, // Locks the user on this screen
        child: Scaffold(
          body: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 30),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.blue.shade50, Appcolors.defBGcolor],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.system_update_alt_rounded,
                    size: 80,
                    color: Colors.blueAccent,
                  ),
                ),
                const SizedBox(height: 40),
                Text(
                  "New Version Available",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Appcolors.black,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "A newer version of the app is required to continue. This update includes critical geofencing improvements.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _versionChip("Current: ${widget.currentVersion}"),
                    const SizedBox(width: 10),
                    _versionChip(
                      "Required: ${widget.requiredVersion}",
                      isHighlight: true,
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    // FIXED: Removed the () so it doesn't auto-run
                    onPressed: _launchURL,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Appcolors.defButtonColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 5,
                    ),
                    child: const Text(
                      "UPDATE NOW",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _versionChip(String label, {bool isHighlight = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isHighlight ? Colors.blue.shade100 : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal,
          color: isHighlight ? Colors.blue.shade800 : Colors.grey.shade700,
        ),
      ),
    );
  }
}
