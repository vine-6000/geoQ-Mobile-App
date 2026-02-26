import 'package:flutter/material.dart';

import 'package:mobile_geofencing_app/features/authentication/Signuppage.dart';
import '../routes/app_routes.dart';

//starting routes
import '../../features/AuthGate/Opeenningpage.dart';
import '../../features/AuthGate/Getstarted.dart';

// // Auth imports
import '../../features/authentication/Loginpage.dart';
import '../../features/authentication/EmailVerification.dart';
import '../../features/authentication/Userverified.dart';
import 'package:mobile_geofencing_app/features/authentication/ForgotPasswordPage.dart';

// Home import
import '../../features/home/Homepage.dart';

// carInfo
import '../../features/viewCars/AddUserCars.dart';
import '../../features/viewCars/EditUserCar.dart';
import '../../features/viewCars/ViewuserCars.dart';

//user already signed in
import '../../features/AuthGate/SignedinUser.dart';

import 'package:mobile_geofencing_app/features/AuthGate/Authgate.dart';

//Homepage and location gate
import '../../features/HP_and_Loc_Gate.dart';

//User profile editing
import '../../features/Userprofile/EditUserProfile.dart';
import '../../features/Userprofile/EditUserRole.dart';
import '../../features/Userprofile/ChangePassAccountVerification.dart';
import '../../features/Userprofile/ChangeEmailAccountVerification.dart';
import 'package:mobile_geofencing_app/features/Userprofile/ChangeEmailSent.dart';
// Delete account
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

      case AppRoutes.emailverify:
        return MaterialPageRoute(builder: (_) => const Verrifyingemail());

      case AppRoutes.emailverified:
        return MaterialPageRoute(builder: (_) => const Verified());

      // Home
      case AppRoutes.homepage:
        return MaterialPageRoute(builder: (_) => const Homepage());

      // CarsInfo
      case AppRoutes.addcars:
        return MaterialPageRoute(builder: (_) => const Addcarui());

      case AppRoutes.viewcars:
        return MaterialPageRoute(builder: (_) => const ViewuserCars());

      case AppRoutes.editCarUi:
        return MaterialPageRoute(
          builder: (_) => const EditCarUi(),
          settings: settings,
        );

      case AppRoutes.signedinpage:
        return MaterialPageRoute(builder: (_) => const Signedinpage());

      case AppRoutes.authgate:
        return MaterialPageRoute(builder: (_) => const Authgate());

      case AppRoutes.hpAndLocGate:
        return MaterialPageRoute(builder: (_) => const HpAndLocGate());

      //User Profile viewing

      case AppRoutes.editprofile:
        return MaterialPageRoute(builder: (_) => const Edituserprofile());

      case AppRoutes.editrole:
        return MaterialPageRoute(builder: (_) => const Edituserrole());

      case AppRoutes.changepassaccountverification:
        return MaterialPageRoute(
          builder: (_) => const Changepassaccountverification(),
        );

      case AppRoutes.changeemailaccountverification:
        return MaterialPageRoute(
          builder: (_) => const Changeemailaccountverification(),
        );

      case AppRoutes.changeEamilVeirfy:
        return MaterialPageRoute(
          builder: (_) => const Changeemailsent(),
          settings: settings,
        );

           case AppRoutes.resetpassword:
        return MaterialPageRoute(
          builder: (_) => const Forgotpasswordpage(),
        );

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (context) {
        // We get the context here, inside the builder!
        final mediaQueryData = MediaQuery.of(context);

        return MediaQuery(
          data: mediaQueryData.copyWith(textScaler: TextScaler.noScaling),
          child: Scaffold(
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
                      'The page you’re looking for doesn’t exist\nsorry for the inconvenience.',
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
      },
    );
  }
}
