import 'package:finalproject/bottom_navigation.dart';
import 'package:finalproject/data/Category_Repository/category_repository.dart';
import 'package:finalproject/data/User_Repository/user_repository.dart';
import 'package:finalproject/data/repositiories/user_controller.dart';
import 'package:finalproject/dummy_data.dart';
import 'package:finalproject/features/authentication/screens/login%20page/login.dart';
import 'package:finalproject/features/authentication/screens/onboarding.dart';
import 'package:finalproject/features/authentication/screens/verify_email/verify_email.dart';
import 'package:finalproject/utilities/EXCEPTIONS/firebaseauthexception.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  //--------variables----------
  final deviceStorage = GetStorage();
  final _auth = FirebaseAuth.instance;

  //get authenticated user data
  User? get authuser => _auth.currentUser;

  //called from main.dart page on app launch
  @override
  void onReady() {
    //remove nativr splash screen
    FlutterNativeSplash.remove();
    //redirect to the appropirate screen
    screenRedirect();

    Get.put(CategoryRepository()).uploadCategories(DummyData.categories);
  }

  //-----function to show the relevant screen----
  void screenRedirect() async {
    final user = _auth.currentUser;
    if (user != null) {
      if (user.emailVerified) {
        //USER MAIL IS VERIFIED
        Get.offAll(() => BottomNavigation());
      } else {
        //USER MAIL IS NOT VERIFIED
        Get.offAll(() => VerifyEmail(email: _auth.currentUser?.email));
      }
    } else {
      //local storage--------
      deviceStorage.writeIfNull('isFirsttime', true);
      // check if its the first time launching the app
      deviceStorage.read('isFirsttime') != true
          ? Get.offAll(
            () => Login(),
          ) //---redirect to loginscreen if not the first time
          : Get.offAll(
            Onboarding(),
          ); //------redirect to onboarding screen if its first time
    }
  }

  //----------google sign in-----------
  Future<UserCredential?> signinwithgoogle() async {
    try {
      final GoogleSignInAccount? useracoount = await GoogleSignIn().signIn();

      //obtain auth details from the request
      final GoogleSignInAuthentication? googleAuth =
          await useracoount?.authentication;

      //crate a new credential
      final credentials = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );

      //once signin return to the credentials
      return await _auth.signInWithCredential(credentials);
    } on FirebaseAuthException catch (e) {
      throw Tfirebaseauthexception(e.code).message;
    } catch (e) {
      if (kDebugMode) print('Something went wrong :$e');
      return null;
    }
  }

  //----------------------login authentication-------------
  Future<UserCredential> loginwithEmailandPassword(
    String email,
    String password,
  ) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Tfirebaseauthexception(e.code).message;
    } catch (e) {
      throw 'Something went wrong,Please Try again later';
    }
  }

  //-----------------------------EMAIL  PASSWORD SIGNIN----------------------------------
  //----------EMAIL [AUTHENTICATION]

  //EMAIL
  Future<UserCredential> registerwithEmailandPassword(
    String email,
    String password,
  ) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);
      return userCredential;
    } catch (e) {
      throw 'Something went wrong,please try again later';
    }
  }

  //email verification----
  Future<void> sendEmailverification() async {
    try {
      await _auth.currentUser?.sendEmailVerification();
    } catch (e) {
      throw 'something went wrong please try again later';
    }
  }

  //----------FORGET PASSWORD----------
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw 'Something Went Wrong PLease Try again later';
    }
  }

  //-------------logout user---------------
  Future<void> logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn().signOut();
      Get.offAll(() => Login());
    } catch (e) {
      throw 'something went wrong please try again later';
    }
  }

  //RE-------AUTHENTICATION USER
  Future<void> reAuthenticationWithEmailandPassword(
    String email,
    String password,
  ) async {
    try {
      //create a credentiallllllllll
      AuthCredential credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );

      //reauthenticationnnnnnnnnnn
      await _auth.currentUser!.reauthenticateWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw Tfirebaseauthexception(e.code).message;
    } catch (e) {
      throw 'Something Went Wrong.Please Try Again';
    }
  }

  //---------delete profile account
  Future<void> deleteAccount() async {
    try {
      await UserRepository.instance.removeUserRecord(_auth.currentUser!.uid);
      String publicId = UserController.instance.user.value.publicId;
      if (publicId.isNotEmpty) {
        UserRepository.instance.deleteProfilePicture(publicId);
      }
      await _auth.currentUser?.delete();
    } on FirebaseAuthException catch (e) {
      throw Tfirebaseauthexception(e.code).message;
    } catch (e) {
      throw 'Something Went Wrong.Please Try Again';
    }
  }
}
