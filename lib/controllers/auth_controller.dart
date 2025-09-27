import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  var currentUser = Rxn<User>();

  @override
  void onInit() {
    super.onInit();
    currentUser.value = _auth.currentUser;
    _auth.authStateChanges().listen((user) {
      currentUser.value = user;
    });
  }

  
  Future<void> Register(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      currentUser.value = userCredential.user;
    } on FirebaseAuthException catch (e) {
      throw e;
    }
  }

  
  Future<bool> Login(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      currentUser.value = userCredential.user;
      return true;
    } on FirebaseAuthException catch (e) {
      print("Login error: ${e.message}");
      return false;
    }
  }

  // Logout
  Future<void> Logout() async {
    await _auth.signOut();
    currentUser.value = null;
  }

  // Recuperar contraseña
  Future<void> ResetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }
}
