import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';

extension AppNavigation on BuildContext {
  void goToSignIn() {
    go(AppRoutes.signIn);
  }

  void pushToSignIn() {
    push(AppRoutes.signIn);
  }
  void goToSignUp() {
    go(AppRoutes.signUp);
  }
  void pushToSignUp() {
    push(AppRoutes.signUp);
  }

  void goToForgotPassword() {
    go(AppRoutes.forgotPassword);
  }
  void pushToForgotPassword() {
    push(AppRoutes.forgotPassword);
  }

  void goToVerifyPhoneNumber() {
    go(AppRoutes.verifyPhoneNumber);
  }

  void goToCreateNewPassword() {
    go(AppRoutes.createNewPassword);
  }

  void goToVerification() {
    go(AppRoutes.verification);
  }

  void goToOnboarding() {
    go(AppRoutes.onboarding);
  }

  void goToHome() {
    go(AppRoutes.home);
  }
  
 void pushToHome() {
    push(AppRoutes.home);
  }
 



  
}