import 'package:go_router/go_router.dart';
import 'package:market_place_car/features/auth/screens/create_new_password_screen.dart';
import 'package:market_place_car/features/auth/screens/forgot_password_screen.dart';
import 'package:market_place_car/features/auth/screens/sign_in_screen.dart';
import 'package:market_place_car/features/auth/screens/sign_up_screen.dart';
import 'package:market_place_car/features/auth/screens/verification_screen.dart';
import 'package:market_place_car/features/auth/screens/verify_phone_number_screen.dart';
import 'package:market_place_car/features/onboarding/screens/onboarding_screen.dart';
// import '../../features/auth/screens/create_new_password_screen.dart';
// import '../../features/auth/screens/forgot_password_screen.dart';
// import '../../features/auth/screens/sign_in_screen.dart';
// import '../../features/auth/screens/sign_up_screen.dart';
// import '../../features/auth/screens/verification_screen.dart';
// import '../../features/auth/screens/verify_phone_number_screen.dart';
// import '../../features/splash/screens/splash_screen.dart';
import 'app_routes.dart';


   final GoRouter router = GoRouter(
    initialLocation: AppRoutes.onboarding,
    routes: [
      // GoRoute(
      //   path: AppRoutes.splash,
      //   builder: (context, state) => const SplashScreen(),
      // ),
       GoRoute(
      path: "/onboarding",
      builder: (context, state) =>  OnBoardingScreen(),
    ),
      // Auth
      GoRoute(
        path: AppRoutes.signIn,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.verifyPhoneNumber,
        builder: (context, state) => const VerifyPhoneNumberScreen(),
      ),
      GoRoute(
        path: AppRoutes.createNewPassword,
        builder: (context, state) => const CreateNewPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.verification,
        builder: (context, state) => const VerificationScreen(),
      ),
    ],
  );

// الانتقال الى شاشة
//context.push(AppRoutes.signUp);
// استبدل  الشاشة الحالية
//context.go(AppRoutes.home);