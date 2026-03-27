// import 'dart:io' show Platform;
// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:google_sign_in/google_sign_in.dart';

// // ถ้าไม่ได้ใช้สองหน้าด้านล่างจริง ๆ ลบ import ออกได้
// import 'package:ggez2/Screen/signup2_screen.dart';
// import 'package:ggez2/Screen/signup_screen.dart';

// class LoginScreennn extends StatefulWidget {
//   const LoginScreennn({super.key});

//   @override
//   State<LoginScreennn> createState() => _LoginScreennnState();
// }

// class _LoginScreennnState extends State<LoginScreennn> with TickerProviderStateMixin {
//   final _formKey = GlobalKey<FormState>();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _emailFocusNode = FocusNode();
//   final _passwordFocusNode = FocusNode();

//   // Firebase
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   // Google Sign-In
//   final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  

//   bool _isPasswordVisible = false;
//   bool _isLoading = false;
//   bool _isEmailFocused = false;
//   bool _isPasswordFocused = false;

//   late final AnimationController _fadeController;
//   late final AnimationController _slideController;
//   late final AnimationController _fieldController;
//   late final AnimationController _logoController;
//   late final AnimationController _pulseController;
//   late final Animation<double> _fadeAnimation;
//   late final Animation<Offset> _slideAnimation;
//   late final Animation<double> _fieldFadeAnimation;
//   late final Animation<double> _logoScaleAnimation;
//   late final Animation<double> _logoRotationAnimation;
//   late final Animation<double> _pulseAnimation;

//   @override
//   void initState() {
//     super.initState();

//     _fadeController  = AnimationController(duration: const Duration(milliseconds: 1200), vsync: this);
//     _slideController = AnimationController(duration: const Duration(milliseconds: 800),  vsync: this);
//     _fieldController = AnimationController(duration: const Duration(milliseconds: 600),  vsync: this);
//     _logoController  = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this);
//     _pulseController = AnimationController(duration: const Duration(milliseconds: 2000), vsync: this);

//     _fadeAnimation  = CurvedAnimation(parent: _fadeController,  curve: Curves.easeInOut);
//     _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
//         .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));
//     _fieldFadeAnimation     = CurvedAnimation(parent: _fieldController, curve: Curves.easeInOut);
//     _logoScaleAnimation     = Tween<double>(begin: 0.0, end: 1.0)
//         .animate(CurvedAnimation(parent: _logoController, curve: Curves.elasticOut));
//     _logoRotationAnimation  = Tween<double>(begin: 0.0, end: 0.1)
//         .animate(CurvedAnimation(parent: _logoController, curve: Curves.easeInOut));
//     _pulseAnimation         = Tween<double>(begin: 1.0, end: 1.05)
//         .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));

//     _emailFocusNode.addListener(() => setState(() => _isEmailFocused    = _emailFocusNode.hasFocus));
//     _passwordFocusNode.addListener(() => setState(() => _isPasswordFocused = _passwordFocusNode.hasFocus));

//     _fadeController.forward();
//     Future.delayed(const Duration(milliseconds: 200), _logoController.forward);
//     Future.delayed(const Duration(milliseconds: 300), _slideController.forward);
//     Future.delayed(const Duration(milliseconds: 600), _fieldController.forward);
//     Future.delayed(const Duration(milliseconds: 1000), () => _pulseController.repeat(reverse: true));
//   }

//   @override
//   void dispose() {
//     _fadeController.dispose();
//     _slideController.dispose();
//     _fieldController.dispose();
//     _logoController.dispose();
//     _pulseController.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     _emailFocusNode.dispose();
//     _passwordFocusNode.dispose();
//     super.dispose();
//   }

//   // ------------------------------------------------------------------
//   // Auth: Email/Password
//   // ------------------------------------------------------------------
//   Future<void> _handleSignIn() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => _isLoading = true);
//     HapticFeedback.lightImpact();

//     try {
//       final cred = await _auth.signInWithEmailAndPassword(
//         email: _emailController.text.trim(),
//         password: _passwordController.text.trim(),
//       );

//       // อัปเดต Firestore แบบไม่บล็อกการนำทาง
//       try { await _updateUserInFirestore(cred.user!); } catch (e) { debugPrint('Firestore update failed (non-blocking): $e'); }

//       if (!mounted) return;

//       // 👉 นำทางทันที
//       Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);

//       // SnackBar (เลือกจะแสดงหรือไม่ก็ได้)
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Row(
//             children: [Icon(Icons.check_circle, color: Colors.white), SizedBox(width: 8), Text('Login successful!')],
//           ),
//           backgroundColor: const Color(0xFF4CAF50),
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//       );
//     } on FirebaseAuthException catch (e) {
//       _showErrorMessage(_getFirebaseErrorMessage(e.code));
//     } catch (_) {
//       _showErrorMessage('An unexpected error occurred. Please try again.');
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }

//   // ------------------------------------------------------------------
//   // Auth: Google Sign-In (Android/iOS/Web ครอบคลุม)
//   // ------------------------------------------------------------------
//   Future<void> _handleGoogleSignIn() async {
//     setState(() => _isLoading = true);
//     HapticFeedback.selectionClick();

//     try {
//       UserCredential userCred;

//       if (kIsWeb) {
//         // Web ใช้ Popup
//         final provider = GoogleAuthProvider()
//           ..addScope('email')
//           ..addScope('profile');
//         userCred = await FirebaseAuth.instance.signInWithPopup(provider);
//       } else {
//         // Android/iOS ใช้แพ็กเกจ google_sign_in
//         final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();
//         if (googleUser == null) { setState(() => _isLoading = false); return; } // ผู้ใช้ยกเลิก

//         final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

//         final credential = GoogleAuthProvider.credential(
//           idToken: googleAuth.idToken,
//         );

//         userCred = await FirebaseAuth.instance.signInWithCredential(credential);
//       }

//       // อัปเดต Firestore แบบไม่บล็อกการนำทาง
//       try { await _updateUserInFirestore(userCred.user!); } catch (e) { debugPrint('Firestore update failed (non-blocking): $e'); }

//       if (!mounted) return;

//       // 👉 นำทางทันที
//       Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Row(
//             children: [Icon(Icons.check_circle, color: Colors.white), SizedBox(width: 8), Text('Google login successful!')],
//           ),
//           backgroundColor: const Color(0xFF4CAF50),
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//       );
//     } on FirebaseAuthException catch (e) {
//       _showErrorMessage(_getFirebaseErrorMessage(e.code));
//     } catch (e) {
//       _showErrorMessage('Google sign in failed. Please try again.');
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }

//   Future<void> _updateUserInFirestore(User user) async {
//     try {
//       final doc = _firestore.collection('users').doc(user.uid);
//       final snap = await doc.get();

//       final data = {
//         'email': user.email,
//         'displayName': user.displayName ?? 'User',
//         'photoURL': user.photoURL,
//         'lastLoginAt': FieldValue.serverTimestamp(),
//         'updatedAt': FieldValue.serverTimestamp(),
//         if (!snap.exists) ...{
//           'createdAt': FieldValue.serverTimestamp(),
//           'isActive': true,
//         },
//       };

//       await doc.set(data, SetOptions(merge: true));
//     } catch (e) {
//       debugPrint('Error updating user in Firestore: $e');
//     }
//   }

//   void _showErrorMessage(String message) {
//     if (!mounted) return;
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Row(children: [
//           const Icon(Icons.error_outline, color: Colors.white),
//           const SizedBox(width: 8),
//           Expanded(child: Text(message)),
//         ]),
//         backgroundColor: const Color(0xFFEF4444),
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       ),
//     );
//   }

//   String _getFirebaseErrorMessage(String errorCode) {
//     switch (errorCode) {
//       case 'user-not-found': return 'No user found with this email address.';
//       case 'wrong-password': return 'Incorrect password. Please try again.';
//       case 'invalid-email': return 'Please enter a valid email address.';
//       case 'user-disabled': return 'This account has been disabled.';
//       case 'too-many-requests': return 'Too many failed attempts. Please try again later.';
//       case 'operation-not-allowed': return 'Email/password accounts are not enabled.';
//       case 'weak-password': return 'The password provided is too weak.';
//       case 'email-already-in-use': return 'An account already exists with this email address.';
//       case 'account-exists-with-different-credential': return 'This email already uses another sign-in method.';
//       default: return 'Login failed. Please check your credentials and try again.';
//     }
//   }

//   Future<void> _handleForgotPassword() async {
//     final c = TextEditingController();
//     showDialog(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         backgroundColor: const Color(0xFF1A0B42),
//         title: const Text('Reset Password', style: TextStyle(color: Colors.white)),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text('Enter your email address and we\'ll send you a reset link.', style: TextStyle(color: Colors.white70)),
//             const SizedBox(height: 16),
//             TextFormField(
//               controller: c,
//               keyboardType: TextInputType.emailAddress,
//               style: const TextStyle(color: Colors.white),
//               decoration: InputDecoration(
//                 hintText: 'Email address',
//                 hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
//                 filled: true,
//                 fillColor: Colors.white.withOpacity(0.1),
//                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6366F1)),
//             onPressed: () async {
//               if (c.text.trim().isEmpty) return;
//               try {
//                 await _auth.sendPasswordResetEmail(email: c.text.trim());
//                 if (mounted) Navigator.pop(ctx);
//                 _showErrorMessage('Password reset email sent!');
//               } catch (_) {
//                 _showErrorMessage('Error sending reset email. Please try again.');
//               }
//             },
//             child: const Text('Send Reset Link'),
//           ),
//         ],
//       ),
//     );
//   }

//   // -------------------- UI --------------------
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final isCompact = size.height < 750;
//     final isVeryCompact = size.height < 650;

//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft, end: Alignment.bottomRight,
//             colors: [Color(0xFF0A0A23), Color(0xFF1A0B42), Color(0xFF2D1B54), Color(0xFF0F172A)],
//             stops: [0.0, 0.3, 0.7, 1.0],
//           ),
//         ),
//         child: SafeArea(
//           child: FadeTransition(
//             opacity: _fadeAnimation,
//             child: SlideTransition(
//               position: _slideAnimation,
//               child: LayoutBuilder(
//                 builder: (context, constraints) {
//                   return SingleChildScrollView(
//                     physics: const BouncingScrollPhysics(),
//                     child: ConstrainedBox(
//                       constraints: BoxConstraints(minHeight: constraints.maxHeight),
//                       child: Padding(
//                         padding: EdgeInsets.symmetric(horizontal: isVeryCompact ? 16.0 : (isCompact ? 20.0 : 24.0)),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.stretch,
//                           children: [
//                             SizedBox(height: isVeryCompact ? 8 : (isCompact ? 16 : 20)),
//                             _buildLogo(isCompact: isCompact, isVeryCompact: isVeryCompact),
//                             SizedBox(height: isVeryCompact ? 12 : (isCompact ? 16 : 24)),
//                             _buildWelcomeText(isCompact: isCompact, isVeryCompact: isVeryCompact),
//                             SizedBox(height: isVeryCompact ? 16 : (isCompact ? 20 : 24)),
//                             FadeTransition(opacity: _fieldFadeAnimation, child: _buildLoginForm(isCompact: isCompact, isVeryCompact: isVeryCompact)),
//                             SizedBox(height: isVeryCompact ? 12 : (isCompact ? 16 : 20)),
//                             _buildSignInButton(isCompact: isCompact, isVeryCompact: isVeryCompact),
//                             SizedBox(height: isVeryCompact ? 12 : (isCompact ? 16 : 20)),
//                             _buildSocialLogin(isCompact: isCompact, isVeryCompact: isVeryCompact),
//                             SizedBox(height: isVeryCompact ? 12 : (isCompact ? 16 : 20)),
//                             _buildRegisterLink(),
//                             SizedBox(height: isVeryCompact ? 8 : (isCompact ? 12 : 16)),
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildModernTextField({
//     required TextEditingController controller,
//     required FocusNode focusNode,
//     required String hintText,
//     required IconData prefixIcon,
//     required bool isFocused,
//     required bool isCompact,
//     required bool isVeryCompact,
//     required String? Function(String?) validator,
//     TextInputType? keyboardType,
//     bool obscureText = false,
//     Widget? suffixIcon,
//   }) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 200),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: isFocused ? const Color(0xFF6366F1) : Colors.white.withOpacity(0.2), width: isFocused ? 2 : 1),
//         color: Colors.white.withOpacity(0.05),
//       ),
//       child: TextFormField(
//         controller: controller,
//         focusNode: focusNode,
//         keyboardType: keyboardType,
//         obscureText: obscureText,
//         validator: validator,
//         style: TextStyle(color: Colors.white, fontSize: isVeryCompact ? 14 : (isCompact ? 15 : 16)),
//         decoration: InputDecoration(
//           hintText: hintText,
//           hintStyle: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: isVeryCompact ? 14 : (isCompact ? 15 : 16)),
//           prefixIcon: Icon(prefixIcon, color: isFocused ? const Color(0xFF6366F1) : Colors.white.withOpacity(0.6), size: isVeryCompact ? 18 : 20),
//           suffixIcon: suffixIcon,
//           border: InputBorder.none,
//           contentPadding: EdgeInsets.symmetric(horizontal: isVeryCompact ? 12 : 14, vertical: isVeryCompact ? 12 : (isCompact ? 14 : 16)),
//         ),
//       ),
//     );
//   }

//   Widget _buildSocialLogin({required bool isCompact, required bool isVeryCompact}) {
//     return Column(
//       children: [
//         Text('Or continue with', style: TextStyle(fontSize: isVeryCompact ? 12 : 13, fontWeight: FontWeight.w500, color: Colors.white.withOpacity(0.7))),
//         SizedBox(height: isVeryCompact ? 10 : 12),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             _buildSocialButton(
//               onTap: _handleGoogleSignIn, // ← เรียก Google Sign-In ที่เราเสียบให้ใหม่
//               isCompact: isCompact,
//               isVeryCompact: isVeryCompact,
//               child: ClipOval(
//                 child: Image.asset(
//                   'assets/images/icons/google.png',
//                   width: isVeryCompact ? 20 : (isCompact ? 22 : 24),
//                   height: isVeryCompact ? 20 : (isCompact ? 22 : 24),
//                   fit: BoxFit.contain,
//                   errorBuilder: (_, __, ___) => Icon(Icons.g_mobiledata, color: const Color(0xFF4285F4), size: isVeryCompact ? 20 : (isCompact ? 22 : 24)),
//                 ),
//               ),
//             ),
//             SizedBox(width: isVeryCompact ? 10 : 12),
//             _buildSocialButton(
//               onTap: () => _showErrorMessage('Facebook login coming soon'),
//               isCompact: isCompact,
//               isVeryCompact: isVeryCompact,
//               child: Icon(Icons.facebook, color: const Color(0xFF1877F2), size: isVeryCompact ? 22 : (isCompact ? 24 : 26)),
//             ),
//             SizedBox(width: isVeryCompact ? 10 : 12),
//             _buildSocialButton(
//               onTap: () => _showErrorMessage('Apple login coming soon'),
//               isCompact: isCompact,
//               isVeryCompact: isVeryCompact,
//               child: const Icon(Icons.apple, color: Colors.white, size: 24),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildSocialButton({
//     required VoidCallback onTap,
//     required Widget child,
//     required bool isCompact,
//     required bool isVeryCompact,
//   }) {
//     final s = isVeryCompact ? 40.0 : (isCompact ? 44.0 : 48.0);
//     return Container(
//       width: s,
//       height: s,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.white.withOpacity(0.2)),
//         color: Colors.white.withOpacity(0.05),
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(borderRadius: BorderRadius.circular(12), onTap: onTap, child: Center(child: child)),
//       ),
//     );
//   }

//   Widget _buildRegisterLink() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Text("Don't have an account? ", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13)),
//         GestureDetector(
//           onTap: () {
//             HapticFeedback.selectionClick();
//             Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreenn()));
//           },
//           child: const Text('Sign up', style: TextStyle(color: Color(0xFF6366F1), fontSize: 13, fontWeight: FontWeight.w600)),
//         ),
//       ],
//     );
//   }

//   Widget _buildLogo({required bool isCompact, required bool isVeryCompact}) {
//     final logoSize = isVeryCompact ? 80.0 : (isCompact ? 100.0 : 120.0);
//     final titleSize = isVeryCompact ? 20.0 : (isCompact ? 24.0 : 28.0);
//     final subtitleSize = isVeryCompact ? 12.0 : (isCompact ? 13.0 : 14.0);

//     return AnimatedBuilder(
//       animation: Listenable.merge([_logoScaleAnimation, _logoRotationAnimation, _pulseAnimation]),
//       builder: (context, _) {
//         return Transform.scale(
//           scale: _logoScaleAnimation.value * _pulseAnimation.value,
//           child: Transform.rotate(
//             angle: _logoRotationAnimation.value,
//             child: Column(
//               children: [
//                 Container(
//                   width: logoSize, height: logoSize,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(logoSize / 2),
//                     boxShadow: [
//                       BoxShadow(color: const Color(0xFFEF4444).withOpacity(0.3), blurRadius: isVeryCompact ? 15 : 20, spreadRadius: isVeryCompact ? 3 : 5),
//                       BoxShadow(color: const Color(0xFF6366F1).withOpacity(0.2), blurRadius: isVeryCompact ? 20 : 30, spreadRadius: isVeryCompact ? 5 : 8),
//                     ],
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(logoSize / 2),
//                     child: Stack(
//                       children: [
//                         AnimatedContainer(
//                           duration: const Duration(milliseconds: 2000),
//                           decoration: const BoxDecoration(
//                             gradient: LinearGradient(
//                               begin: Alignment.topLeft, end: Alignment.bottomRight,
//                               colors: [Color(0xFFEF4444), Color(0xFFF97316), Color(0xFFFBBF24), Color(0xFF6366F1)],
//                             ),
//                           ),
//                         ),
//                         Image.asset(
//                           'assets/images/POPCORN2.png',
//                           width: logoSize, height: logoSize, fit: BoxFit.cover,
//                           errorBuilder: (_, __, ___) => Container(
//                             decoration: const BoxDecoration(
//                               shape: BoxShape.circle,
//                               gradient: LinearGradient(colors: [Color(0xFFEF4444), Color(0xFFF97316), Color(0xFFFBBF24)]),
//                             ),
//                             child: Icon(Icons.movie, size: logoSize * 0.4, color: Colors.white),
//                           ),
//                         ),
//                         Positioned.fill(
//                           child: AnimatedBuilder(
//                             animation: _pulseController,
//                             builder: (_, __) => Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(logoSize / 2),
//                                 gradient: LinearGradient(
//                                   begin: Alignment.topLeft, end: Alignment.bottomRight,
//                                   colors: [
//                                     Colors.white.withOpacity(0.1 * _pulseAnimation.value),
//                                     Colors.transparent,
//                                     Colors.white.withOpacity(0.05 * _pulseAnimation.value),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: isVeryCompact ? 6 : (isCompact ? 10 : 12)),
//                 ShaderMask(
//                   shaderCallback: (b) => const LinearGradient(
//                     colors: [Color(0xFFEF4444), Color(0xFFF97316), Color(0xFFFBBF24), Color(0xFF6366F1)],
//                   ).createShader(b),
//                   child: AnimatedDefaultTextStyle(
//                     duration: const Duration(milliseconds: 500),
//                     style: TextStyle(
//                       fontSize: titleSize, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: -0.5,
//                       shadows: [Shadow(color: Colors.black.withOpacity(0.3), blurRadius: 8, offset: Offset(0, 1))],
//                     ),
//                     child: const Text('Welcome Back'),
//                   ),
//                 ),
//                 SizedBox(height: isVeryCompact ? 2 : 4),
//                 AnimatedOpacity(
//                   duration: const Duration(milliseconds: 1000),
//                   opacity: _logoScaleAnimation.value.clamp(0.0, 1.0),
//                   child: Text('Your movie journey continues',
//                     style: TextStyle(fontSize: subtitleSize, fontWeight: FontWeight.w500, color: Colors.white.withOpacity(0.8), letterSpacing: 0.3),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildWelcomeText({required bool isCompact, required bool isVeryCompact}) {
//     return Column(
//       children: [
//         Text('Hello, ready to get started?', style: TextStyle(fontSize: isVeryCompact ? 18 : (isCompact ? 20 : 22), fontWeight: FontWeight.w700, color: Colors.white, height: 1.2), textAlign: TextAlign.center),
//         SizedBox(height: isVeryCompact ? 2 : 4),
//         Text('Please sign in with your email and password.', style: TextStyle(fontSize: isVeryCompact ? 13 : (isCompact ? 14 : 15), fontWeight: FontWeight.w400, color: Colors.white.withOpacity(0.7), height: 1.3), textAlign: TextAlign.center),
//       ],
//     );
//   }

//   Widget _buildLoginForm({required bool isCompact, required bool isVeryCompact}) {
//     return Form(
//       key: _formKey,
//       child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         Text('Email', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.9))),
//         SizedBox(height: isVeryCompact ? 4 : 6),
//         _buildModernTextField(
//           controller: _emailController,
//           focusNode: _emailFocusNode,
//           hintText: 'Enter your email',
//           keyboardType: TextInputType.emailAddress,
//           prefixIcon: Icons.email_outlined,
//           isFocused: _isEmailFocused,
//           isCompact: isCompact,
//           isVeryCompact: isVeryCompact,
//           validator: (v) {
//             if (v == null || v.isEmpty) return 'Please enter your email';
//             final ok = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$').hasMatch(v);
//             if (!ok) return 'Please enter a valid email';
//             return null;
//           },
//         ),
//         SizedBox(height: isVeryCompact ? 12 : (isCompact ? 14 : 16)),

//         Text('Password', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.9))),
//         SizedBox(height: isVeryCompact ? 4 : 6),
//         _buildModernTextField(
//           controller: _passwordController,
//           focusNode: _passwordFocusNode,
//           hintText: 'Enter your password',
//           obscureText: !_isPasswordVisible,
//           prefixIcon: Icons.lock_outline,
//           isFocused: _isPasswordFocused,
//           isCompact: isCompact,
//           isVeryCompact: isVeryCompact,
//           suffixIcon: IconButton(
//             onPressed: () { HapticFeedback.selectionClick(); setState(() => _isPasswordVisible = !_isPasswordVisible); },
//             icon: AnimatedSwitcher(
//               duration: const Duration(milliseconds: 300),
//               child: Icon(
//                 _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
//                 key: ValueKey(_isPasswordVisible),
//                 color: _isPasswordFocused ? const Color(0xFF6366F1) : Colors.white.withOpacity(0.6),
//                 size: isVeryCompact ? 18 : 20,
//               ),
//             ),
//           ),
//           validator: (v) {
//             if (v == null || v.isEmpty) return 'Please enter your password';
//             if (v.length < 6) return 'Password must be at least 6 characters';
//             return null;
//           },
//         ),
//         SizedBox(height: isVeryCompact ? 6 : 8),

//         Align(
//           alignment: Alignment.centerRight,
//           child: GestureDetector(
//             onTap: () { HapticFeedback.selectionClick(); _handleForgotPassword(); },
//             child: Container(
//               padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
//               child: Text('Forgot Password?', style: TextStyle(fontSize: isVeryCompact ? 12 : 13, fontWeight: FontWeight.w600, color: const Color(0xFF6366F1))),
//             ),
//           ),
//         ),
//       ]),
//     );
//   }

//   Widget _buildSignInButton({required bool isCompact, required bool isVeryCompact}) {
//     return Container(
//       width: double.infinity,
//       height: isVeryCompact ? 44 : (isCompact ? 48 : 52),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(14),
//         gradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)], begin: Alignment.centerLeft, end: Alignment.centerRight),
//         boxShadow: [BoxShadow(color: const Color(0xFF6366F1).withOpacity(0.3), blurRadius: 15, offset: Offset(0, 6))],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(14),
//           onTap: _isLoading ? null : _handleSignIn,
//           child: Center(
//             child: _isLoading
//                 ? SizedBox(width: isVeryCompact ? 20 : 22, height: isVeryCompact ? 20 : 22, child: const CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)))
//                 : Text('Sign In', style: TextStyle(fontSize: isVeryCompact ? 14 : (isCompact ? 15 : 16), fontWeight: FontWeight.w600, color: Colors.white)),
//           ),
//         ),
//       ),
//     );
//   }
// }





// import 'dart:io' show Platform;
// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:ggez2/Screen/Profile_screen/galleria_app_fixed.dart';

// // ถ้าไม่ได้ใช้สองหน้าด้านล่างจริง ๆ ลบ import ออกได้
// import 'package:ggez2/Screen/signup2_screen.dart';
// import 'package:ggez2/Screen/signup_screen.dart';

// class LoginScreennn extends StatefulWidget {
//   const LoginScreennn({super.key});

//   @override
//   State<LoginScreennn> createState() => _LoginScreennnState();
// }

// class _LoginScreennnState extends State<LoginScreennn> with TickerProviderStateMixin {
//   final _formKey = GlobalKey<FormState>();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _emailFocusNode = FocusNode();
//   final _passwordFocusNode = FocusNode();

//   // Firebase
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   // Google Sign-In
//   final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  

//   bool _isPasswordVisible = false;
//   bool _isLoading = false;
//   bool _isEmailFocused = false;
//   bool _isPasswordFocused = false;

//   late final AnimationController _fadeController;
//   late final AnimationController _slideController;
//   late final AnimationController _fieldController;
//   late final AnimationController _logoController;
//   late final AnimationController _pulseController;
//   late final Animation<double> _fadeAnimation;
//   late final Animation<Offset> _slideAnimation;
//   late final Animation<double> _fieldFadeAnimation;
//   late final Animation<double> _logoScaleAnimation;
//   late final Animation<double> _logoRotationAnimation;
//   late final Animation<double> _pulseAnimation;

//   @override
//   void initState() {
//     super.initState();

//     _fadeController  = AnimationController(duration: const Duration(milliseconds: 1200), vsync: this);
//     _slideController = AnimationController(duration: const Duration(milliseconds: 800),  vsync: this);
//     _fieldController = AnimationController(duration: const Duration(milliseconds: 600),  vsync: this);
//     _logoController  = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this);
//     _pulseController = AnimationController(duration: const Duration(milliseconds: 2000), vsync: this);

//     _fadeAnimation  = CurvedAnimation(parent: _fadeController,  curve: Curves.easeInOut);
//     _slideAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
//         .animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));
//     _fieldFadeAnimation     = CurvedAnimation(parent: _fieldController, curve: Curves.easeInOut);
//     _logoScaleAnimation     = Tween<double>(begin: 0.0, end: 1.0)
//         .animate(CurvedAnimation(parent: _logoController, curve: Curves.elasticOut));
//     _logoRotationAnimation  = Tween<double>(begin: 0.0, end: 0.1)
//         .animate(CurvedAnimation(parent: _logoController, curve: Curves.easeInOut));
//     _pulseAnimation         = Tween<double>(begin: 1.0, end: 1.05)
//         .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));

//     _emailFocusNode.addListener(() => setState(() => _isEmailFocused    = _emailFocusNode.hasFocus));
//     _passwordFocusNode.addListener(() => setState(() => _isPasswordFocused = _passwordFocusNode.hasFocus));

//     _fadeController.forward();
//     Future.delayed(const Duration(milliseconds: 200), _logoController.forward);
//     Future.delayed(const Duration(milliseconds: 300), _slideController.forward);
//     Future.delayed(const Duration(milliseconds: 600), _fieldController.forward);
//     Future.delayed(const Duration(milliseconds: 1000), () => _pulseController.repeat(reverse: true));
//   }

//   @override
//   void dispose() {
//     _fadeController.dispose();
//     _slideController.dispose();
//     _fieldController.dispose();
//     _logoController.dispose();
//     _pulseController.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     _emailFocusNode.dispose();
//     _passwordFocusNode.dispose();
//     super.dispose();
//   }

//   // ------------------------------------------------------------------
//   // Auth: Email/Password - Updated with enhanced error handling
//   // ------------------------------------------------------------------
//   Future<void> _handleSignIn() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => _isLoading = true);
//     HapticFeedback.lightImpact();

//     try {
//       // Using the requested Firebase Auth code pattern
//       final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: _emailController.text.trim(),
//         password: _passwordController.text.trim(),
//       );

//       // อัปเดต Firestore แบบไม่บล็อกการนำทาง
//       try { 
//         await _updateUserInFirestore(credential.user!); 
//       } catch (e) { 
//         debugPrint('Firestore update failed (non-blocking): $e'); 
//       }

//       if (!mounted) return;

//       // 👉 นำทางทันที
//       Navigator.pushNamedAndRemoveUntil(context, 'GalleriaApp', (route) => false);

//       // SnackBar (เลือกจะแสดงหรือไม่ก็ได้)
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Row(
//             children: [Icon(Icons.check_circle, color: Colors.white), SizedBox(width: 8), Text('Login successful!')],
//           ),
//           backgroundColor: const Color(0xFF4CAF50),
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//       );
//     } on FirebaseAuthException catch (e) {
//       // Enhanced error handling as requested
//       if (e.code == 'user-not-found') {
//         print('No user found for that email.');
//         _showErrorMessage('No user found with this email address.');
//       } else if (e.code == 'wrong-password') {
//         print('Wrong password provided for that user.');
//         _showErrorMessage('Incorrect password. Please try again.');
//       } else {
//         // Fallback to existing comprehensive error handling
//         print('Firebase Auth Error: ${e.code}');
//         _showErrorMessage(_getFirebaseErrorMessage(e.code));
//       }
//     } catch (e) {
//       print('Unexpected error during sign in: $e');
//       _showErrorMessage('An unexpected error occurred. Please try again.');
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }

//   // ------------------------------------------------------------------
//   // Auth: Google Sign-In (Android/iOS/Web ครอบคลุม)
//   // ------------------------------------------------------------------
//   Future<void> _handleGoogleSignIn() async {
//     setState(() => _isLoading = true);
//     HapticFeedback.selectionClick();

//     try {
//       UserCredential userCred;

//       if (kIsWeb) {
//         // Web ใช้ Popup
//         final provider = GoogleAuthProvider()
//           ..addScope('email')
//           ..addScope('profile');
//         userCred = await FirebaseAuth.instance.signInWithPopup(provider);
//       } else {
//         // Android/iOS ใช้แพ็กเกจ google_sign_in
//         final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();
//         if (googleUser == null) { setState(() => _isLoading = false); return; } // ผู้ใช้ยกเลิก

//         final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

//         final credential = GoogleAuthProvider.credential(
//           idToken: googleAuth.idToken,
//         );

//         userCred = await FirebaseAuth.instance.signInWithCredential(credential);
//       }

//       // อัปเดต Firestore แบบไม่บล็อกการนำทาง
//       try { await _updateUserInFirestore(userCred.user!); } catch (e) { debugPrint('Firestore update failed (non-blocking): $e'); }

//       if (!mounted) return;

//       // 👉 นำทางทันที
//       Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Row(
//             children: [Icon(Icons.check_circle, color: Colors.white), SizedBox(width: 8), Text('Google login successful!')],
//           ),
//           backgroundColor: const Color(0xFF4CAF50),
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//       );
//     } on FirebaseAuthException catch (e) {
//       print('Google Sign-In Firebase Error: ${e.code}');
//       _showErrorMessage(_getFirebaseErrorMessage(e.code));
//     } catch (e) {
//       print('Google Sign-In Error: $e');
//       _showErrorMessage('Google sign in failed. Please try again.');
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }

//   Future<void> _updateUserInFirestore(User user) async {
//     try {
//       final doc = _firestore.collection('users').doc(user.uid);
//       final snap = await doc.get();

//       final data = {
//         'email': user.email,
//         'displayName': user.displayName ?? 'User',
//         'photoURL': user.photoURL,
//         'lastLoginAt': FieldValue.serverTimestamp(),
//         'updatedAt': FieldValue.serverTimestamp(),
//         if (!snap.exists) ...{
//           'createdAt': FieldValue.serverTimestamp(),
//           'isActive': true,
//         },
//       };

//       await doc.set(data, SetOptions(merge: true));
//     } catch (e) {
//       debugPrint('Error updating user in Firestore: $e');
//     }
//   }

//   void _showErrorMessage(String message) {
//     if (!mounted) return;
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Row(children: [
//           const Icon(Icons.error_outline, color: Colors.white),
//           const SizedBox(width: 8),
//           Expanded(child: Text(message)),
//         ]),
//         backgroundColor: const Color(0xFFEF4444),
//         behavior: SnackBarBehavior.floating,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       ),
//     );
//   }

//   String _getFirebaseErrorMessage(String errorCode) {
//     switch (errorCode) {
//       case 'user-not-found': return 'No user found with this email address.';
//       case 'wrong-password': return 'Incorrect password. Please try again.';
//       case 'invalid-email': return 'Please enter a valid email address.';
//       case 'user-disabled': return 'This account has been disabled.';
//       case 'too-many-requests': return 'Too many failed attempts. Please try again later.';
//       case 'operation-not-allowed': return 'Email/password accounts are not enabled.';
//       case 'weak-password': return 'The password provided is too weak.';
//       case 'email-already-in-use': return 'An account already exists with this email address.';
//       case 'account-exists-with-different-credential': return 'This email already uses another sign-in method.';
//       default: return 'Login failed. Please check your credentials and try again.';
//     }
//   }

//   Future<void> _handleForgotPassword() async {
//     final c = TextEditingController();
//     showDialog(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         backgroundColor: const Color(0xFF1A0B42),
//         title: const Text('Reset Password', style: TextStyle(color: Colors.white)),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text('Enter your email address and we\'ll send you a reset link.', style: TextStyle(color: Colors.white70)),
//             const SizedBox(height: 16),
//             TextFormField(
//               controller: c,
//               keyboardType: TextInputType.emailAddress,
//               style: const TextStyle(color: Colors.white),
//               decoration: InputDecoration(
//                 hintText: 'Email address',
//                 hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
//                 filled: true,
//                 fillColor: Colors.white.withOpacity(0.1),
//                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6366F1)),
//             onPressed: () async {
//               if (c.text.trim().isEmpty) return;
//               try {
//                 await _auth.sendPasswordResetEmail(email: c.text.trim());
//                 if (mounted) Navigator.pop(ctx);
//                 _showErrorMessage('Password reset email sent!');
//               } catch (_) {
//                 _showErrorMessage('Error sending reset email. Please try again.');
//               }
//             },
//             child: const Text('Send Reset Link'),
//           ),
//         ],
//       ),
//     );
//   }

//   // -------------------- UI --------------------
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final isCompact = size.height < 750;
//     final isVeryCompact = size.height < 650;

//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft, end: Alignment.bottomRight,
//             colors: [Color(0xFF0A0A23), Color(0xFF1A0B42), Color(0xFF2D1B54), Color(0xFF0F172A)],
//             stops: [0.0, 0.3, 0.7, 1.0],
//           ),
//         ),
//         child: SafeArea(
//           child: FadeTransition(
//             opacity: _fadeAnimation,
//             child: SlideTransition(
//               position: _slideAnimation,
//               child: LayoutBuilder(
//                 builder: (context, constraints) {
//                   return SingleChildScrollView(
//                     physics: const BouncingScrollPhysics(),
//                     child: ConstrainedBox(
//                       constraints: BoxConstraints(minHeight: constraints.maxHeight),
//                       child: Padding(
//                         padding: EdgeInsets.symmetric(horizontal: isVeryCompact ? 16.0 : (isCompact ? 20.0 : 24.0)),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.stretch,
//                           children: [
//                             SizedBox(height: isVeryCompact ? 8 : (isCompact ? 16 : 20)),
//                             _buildLogo(isCompact: isCompact, isVeryCompact: isVeryCompact),
//                             SizedBox(height: isVeryCompact ? 12 : (isCompact ? 16 : 24)),
//                             _buildWelcomeText(isCompact: isCompact, isVeryCompact: isVeryCompact),
//                             SizedBox(height: isVeryCompact ? 16 : (isCompact ? 20 : 24)),
//                             FadeTransition(opacity: _fieldFadeAnimation, child: _buildLoginForm(isCompact: isCompact, isVeryCompact: isVeryCompact)),
//                             SizedBox(height: isVeryCompact ? 12 : (isCompact ? 16 : 20)),
//                             _buildSignInButton(isCompact: isCompact, isVeryCompact: isVeryCompact),
//                             SizedBox(height: isVeryCompact ? 12 : (isCompact ? 16 : 20)),
//                             _buildSocialLogin(isCompact: isCompact, isVeryCompact: isVeryCompact),
//                             SizedBox(height: isVeryCompact ? 12 : (isCompact ? 16 : 20)),
//                             _buildRegisterLink(),
//                             SizedBox(height: isVeryCompact ? 8 : (isCompact ? 12 : 16)),
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildModernTextField({
//     required TextEditingController controller,
//     required FocusNode focusNode,
//     required String hintText,
//     required IconData prefixIcon,
//     required bool isFocused,
//     required bool isCompact,
//     required bool isVeryCompact,
//     required String? Function(String?) validator,
//     TextInputType? keyboardType,
//     bool obscureText = false,
//     Widget? suffixIcon,
//   }) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 200),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: isFocused ? const Color(0xFF6366F1) : Colors.white.withOpacity(0.2), width: isFocused ? 2 : 1),
//         color: Colors.white.withOpacity(0.05),
//       ),
//       child: TextFormField(
//         controller: controller,
//         focusNode: focusNode,
//         keyboardType: keyboardType,
//         obscureText: obscureText,
//         validator: validator,
//         style: TextStyle(color: Colors.white, fontSize: isVeryCompact ? 14 : (isCompact ? 15 : 16)),
//         decoration: InputDecoration(
//           hintText: hintText,
//           hintStyle: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: isVeryCompact ? 14 : (isCompact ? 15 : 16)),
//           prefixIcon: Icon(prefixIcon, color: isFocused ? const Color(0xFF6366F1) : Colors.white.withOpacity(0.6), size: isVeryCompact ? 18 : 20),
//           suffixIcon: suffixIcon,
//           border: InputBorder.none,
//           contentPadding: EdgeInsets.symmetric(horizontal: isVeryCompact ? 12 : 14, vertical: isVeryCompact ? 12 : (isCompact ? 14 : 16)),
//         ),
//       ),
//     );
//   }

//   Widget _buildSocialLogin({required bool isCompact, required bool isVeryCompact}) {
//     return Column(
//       children: [
//         Text('Or continue with', style: TextStyle(fontSize: isVeryCompact ? 12 : 13, fontWeight: FontWeight.w500, color: Colors.white.withOpacity(0.7))),
//         SizedBox(height: isVeryCompact ? 10 : 12),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             _buildSocialButton(
//               onTap: _handleGoogleSignIn, // ← เรียก Google Sign-In ที่เราเสียบให้ใหม่
//               isCompact: isCompact,
//               isVeryCompact: isVeryCompact,
//               child: ClipOval(
//                 child: Image.asset(
//                   'assets/images/icons/google.png',
//                   width: isVeryCompact ? 20 : (isCompact ? 22 : 24),
//                   height: isVeryCompact ? 20 : (isCompact ? 22 : 24),
//                   fit: BoxFit.contain,
//                   errorBuilder: (_, __, ___) => Icon(Icons.g_mobiledata, color: const Color(0xFF4285F4), size: isVeryCompact ? 20 : (isCompact ? 22 : 24)),
//                 ),
//               ),
//             ),
//             SizedBox(width: isVeryCompact ? 10 : 12),
//             _buildSocialButton(
//               onTap: () => _showErrorMessage('Facebook login coming soon'),
//               isCompact: isCompact,
//               isVeryCompact: isVeryCompact,
//               child: Icon(Icons.facebook, color: const Color(0xFF1877F2), size: isVeryCompact ? 22 : (isCompact ? 24 : 26)),
//             ),
//             SizedBox(width: isVeryCompact ? 10 : 12),
//             _buildSocialButton(
//               onTap: () => _showErrorMessage('Apple login coming soon'),
//               isCompact: isCompact,
//               isVeryCompact: isVeryCompact,
//               child: const Icon(Icons.apple, color: Colors.white, size: 24),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _buildSocialButton({
//     required VoidCallback onTap,
//     required Widget child,
//     required bool isCompact,
//     required bool isVeryCompact,
//   }) {
//     final s = isVeryCompact ? 40.0 : (isCompact ? 44.0 : 48.0);
//     return Container(
//       width: s,
//       height: s,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.white.withOpacity(0.2)),
//         color: Colors.white.withOpacity(0.05),
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(borderRadius: BorderRadius.circular(12), onTap: onTap, child: Center(child: child)),
//       ),
//     );
//   }

//   Widget _buildRegisterLink() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Text("Don't have an account? ", style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13)),
//         GestureDetector(
//           onTap: () {
//             HapticFeedback.selectionClick();
//             Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreenn()));
//           },
//           child: const Text('Sign up', style: TextStyle(color: Color(0xFF6366F1), fontSize: 13, fontWeight: FontWeight.w600)),
//         ),
//       ],
//     );
//   }

//   Widget _buildLogo({required bool isCompact, required bool isVeryCompact}) {
//     final logoSize = isVeryCompact ? 80.0 : (isCompact ? 100.0 : 120.0);
//     final titleSize = isVeryCompact ? 20.0 : (isCompact ? 24.0 : 28.0);
//     final subtitleSize = isVeryCompact ? 12.0 : (isCompact ? 13.0 : 14.0);

//     return AnimatedBuilder(
//       animation: Listenable.merge([_logoScaleAnimation, _logoRotationAnimation, _pulseAnimation]),
//       builder: (context, _) {
//         return Transform.scale(
//           scale: _logoScaleAnimation.value * _pulseAnimation.value,
//           child: Transform.rotate(
//             angle: _logoRotationAnimation.value,
//             child: Column(
//               children: [
//                 Container(
//                   width: logoSize, height: logoSize,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(logoSize / 2),
//                     boxShadow: [
//                       BoxShadow(color: const Color(0xFFEF4444).withOpacity(0.3), blurRadius: isVeryCompact ? 15 : 20, spreadRadius: isVeryCompact ? 3 : 5),
//                       BoxShadow(color: const Color(0xFF6366F1).withOpacity(0.2), blurRadius: isVeryCompact ? 20 : 30, spreadRadius: isVeryCompact ? 5 : 8),
//                     ],
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(logoSize / 2),
//                     child: Stack(
//                       children: [
//                         AnimatedContainer(
//                           duration: const Duration(milliseconds: 2000),
//                           decoration: const BoxDecoration(
//                             gradient: LinearGradient(
//                               begin: Alignment.topLeft, end: Alignment.bottomRight,
//                               colors: [Color(0xFFEF4444), Color(0xFFF97316), Color(0xFFFBBF24), Color(0xFF6366F1)],
//                             ),
//                           ),
//                         ),
//                         Image.asset(
//                           'assets/images/POPCORN2.png',
//                           width: logoSize, height: logoSize, fit: BoxFit.cover,
//                           errorBuilder: (_, __, ___) => Container(
//                             decoration: const BoxDecoration(
//                               shape: BoxShape.circle,
//                               gradient: LinearGradient(colors: [Color(0xFFEF4444), Color(0xFFF97316), Color(0xFFFBBF24)]),
//                             ),
//                             child: Icon(Icons.movie, size: logoSize * 0.4, color: Colors.white),
//                           ),
//                         ),
//                         Positioned.fill(
//                           child: AnimatedBuilder(
//                             animation: _pulseController,
//                             builder: (_, __) => Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(logoSize / 2),
//                                 gradient: LinearGradient(
//                                   begin: Alignment.topLeft, end: Alignment.bottomRight,
//                                   colors: [
//                                     Colors.white.withOpacity(0.1 * _pulseAnimation.value),
//                                     Colors.transparent,
//                                     Colors.white.withOpacity(0.05 * _pulseAnimation.value),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: isVeryCompact ? 6 : (isCompact ? 10 : 12)),
//                 ShaderMask(
//                   shaderCallback: (b) => const LinearGradient(
//                     colors: [Color(0xFFEF4444), Color(0xFFF97316), Color(0xFFFBBF24), Color(0xFF6366F1)],
//                   ).createShader(b),
//                   child: AnimatedDefaultTextStyle(
//                     duration: const Duration(milliseconds: 500),
//                     style: TextStyle(
//                       fontSize: titleSize, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: -0.5,
//                       shadows: [Shadow(color: Colors.black.withOpacity(0.3), blurRadius: 8, offset: Offset(0, 1))],
//                     ),
//                     child: const Text('Welcome Back'),
//                   ),
//                 ),
//                 SizedBox(height: isVeryCompact ? 2 : 4),
//                 AnimatedOpacity(
//                   duration: const Duration(milliseconds: 1000),
//                   opacity: _logoScaleAnimation.value.clamp(0.0, 1.0),
//                   child: Text('Your movie journey continues',
//                     style: TextStyle(fontSize: subtitleSize, fontWeight: FontWeight.w500, color: Colors.white.withOpacity(0.8), letterSpacing: 0.3),
//                     textAlign: TextAlign.center,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildWelcomeText({required bool isCompact, required bool isVeryCompact}) {
//     return Column(
//       children: [
//         Text('Hello, ready to get started?', style: TextStyle(fontSize: isVeryCompact ? 18 : (isCompact ? 20 : 22), fontWeight: FontWeight.w700, color: Colors.white, height: 1.2), textAlign: TextAlign.center),
//         SizedBox(height: isVeryCompact ? 2 : 4),
//         Text('Please sign in with your email and password.', style: TextStyle(fontSize: isVeryCompact ? 13 : (isCompact ? 14 : 15), fontWeight: FontWeight.w400, color: Colors.white.withOpacity(0.7), height: 1.3), textAlign: TextAlign.center),
//       ],
//     );
//   }

//   Widget _buildLoginForm({required bool isCompact, required bool isVeryCompact}) {
//     return Form(
//       key: _formKey,
//       child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         Text('Email', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.9))),
//         SizedBox(height: isVeryCompact ? 4 : 6),
//         _buildModernTextField(
//           controller: _emailController,
//           focusNode: _emailFocusNode,
//           hintText: 'Enter your email',
//           keyboardType: TextInputType.emailAddress,
//           prefixIcon: Icons.email_outlined,
//           isFocused: _isEmailFocused,
//           isCompact: isCompact,
//           isVeryCompact: isVeryCompact,
//           validator: (v) {
//             if (v == null || v.isEmpty) return 'Please enter your email';
//             final ok = RegExp(r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,}$').hasMatch(v);
//             if (!ok) return 'Please enter a valid email';
//             return null;
//           },
//         ),
//         SizedBox(height: isVeryCompact ? 12 : (isCompact ? 14 : 16)),

//         Text('Password', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.9))),
//         SizedBox(height: isVeryCompact ? 4 : 6),
//         _buildModernTextField(
//           controller: _passwordController,
//           focusNode: _passwordFocusNode,
//           hintText: 'Enter your password',
//           obscureText: !_isPasswordVisible,
//           prefixIcon: Icons.lock_outline,
//           isFocused: _isPasswordFocused,
//           isCompact: isCompact,
//           isVeryCompact: isVeryCompact,
//           suffixIcon: IconButton(
//             onPressed: () { HapticFeedback.selectionClick(); setState(() => _isPasswordVisible = !_isPasswordVisible); },
//             icon: AnimatedSwitcher(
//               duration: const Duration(milliseconds: 300),
//               child: Icon(
//                 _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
//                 key: ValueKey(_isPasswordVisible),
//                 color: _isPasswordFocused ? const Color(0xFF6366F1) : Colors.white.withOpacity(0.6),
//                 size: isVeryCompact ? 18 : 20,
//               ),
//             ),
//           ),
//           validator: (v) {
//             if (v == null || v.isEmpty) return 'Please enter your password';
//             if (v.length < 6) return 'Password must be at least 6 characters';
//             return null;
//           },
//         ),
//         SizedBox(height: isVeryCompact ? 6 : 8),

//         Align(
//           alignment: Alignment.centerRight,
//           child: GestureDetector(
//             onTap: () { HapticFeedback.selectionClick(); _handleForgotPassword(); },
//             child: Container(
//               padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
//               child: Text('Forgot Password?', style: TextStyle(fontSize: isVeryCompact ? 12 : 13, fontWeight: FontWeight.w600, color: const Color(0xFF6366F1))),
//             ),
//           ),
//         ),
//       ]),
//     );
//   }

//   Widget _buildSignInButton({required bool isCompact, required bool isVeryCompact}) {
//     return Container(
//       width: double.infinity,
//       height: isVeryCompact ? 44 : (isCompact ? 48 : 52),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(14),
//         gradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)], begin: Alignment.centerLeft, end: Alignment.centerRight),
//         boxShadow: [BoxShadow(color: const Color(0xFF6366F1).withOpacity(0.3), blurRadius: 15, offset: Offset(0, 6))],
//       ),
//       child: Material(
//         color: Colors.transparent,
//         child: InkWell(
//           borderRadius: BorderRadius.circular(14),
//           onTap: _isLoading ? null : _handleSignIn,
//           child: Center(
//             child: _isLoading
//                 ? SizedBox(width: isVeryCompact ? 20 : 22, height: isVeryCompact ? 20 : 22, child: const CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)))
//                 : Text('Sign In', style: TextStyle(fontSize: isVeryCompact ? 14 : (isCompact ? 15 : 16), fontWeight: FontWeight.w600, color: Colors.white)),
//           ),
//         ),
//       ),
//     );
//   }
// }






import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ggez2/Screen/Profile_screen/galleria_app_fixed.dart';
import 'package:ggez2/services/tmdb_service.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:ggez2/Screen/signup2_screen.dart';
import 'package:ggez2/Screen/signup_screen.dart';

class LoginScreennn extends StatefulWidget {
  const LoginScreennn({super.key});

  @override
  State<LoginScreennn> createState() => _LoginScreennnState();
}

class _LoginScreennnState extends State<LoginScreennn> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  // Firebase instances
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  bool _isPasswordVisible = false;
  bool _isLoading = false;
  bool _isEmailFocused = false;
  bool _isPasswordFocused = false;

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _fieldController;
  late AnimationController _logoController;
  late AnimationController _pulseController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fieldFadeAnimation;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoRotationAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(duration: const Duration(milliseconds: 1200), vsync: this);
    _slideController = AnimationController(duration: const Duration(milliseconds: 800), vsync: this);
    _fieldController = AnimationController(duration: const Duration(milliseconds: 600), vsync: this);
    _logoController = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this);
    _pulseController = AnimationController(duration: const Duration(milliseconds: 2000), vsync: this);

    _fadeAnimation = CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));

    _fieldFadeAnimation = CurvedAnimation(parent: _fieldController, curve: Curves.easeInOut);

    _logoScaleAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _logoController, curve: Curves.elasticOut));

    _logoRotationAnimation = Tween<double>(begin: 0.0, end: 0.1)
        .animate(CurvedAnimation(parent: _logoController, curve: Curves.easeInOut));

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.05)
        .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));

    // Focus listeners
    _emailFocusNode.addListener(() {
      setState(() => _isEmailFocused = _emailFocusNode.hasFocus);
    });
    _passwordFocusNode.addListener(() {
      setState(() => _isPasswordFocused = _passwordFocusNode.hasFocus);
    });

    // Start animations
    _fadeController.forward();
    Future.delayed(const Duration(milliseconds: 200), _logoController.forward);
    Future.delayed(const Duration(milliseconds: 300), _slideController.forward);
    Future.delayed(const Duration(milliseconds: 600), _fieldController.forward);
    Future.delayed(const Duration(milliseconds: 1000), () => _pulseController.repeat(reverse: true));
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _fieldController.dispose();
    _logoController.dispose();
    _pulseController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  // =========================
  // Firebase Authentication
  // =========================
  Future<void> _handleSignIn() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      HapticFeedback.lightImpact();

      try {
        final userCredential = await _auth.signInWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );

        await _updateUserInFirestore(userCredential.user!);
        setState(() => _isLoading = false);

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 8),
                Text('Login successful!'),
              ],
            ),
            backgroundColor: const Color(0xFF4CAF50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            behavior: SnackBarBehavior.floating,
          ),
        );
// Navigator.of(context).pushAndRemoveUntil(
//         MaterialPageRoute(builder: (_) => const GalleriaApp()),
//         (route) => false,
//       );
        // TODO: Navigate to your home screen
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => GalleriaApp(tmdbService: TmdbService(apiKey: '30c5774aca8c2552da7fb92503b85324'))),
          (route) => false,
        );
      } on FirebaseAuthException catch (e) {
        setState(() => _isLoading = false);
        _showErrorMessage(_getFirebaseErrorMessage(e.code));
      } catch (_) {
        setState(() => _isLoading = false);
        _showErrorMessage('An unexpected error occurred. Please try again.');
      }
    }
  }

  Future<void> _handleGoogleSignIn() async {
    setState(() => _isLoading = true);
    HapticFeedback.selectionClick();

    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.authenticate();
      if (googleUser == null) {
        setState(() => _isLoading = false);
        return;
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      await _updateUserInFirestore(userCredential.user!);
      setState(() => _isLoading = false);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Text('Google login successful!'),
            ],
          ),
          backgroundColor: const Color(0xFF4CAF50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          behavior: SnackBarBehavior.floating,
        ),
      );

      // // TODO: Navigate to your home screen
      // Navigator.of(context).pushAndRemoveUntil(
      //   MaterialPageRoute(builder: (_) => const GalleriaApp()),
      //   (route) => false,
      // );
      Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => GalleriaApp(tmdbService: TmdbService(apiKey: '30c5774aca8c2552da7fb92503b85324'))),
          (route) => false,
        );
    } catch (_) {
      setState(() => _isLoading = false);
      _showErrorMessage('Google sign in failed. Please try again.');
    }
  }

  Future<void> _updateUserInFirestore(User user) async {
    try {
      final userDoc = await _firestore.collection('users').doc(user.uid).get();

      final userData = <String, dynamic>{
        'email': user.email,
        'displayName': user.displayName ?? 'User',
        'photoURL': user.photoURL,
        'lastLoginAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        if (!userDoc.exists) ...{
          'createdAt': FieldValue.serverTimestamp(),
          'isActive': true,
        }
      };

      await _firestore.collection('users').doc(user.uid).set(
            userData,
            SetOptions(merge: true),
          );
    } catch (e) {
      // แค่ log ไว้ ไม่ต้อง throw
      // ignore: avoid_print
      print('Error updating user in Firestore: $e');
    }
  }

  void _handleSocialLogin(String provider) {
    if (provider == 'Google') {
      _handleGoogleSignIn();
    } else {
      HapticFeedback.selectionClick();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.info, color: Colors.white),
              const SizedBox(width: 8),
              Text('$provider login coming soon'),
            ],
          ),
          backgroundColor: const Color(0xFF6366F1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _showErrorMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: const Color(0xFFEF4444),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  String _getFirebaseErrorMessage(String errorCode) {
    switch (errorCode) {
      case 'user-not-found':
        return 'No user found with this email address.';
      case 'wrong-password':
        return 'Incorrect password. Please try again.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many failed attempts. Please try again later.';
      case 'operation-not-allowed':
        return 'Email/password accounts are not enabled.';
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'email-already-in-use':
        return 'An account already exists with this email address.';
      default:
        return 'Login failed. Please check your credentials and try again.';
    }
  }

  Future<void> _handleForgotPassword() async {
    final emailController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A0B42),
        title: const Text('Reset Password', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter your email address and we\'ll send you a link to reset your password.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Email address',
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                filled: true,
                fillColor: Colors.white.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              if (emailController.text.isNotEmpty) {
                try {
                  await _auth.sendPasswordResetEmail(email: emailController.text.trim());
                  if (!mounted) return;
                  Navigator.pop(context);
                  _showErrorMessage('Password reset email sent!');
                } catch (_) {
                  _showErrorMessage('Error sending reset email. Please try again.');
                }
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6366F1)),
            child: const Text('Send Reset Link'),
          ),
        ],
      ),
    );
  }

  // =========================
  // UI
  // =========================
  /// Google Sign-In for google_sign_in ^7.x (uses idToken with FirebaseAuth)
  Future<UserCredential> signInWithGoogle() async {
    // Initialize once (safe to call repeatedly).
    await _googleSignIn.initialize();

    // Try lightweight (silent) auth first; ignore errors if not supported.
    try {
      await _googleSignIn.attemptLightweightAuthentication();
    } catch (_) {}

    // Interactive authentication.
    final GoogleSignInAccount user = await _googleSignIn.authenticate();

    // Retrieve tokens; v7 provides idToken used for Firebase.
    final GoogleSignInAuthentication auth = await user.authentication;
    if (auth.idToken == null) {
      throw Exception('Google Sign-In did not return an idToken');
    }

    final OAuthCredential credential = GoogleAuthProvider.credential(
      idToken: auth.idToken,
    );

    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isCompact = size.height < 750;
    final isVeryCompact = size.height < 650;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0A0A23), Color(0xFF1A0B42), Color(0xFF2D1B54), Color(0xFF0F172A)],
            stops: [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: isVeryCompact ? 16.0 : (isCompact ? 20.0 : 24.0),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SizedBox(height: isVeryCompact ? 8 : (isCompact ? 16 : 20)),
                            _buildLogo(isCompact: isCompact, isVeryCompact: isVeryCompact),
                            SizedBox(height: isVeryCompact ? 12 : (isCompact ? 16 : 24)),
                            _buildWelcomeText(isCompact: isCompact, isVeryCompact: isVeryCompact),
                            SizedBox(height: isVeryCompact ? 16 : (isCompact ? 20 : 24)),
                            FadeTransition(
                              opacity: _fieldFadeAnimation,
                              child: _buildLoginForm(isCompact: isCompact, isVeryCompact: isVeryCompact),
                            ),
                            SizedBox(height: isVeryCompact ? 12 : (isCompact ? 16 : 20)),
                            _buildSignInButton(isCompact: isCompact, isVeryCompact: isVeryCompact),
                            SizedBox(height: isVeryCompact ? 12 : (isCompact ? 16 : 20)),
                            _buildSocialLogin(isCompact: isCompact, isVeryCompact: isVeryCompact),
                            SizedBox(height: isVeryCompact ? 12 : (isCompact ? 16 : 20)),
                            _buildRegisterLink(),
                            SizedBox(height: isVeryCompact ? 8 : (isCompact ? 12 : 16)),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModernTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hintText,
    required IconData prefixIcon,
    required bool isFocused,
    required bool isCompact,
    required bool isVeryCompact,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isFocused ? const Color(0xFF6366F1) : Colors.white.withOpacity(0.2),
          width: isFocused ? 2 : 1,
        ),
        color: Colors.white.withOpacity(0.05),
      ),
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: keyboardType,
        obscureText: obscureText,
        validator: validator,
        style: TextStyle(
          color: Colors.white,
          fontSize: isVeryCompact ? 14 : (isCompact ? 15 : 16),
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.white.withOpacity(0.5),
            fontSize: isVeryCompact ? 14 : (isCompact ? 15 : 16),
          ),
          prefixIcon: Icon(
            prefixIcon,
            color: isFocused ? const Color(0xFF6366F1) : Colors.white.withOpacity(0.6),
            size: isVeryCompact ? 18 : 20,
          ),
          suffixIcon: suffixIcon,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: isVeryCompact ? 12 : 14,
            vertical: isVeryCompact ? 12 : (isCompact ? 14 : 16),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialLogin({required bool isCompact, required bool isVeryCompact}) {
    return Column(
      children: [
        Text(
          'Or continue with',
          style: TextStyle(
            fontSize: isVeryCompact ? 12 : 13,
            fontWeight: FontWeight.w500,
            color: Colors.white.withOpacity(0.7),
          ),
        ),
        SizedBox(height: isVeryCompact ? 10 : 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialButton(
              onTap: () => _handleSocialLogin('Google'),
              isCompact: isCompact,
              isVeryCompact: isVeryCompact,
              child: ClipOval(
                child: Container(
                  width: isVeryCompact ? 16 : (isCompact ? 18 : 20),
                  height: isVeryCompact ? 16 : (isCompact ? 18 : 20),
                  decoration: const BoxDecoration(shape: BoxShape.circle),
                  child: Image.asset(
                    'assets/images/icons/google.png',
                    width: isVeryCompact ? 16 : (isCompact ? 18 : 20),
                    height: isVeryCompact ? 16 : (isCompact ? 18 : 20),
                    fit: BoxFit.contain,
                    color: Colors.transparent,
                    colorBlendMode: BlendMode.multiply,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: isVeryCompact ? 16 : (isCompact ? 18 : 20),
                        height: isVeryCompact ? 16 : (isCompact ? 18 : 20),
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        child: Icon(
                          Icons.g_mobiledata,
                          color: const Color(0xFF4285F4),
                          size: isVeryCompact ? 12 : 14,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            SizedBox(width: isVeryCompact ? 10 : 12),
            _buildSocialButton(
              onTap: () => _handleSocialLogin('Facebook'),
              isCompact: isCompact,
              isVeryCompact: isVeryCompact,
              child: Icon(
                Icons.facebook,
                color: const Color(0xFF1877F2),
                size: isVeryCompact ? 18 : (isCompact ? 20 : 22),
              ),
            ),
            SizedBox(width: isVeryCompact ? 10 : 12),
            _buildSocialButton(
              onTap: () => _handleSocialLogin('Apple'),
              isCompact: isCompact,
              isVeryCompact: isVeryCompact,
              child: Icon(
                Icons.apple,
                color: Colors.white,
                size: isVeryCompact ? 20 : (isCompact ? 22 : 24),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required VoidCallback onTap,
    required Widget child,
    required bool isCompact,
    required bool isVeryCompact,
  }) {
    final buttonSize = isVeryCompact ? 40.0 : (isCompact ? 44.0 : 48.0);

    return Container(
      width: buttonSize,
      height: buttonSize,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
        color: Colors.white.withOpacity(0.05),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Center(child: child),
        ),
      ),
    );
  }

  Widget _buildRegisterLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account? ",
          style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13),
        ),
        GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreenn()));
          },
          child: const Text(
            'Sign up',
            style: TextStyle(color: Color(0xFF6366F1), fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildLogo({required bool isCompact, required bool isVeryCompact}) {
    final logoSize = isVeryCompact ? 80.0 : (isCompact ? 100.0 : 120.0);
    final titleSize = isVeryCompact ? 20.0 : (isCompact ? 24.0 : 28.0);
    final subtitleSize = isVeryCompact ? 12.0 : (isCompact ? 13.0 : 14.0);

    return AnimatedBuilder(
      animation: Listenable.merge([_logoScaleAnimation, _logoRotationAnimation, _pulseAnimation]),
      builder: (context, child) {
        return Transform.scale(
          scale: _logoScaleAnimation.value * _pulseAnimation.value,
          child: Transform.rotate(
            angle: _logoRotationAnimation.value,
            child: Column(
              children: [
                Container(
                  width: logoSize,
                  height: logoSize,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(logoSize / 2),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFEF4444).withOpacity(0.3),
                        blurRadius: isVeryCompact ? 15 : 20,
                        spreadRadius: isVeryCompact ? 3 : 5,
                      ),
                      BoxShadow(
                        color: const Color(0xFF6366F1).withOpacity(0.2),
                        blurRadius: isVeryCompact ? 20 : 30,
                        spreadRadius: isVeryCompact ? 5 : 8,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(logoSize / 2),
                    child: Stack(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 2000),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xFFEF4444),
                                Color(0xFFF97316),
                                Color(0xFFFBBF24),
                                Color(0xFF6366F1),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(logoSize / 2)),
                          child: Image.asset(
                            'assets/images/POPCORN2.png',
                            width: logoSize,
                            height: logoSize,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: logoSize,
                                height: logoSize,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [Color(0xFFEF4444), Color(0xFFF97316), Color(0xFFFBBF24)],
                                  ),
                                ),
                                child: Icon(Icons.movie, size: logoSize * 0.4, color: Colors.white),
                              );
                            },
                          ),
                        ),
                        Positioned.fill(
                          child: AnimatedBuilder(
                            animation: _pulseController,
                            builder: (context, child) {
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(logoSize / 2),
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Colors.white.withOpacity(0.1 * _pulseAnimation.value),
                                      Colors.transparent,
                                      Colors.white.withOpacity(0.05 * _pulseAnimation.value),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: isVeryCompact ? 6 : (isCompact ? 10 : 12)),
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Color(0xFFEF4444), Color(0xFFF97316), Color(0xFFFBBF24), Color(0xFF6366F1)],
                  ).createShader(bounds),
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 500),
                    style: TextStyle(
                      fontSize: titleSize,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.5,
                      shadows: [
                        Shadow(color: Colors.black.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 1)),
                      ],
                    ),
                    child: const Text('Welcome Back'),
                  ),
                ),
                SizedBox(height: isVeryCompact ? 2 : 4),
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 1000),
                  opacity: _logoScaleAnimation.value.clamp(0.0, 1.0).toDouble(),
                  child: Text(
                    'Your movie journey continues',
                    style: TextStyle(
                      fontSize: subtitleSize,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withOpacity(0.8),
                      letterSpacing: 0.3,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildWelcomeText({required bool isCompact, required bool isVeryCompact}) {
    return Column(
      children: [
        Text(
          'Hello, ready to get started?',
          style: TextStyle(
            fontSize: isVeryCompact ? 18 : (isCompact ? 20 : 22),
            fontWeight: FontWeight.w700,
            color: Colors.white,
            height: 1.2,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: isVeryCompact ? 2 : 4),
        Text(
          'Please sign in with your email and password.',
          style: TextStyle(
            fontSize: isVeryCompact ? 13 : (isCompact ? 14 : 15),
            fontWeight: FontWeight.w400,
            color: Colors.white.withOpacity(0.7),
            height: 1.3,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLoginForm({required bool isCompact, required bool isVeryCompact}) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Email',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.9)),
          ),
          SizedBox(height: isVeryCompact ? 4 : 6),
          _buildModernTextField(
            controller: _emailController,
            focusNode: _emailFocusNode,
            hintText: 'Enter your email',
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icons.email_outlined,
            isFocused: _isEmailFocused,
            isCompact: isCompact,
            isVeryCompact: isVeryCompact,
            validator: (value) {
              if (value == null || value.isEmpty) return 'Please enter your email';
              if (!RegExp(r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$').hasMatch(value)) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
          SizedBox(height: isVeryCompact ? 12 : (isCompact ? 14 : 16)),
          Text(
            'Password',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.9)),
          ),
          SizedBox(height: isVeryCompact ? 4 : 6),
          _buildModernTextField(
            controller: _passwordController,
            focusNode: _passwordFocusNode,
            hintText: 'Enter your password',
            obscureText: !_isPasswordVisible,
            prefixIcon: Icons.lock_outline,
            isFocused: _isPasswordFocused,
            isCompact: isCompact,
            isVeryCompact: isVeryCompact,
            suffixIcon: IconButton(
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Icon(
                  _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
                  key: ValueKey(_isPasswordVisible),
                  color: _isPasswordFocused ? const Color(0xFF6366F1) : Colors.white.withOpacity(0.6),
                  size: isVeryCompact ? 18 : 20,
                ),
              ),
              onPressed: () {
                HapticFeedback.selectionClick();
                setState(() => _isPasswordVisible = !_isPasswordVisible);
              },
            ),
            validator: (value) {
              if (value == null || value.isEmpty) return 'Please enter your password';
              if (value.length < 6) return 'Password must be at least 6 characters';
              return null;
            },
          ),
          SizedBox(height: isVeryCompact ? 6 : 8),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                _handleForgotPassword();
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                child: Text(
                  'Forgot Password?',
                  style: TextStyle(
                    fontSize: isVeryCompact ? 12 : 13,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6366F1),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignInButton({required bool isCompact, required bool isVeryCompact}) {
    return Container(
      width: double.infinity,
      height: isVeryCompact ? 44 : (isCompact ? 48 : 52),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: _isLoading ? null : _handleSignIn,
          child: Center(
            child: _isLoading
                ? SizedBox(
                    width: isVeryCompact ? 20 : 22,
                    height: isVeryCompact ? 20 : 22,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Text(
                    'Sign In',
                    style: TextStyle(
                      fontSize: isVeryCompact ? 14 : (isCompact ? 15 : 16),
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

