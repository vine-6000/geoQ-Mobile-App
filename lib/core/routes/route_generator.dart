import 'package:flutter/material.dart';
import 'package:mobile_geofencing_app/features/authentication/Signuppage.dart';
import '../routes/app_routes.dart';

//starting routes
import '../../features/Opeenningpage.dart';
import '../../features/Getstarted.dart';

// // Auth imports
import '../../features/authentication/Loginpage.dart';
// import '../../auth/LogInSystem/SignUp.dart';
import '../../features/authentication/EmailVerification.dart';
import '../../features/authentication/Verified!.dart';
// import '../../auth/LogInSystem/ForgotPassword.dart';

// // Home import
import '../../features/home/Homepage.dart';

// // Leaderboard import
// import '../../features/Leaderboard/Leaderboards.dart';

// // Timeline imports
// import '../../features/Timeline(Dates)/Timeline.dart';

// import '../../features/Timeline(Dates)/Memories3Layouts.dart';

// // Service import
// import '../../features/Service/Customerservice.dart';

// // MembersList imports
// import '../../features/MembersList/AppandNavbar.dart';
// import '../../features/MembersList/TeachersList.dart';
// import '../../features/MembersList/StudentsList.dart';

// // Comments import
// import '../../features/Comments/UserComments.dart';

// // Test import
// import '../../features/Test/Seeusertest.dart';

// // Navigation drawer imports
// import '../../features/home/NavigationDrawerpages/ManageUserAccount/ManageAccount.dart';
// import '../../features/home/NavigationDrawerpages/ManageUserAccount/EditUserAccount.dart';
// import '../../features/home/NavigationDrawerpages/AboutPhone.dart';
// import '../../features/home/NavigationDrawerpages/CurrentUpdate.dart';

// //Loading screen
// import '../../Loadingscreen/loading_screen.dart';

//Circularnumpicker

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      //starting page
      case AppRoutes.oppening:
        return MaterialPageRoute(builder: (_) => const Oppenningpage());

      case AppRoutes.getstarted:
        return MaterialPageRoute(builder: (_) => const Getstarted());
      // Auth routes
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const Loginpage());

      case AppRoutes.signup:
        return MaterialPageRoute(builder: (_) => const Signuppage());

      // case AppRoutes.forgotPassword:
      //   return MaterialPageRoute(builder: (_) => const Forgotpassword());

      case AppRoutes.emailverify:
        return MaterialPageRoute(builder: (_) => const Verrifyingemail());

      case AppRoutes.emailverified:
        return MaterialPageRoute(builder: (_) => const Verified());

      // // Home
      case AppRoutes.homepage:
        return MaterialPageRoute(builder: (_) => const Homepage());

      // // Main pages
      // case AppRoutes.leaderboards:
      //   return MaterialPageRoute(builder: (_) => const Leaderboards());

      // case AppRoutes.timeline:
      //   return MaterialPageRoute(builder: (_) => const Timeline());

      // case AppRoutes.customerService:
      //   return MaterialPageRoute(builder: (_) => const Customerservice());

      // // Members
      // case AppRoutes.appAndNavbar:
      //   return MaterialPageRoute(builder: (_) => const AppandNavbar());

      // case AppRoutes.teachersList:
      //   return MaterialPageRoute(builder: (_) => const TeachersList());

      // case AppRoutes.studentsList:
      //   return MaterialPageRoute(builder: (_) => const StudentsList());

      // // Timeline/Memories

      // case AppRoutes.memories3Layouts:
      //   return MaterialPageRoute(builder: (_) => const Memories3Layouts1());

      // // user comments

      // case AppRoutes.userComments:
      //   return MaterialPageRoute(builder: (_) => const Usercomments());

      // // Navigation drawer pages
      // case AppRoutes.manageAccount:
      //   return MaterialPageRoute(builder: (_) => const ManageAccount());

      // case AppRoutes.editaccount:
      //   return MaterialPageRoute(builder: (_) => const Edituseraccount());

      // case AppRoutes.aboutPhone:
      //   return MaterialPageRoute(builder: (_) => const AboutPhone());

      // case AppRoutes.currentUpdate:
      //   return MaterialPageRoute(builder: (_) => const CurrentUpdate());

      // // Test/Debug
      // case AppRoutes.see:
      //   return MaterialPageRoute(builder: (_) => const Seeusertest());

      // // Loadingscreen
      // case AppRoutes.loading:
      //   return MaterialPageRoute(builder: (_) => const LoadingScreen());

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (context) => Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.search_off_rounded,
                  size: 96,
                  color: Colors.grey.shade600,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Page Not Found',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
                const Text(
                  'Error 404 (I think...)',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'The page you’re looking for doesn’t exist\nsorry for the incovinience.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Go back'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
