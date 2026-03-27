// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class SignUpScreenn extends StatefulWidget {
//   const SignUpScreenn({super.key});

//   @override
//   State<SignUpScreenn> createState() => _SignUpScreennState();
// }

// class _SignUpScreennState extends State<SignUpScreenn> with TickerProviderStateMixin {
//   final _formKey = GlobalKey<FormState>();
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();
//   final _nameFocusNode = FocusNode();
//   final _emailFocusNode = FocusNode();
//   final _phoneFocusNode = FocusNode();
//   final _passwordFocusNode = FocusNode();
//   final _confirmPasswordFocusNode = FocusNode();
  
//   bool _isPasswordVisible = false;
//   bool _isConfirmPasswordVisible = false;
//   bool _isLoading = false;
//   bool _isNameFocused = false;
//   bool _isEmailFocused = false;
//   bool _isPhoneFocused = false;
//   bool _isPasswordFocused = false;
//   bool _isConfirmPasswordFocused = false;
//   bool _agreeToTerms = false;
  
//   late AnimationController _fadeController;
//   late AnimationController _slideController;
//   late AnimationController _fieldController;
//   late AnimationController _logoController;
//   late AnimationController _pulseController;
//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;
//   late Animation<double> _fieldFadeAnimation;
//   late Animation<double> _logoScaleAnimation;
//   late Animation<double> _logoRotationAnimation;
//   late Animation<double> _pulseAnimation;

//   @override
//   void initState() {
//     super.initState();
    
//     _fadeController = AnimationController(
//       duration: const Duration(milliseconds: 1200),
//       vsync: this,
//     );
    
//     _slideController = AnimationController(
//       duration: const Duration(milliseconds: 800),
//       vsync: this,
//     );

//     _fieldController = AnimationController(
//       duration: const Duration(milliseconds: 600),
//       vsync: this,
//     );

//     _logoController = AnimationController(
//       duration: const Duration(milliseconds: 1500),
//       vsync: this,
//     );

//     _pulseController = AnimationController(
//       duration: const Duration(milliseconds: 2000),
//       vsync: this,
//     );
    
//     _fadeAnimation = CurvedAnimation(
//       parent: _fadeController,
//       curve: Curves.easeInOut,
//     );
    
//     _slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.3),
//       end: Offset.zero,
//     ).animate(CurvedAnimation(
//       parent: _slideController,
//       curve: Curves.easeOutCubic,
//     ));

//     _fieldFadeAnimation = CurvedAnimation(
//       parent: _fieldController,
//       curve: Curves.easeInOut,
//     );

//     _logoScaleAnimation = Tween<double>(
//       begin: 0.0,
//       end: 1.0,
//     ).animate(CurvedAnimation(
//       parent: _logoController,
//       curve: Curves.elasticOut,
//     ));

//     _logoRotationAnimation = Tween<double>(
//       begin: 0.0,
//       end: 0.1,
//     ).animate(CurvedAnimation(
//       parent: _logoController,
//       curve: Curves.easeInOut,
//     ));

//     _pulseAnimation = Tween<double>(
//       begin: 1.0,
//       end: 1.05,
//     ).animate(CurvedAnimation(
//       parent: _pulseController,
//       curve: Curves.easeInOut,
//     ));
    
//     // Focus listeners
//     _nameFocusNode.addListener(() {
//       setState(() {
//         _isNameFocused = _nameFocusNode.hasFocus;
//       });
//     });

//     _emailFocusNode.addListener(() {
//       setState(() {
//         _isEmailFocused = _emailFocusNode.hasFocus;
//       });
//     });

//     _phoneFocusNode.addListener(() {
//       setState(() {
//         _isPhoneFocused = _phoneFocusNode.hasFocus;
//       });
//     });

//     _passwordFocusNode.addListener(() {
//       setState(() {
//         _isPasswordFocused = _passwordFocusNode.hasFocus;
//       });
//     });

//     _confirmPasswordFocusNode.addListener(() {
//       setState(() {
//         _isConfirmPasswordFocused = _confirmPasswordFocusNode.hasFocus;
//       });
//     });
    
//     // Start animations
//     _fadeController.forward();
//     Future.delayed(const Duration(milliseconds: 200), () {
//       _logoController.forward();
//     });
//     Future.delayed(const Duration(milliseconds: 300), () {
//       _slideController.forward();
//     });
//     Future.delayed(const Duration(milliseconds: 600), () {
//       _fieldController.forward();
//     });
//     Future.delayed(const Duration(milliseconds: 1000), () {
//       _pulseController.repeat(reverse: true);
//     });
//   }

//   @override
//   void dispose() {
//     _fadeController.dispose();
//     _slideController.dispose();
//     _fieldController.dispose();
//     _logoController.dispose();
//     _pulseController.dispose();
//     _nameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _passwordController.dispose();
//     _confirmPasswordController.dispose();
//     _nameFocusNode.dispose();
//     _emailFocusNode.dispose();
//     _phoneFocusNode.dispose();
//     _passwordFocusNode.dispose();
//     _confirmPasswordFocusNode.dispose();
//     super.dispose();
//   }

//   void _handleSignUp() async {
//     if (_formKey.currentState!.validate()) {
//       if (!_agreeToTerms) {
//         _showSnackBar(
//           'Please agree to the privacy policy',
//           const Color(0xFFEF4444),
//           Icons.warning,
//         );
//         return;
//       }

//       setState(() => _isLoading = true);
      
//       // Add haptic feedback
//       HapticFeedback.lightImpact();
      
//       try {
//         // Create user with Firebase Auth
//         final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
//           email: _emailController.text.trim(),
//           password: _passwordController.text,
//         );

//         // Update user profile with display name
//         await credential.user?.updateDisplayName(_nameController.text.trim());
        
//         // You can also save additional user data to Firestore here if needed
//         // await _saveUserData(credential.user);
        
//         setState(() => _isLoading = false);
        
//         // Show success message
//         if (mounted) {
//           _showSnackBar(
//             'Account created successfully!',
//             const Color(0xFF4CAF50),
//             Icons.check_circle,
//           );
          
//           // Handle successful signup
//           _handleSuccessfulSignup(credential.user!);
          
//           // Navigate to next screen or auto-login
//           // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
//         }
        
//       } on FirebaseAuthException catch (e) {
//         setState(() => _isLoading = false);
        
//         String errorMessage;
//         IconData errorIcon = Icons.error;
        
//         switch (e.code) {
//           case 'weak-password':
//             errorMessage = 'The password provided is too weak.';
//             errorIcon = Icons.security;
//             break;
//           case 'email-already-in-use':
//             errorMessage = 'An account already exists for that email.';
//             errorIcon = Icons.email;
//             break;
//           case 'invalid-email':
//             errorMessage = 'The email address is not valid.';
//             errorIcon = Icons.email;
//             break;
//           case 'operation-not-allowed':
//             errorMessage = 'Email/password accounts are not enabled.';
//             errorIcon = Icons.block;
//             break;
//           case 'network-request-failed':
//             errorMessage = 'Network error. Please check your connection.';
//             errorIcon = Icons.wifi_off;
//             break;
//           default:
//             errorMessage = 'An error occurred: ${e.message}';
//             break;
//         }
        
//         if (mounted) {
//           _showSnackBar(errorMessage, const Color(0xFFEF4444), errorIcon);
//         }
        
//       } catch (e) {
//         setState(() => _isLoading = false);
        
//         if (mounted) {
//           _showSnackBar(
//             'An unexpected error occurred. Please try again.',
//             const Color(0xFFEF4444),
//             Icons.error,
//           );
//         }
        
//         // Log the error for debugging
//         print('Sign up error: $e');
//       }
//     }
//   }

//   void _showSnackBar(String message, Color backgroundColor, IconData icon) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Row(
//           children: [
//             Icon(icon, color: Colors.white),
//             const SizedBox(width: 8),
//             Expanded(child: Text(message)),
//           ],
//         ),
//         backgroundColor: backgroundColor,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         behavior: SnackBarBehavior.floating,
//         duration: const Duration(seconds: 4),
//       ),
//     );
//   }

//   // Optional: Save additional user data to Firestore
//   /*
//   Future<void> _saveUserData(User? user) async {
//     if (user != null) {
//       await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
//         'name': _nameController.text.trim(),
//         'email': _emailController.text.trim(),
//         'phone': _phoneController.text.trim(),
//         'createdAt': FieldValue.serverTimestamp(),
//       });
//     }
//   }
//   */

//   void _handleSocialSignUp(String provider) {
//     HapticFeedback.selectionClick();
    
//     // Implement social authentication based on provider
//     switch (provider.toLowerCase()) {
//       case 'google':
//         _signUpWithGoogle();
//         break;
//       case 'apple':
//         _signUpWithApple();
//         break;
//       case 'facebook':
//         _signUpWithFacebook();
//         break;
//       default:
//         _showSnackBar(
//           'Sign up with $provider',
//           const Color(0xFF6366F1),
//           Icons.launch,
//         );
//     }
//   }

//   // Google Sign Up (requires google_sign_in package)
//   Future<void> _signUpWithGoogle() async {
//     try {
//       // Implement Google Sign In
//       _showSnackBar(
//         'Google Sign Up - Coming Soon',
//         const Color(0xFF6366F1),
//         Icons.launch,
//       );
//     } catch (e) {
//       _showSnackBar(
//         'Google sign up failed',
//         const Color(0xFFEF4444),
//         Icons.error,
//       );
//     }
//   }

//   // Apple Sign Up (requires sign_in_with_apple package)
//   Future<void> _signUpWithApple() async {
//     try {
//       // Implement Apple Sign In
//       _showSnackBar(
//         'Apple Sign Up - Coming Soon',
//         const Color(0xFF6366F1),
//         Icons.launch,
//       );
//     } catch (e) {
//       _showSnackBar(
//         'Apple sign up failed',
//         const Color(0xFFEF4444),
//         Icons.error,
//       );
//     }
//   }

//   // Facebook Sign Up (requires flutter_facebook_auth package)
//   Future<void> _signUpWithFacebook() async {
//     try {
//       // Implement Facebook Sign In
//       _showSnackBar(
//         'Facebook Sign Up - Coming Soon',
//         const Color(0xFF6366F1),
//         Icons.launch,
//       );
//     } catch (e) {
//       _showSnackBar(
//         'Facebook sign up failed',
//         const Color(0xFFEF4444),
//         Icons.error,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
    
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Color(0xFF0A0A23),
//               Color(0xFF1A0B42),
//               Color(0xFF2D1B54),
//               Color(0xFF0F172A),
//             ],
//             stops: [0.0, 0.3, 0.7, 1.0],
//           ),
//         ),
//         child: SafeArea(
//           child: FadeTransition(
//             opacity: _fadeAnimation,
//             child: SlideTransition(
//               position: _slideAnimation,
//               child: SizedBox.expand(
//                 child: LayoutBuilder(
//                   builder: (context, constraints) {
//                     return SingleChildScrollView(
//                       physics: const BouncingScrollPhysics(),
//                       child: ConstrainedBox(
//                         constraints: BoxConstraints(minHeight: constraints.maxHeight),
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             crossAxisAlignment: CrossAxisAlignment.stretch,
//                             children: [
//                               SizedBox(height: screenHeight * 0.02),
//                               _buildLogo(),
//                               SizedBox(height: screenHeight * 0.02),
//                               _buildWelcomeText(),
//                               SizedBox(height: screenHeight * 0.02),
//                               FadeTransition(
//                                 opacity: _fieldFadeAnimation,
//                                 child: _buildSignUpForm(),
//                               ),
//                               SizedBox(height: screenHeight * 0.015),
//                               _buildPrivacyCheckbox(),
//                               SizedBox(height: screenHeight * 0.02),
//                               _buildSignUpButton(),
//                               SizedBox(height: screenHeight * 0.015),
//                               _buildDivider(),
//                               SizedBox(height: screenHeight * 0.01),
//                               _buildSocialSignUp(),
//                               SizedBox(height: screenHeight * 0.015),
//                               _buildLoginLink(),
//                               SizedBox(height: screenHeight * 0.015),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildLogo() {
//     final screenHeight = MediaQuery.of(context).size.height;
//     final logoSize = screenHeight < 700 ? 80.0 : 100.0;
    
//     return AnimatedBuilder(
//       animation: Listenable.merge([_logoScaleAnimation, _logoRotationAnimation, _pulseAnimation]),
//       builder: (context, child) {
//         return Transform.scale(
//           scale: _logoScaleAnimation.value * _pulseAnimation.value,
//           child: Transform.rotate(
//             angle: _logoRotationAnimation.value,
//             child: Column(
//               children: [
//                 Container(
//                   width: logoSize,
//                   height: logoSize,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(logoSize / 2),
//                     boxShadow: [
//                       BoxShadow(
//                         color: const Color(0xFFEF4444).withOpacity(0.4),
//                         blurRadius: 20,
//                         spreadRadius: 3,
//                       ),
//                       BoxShadow(
//                         color: const Color(0xFF6366F1).withOpacity(0.3),
//                         blurRadius: 30,
//                         spreadRadius: 6,
//                       ),
//                     ],
//                   ),
//                   child: ClipRRect(
//                     borderRadius: BorderRadius.circular(logoSize / 2),
//                     child: Stack(
//                       children: [
//                         // Animated background gradient
//                         AnimatedContainer(
//                           duration: const Duration(milliseconds: 2000),
//                           decoration: const BoxDecoration(
//                             gradient: LinearGradient(
//                               begin: Alignment.topLeft,
//                               end: Alignment.bottomRight,
//                               colors: [
//                                 Color(0xFFEF4444),
//                                 Color(0xFFF97316),
//                                 Color(0xFFFBBF24),
//                                 Color(0xFF6366F1),
//                               ],
//                             ),
//                           ),
//                         ),
//                         // Image with shimmer effect
//                         Container(
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(logoSize / 2),
//                           ),
//                           child: Image.asset(
//                             'assets/images/POPCORN2.png',
//                             width: logoSize,
//                             height: logoSize,
//                             fit: BoxFit.cover,
//                             errorBuilder: (context, error, stackTrace) {
//                               return Container(
//                                 width: logoSize,
//                                 height: logoSize,
//                                 decoration: const BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   gradient: LinearGradient(
//                                     colors: [
//                                       Color(0xFFEF4444),
//                                       Color(0xFFF97316),
//                                       Color(0xFFFBBF24),
//                                     ],
//                                   ),
//                                 ),
//                                 child: Icon(
//                                   Icons.movie,
//                                   size: logoSize * 0.4,
//                                   color: Colors.white,
//                                 ),
//                               );
//                             },
//                           ),
//                         ),
//                         // Overlay shimmer effect
//                         Positioned.fill(
//                           child: AnimatedBuilder(
//                             animation: _pulseController,
//                             builder: (context, child) {
//                               return Container(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(logoSize / 2),
//                                   gradient: LinearGradient(
//                                     begin: Alignment.topLeft,
//                                     end: Alignment.bottomRight,
//                                     colors: [
//                                       Colors.white.withOpacity(0.1 * _pulseAnimation.value),
//                                       Colors.transparent,
//                                       Colors.white.withOpacity(0.05 * _pulseAnimation.value),
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 // Animated text with gradient
//                 ShaderMask(
//                   shaderCallback: (bounds) => const LinearGradient(
//                     colors: [
//                       Color(0xFFEF4444),
//                       Color(0xFFF97316),
//                       Color(0xFFFBBF24),
//                       Color(0xFF6366F1),
//                     ],
//                   ).createShader(bounds),
//                   child: const Text(
//                     'Create Account',
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.w800,
//                       color: Colors.white,
//                       letterSpacing: -0.5,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildWelcomeText() {
//     return Column(
//       children: [
//         Text(
//           'Sign up to continue',
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w400,
//             color: Colors.white.withOpacity(0.7),
//             height: 1.4,
//           ),
//           textAlign: TextAlign.center,
//         ),
//       ],
//     );
//   }

//   Widget _buildSignUpForm() {
//     return Form(
//       key: _formKey,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Name Field
//           Text(
//             'Full Name',
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//               color: Colors.white.withOpacity(0.9),
//             ),
//           ),
//           const SizedBox(height: 8),
//           _buildModernTextField(
//             controller: _nameController,
//             focusNode: _nameFocusNode,
//             hintText: 'Enter your full name',
//             keyboardType: TextInputType.name,
//             prefixIcon: Icons.person_outline,
//             isFocused: _isNameFocused,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter your full name';
//               }
//               if (value.length < 2) {
//                 return 'Name must be at least 2 characters';
//               }
//               return null;
//             },
//           ),
//           const SizedBox(height: 12),

//           // Email Field
//           Text(
//             'Email Address',
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//               color: Colors.white.withOpacity(0.9),
//             ),
//           ),
//           const SizedBox(height: 8),
//           _buildModernTextField(
//             controller: _emailController,
//             focusNode: _emailFocusNode,
//             hintText: 'Enter email address',
//             keyboardType: TextInputType.emailAddress,
//             prefixIcon: Icons.email_outlined,
//             isFocused: _isEmailFocused,
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter your email';
//               }
//               if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
//                 return 'Please enter a valid email';
//               }
//               return null;
//             },
//           ),
//           const SizedBox(height: 12),

//           // Phone Number Field
//           Text(
//             'Phone Number',
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//               color: Colors.white.withOpacity(0.9),
//             ),
//           ),
//           const SizedBox(height: 8),
//           _buildModernTextField(
//             controller: _phoneController,
//             focusNode: _phoneFocusNode,
//             hintText: 'Enter phone number',
//             keyboardType: TextInputType.phone,
//             prefixIcon: Icons.phone_outlined,
//             isFocused: _isPhoneFocused,
//             inputFormatters: [
//               FilteringTextInputFormatter.digitsOnly,
//               LengthLimitingTextInputFormatter(10),
//             ],
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter your phone number';
//               }
//               if (value.length < 10) {
//                 return 'Phone number must be at least 10 digits';
//               }
//               if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
//                 return 'Please enter a valid phone number';
//               }
//               return null;
//             },
//           ),
//           const SizedBox(height: 12),
          
//           // Password Field
//           Text(
//             'Password',
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//               color: Colors.white.withOpacity(0.9),
//             ),
//           ),
//           const SizedBox(height: 8),
//           _buildModernTextField(
//             controller: _passwordController,
//             focusNode: _passwordFocusNode,
//             hintText: 'Create password',
//             obscureText: !_isPasswordVisible,
//             prefixIcon: Icons.lock_outline,
//             isFocused: _isPasswordFocused,
//             suffixIcon: IconButton(
//               icon: AnimatedSwitcher(
//                 duration: const Duration(milliseconds: 300),
//                 child: Icon(
//                   _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
//                   key: ValueKey(_isPasswordVisible),
//                   color: _isPasswordFocused
//                       ? const Color(0xFF6366F1)
//                       : Colors.white.withOpacity(0.6),
//                 ),
//               ),
//               onPressed: () {
//                 HapticFeedback.selectionClick();
//                 setState(() {
//                   _isPasswordVisible = !_isPasswordVisible;
//                 });
//               },
//             ),
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter your password';
//               }
//               if (value.length < 6) {
//                 return 'Password must be at least 6 characters';
//               }
//               return null;
//             },
//           ),
//           const SizedBox(height: 12),

//           // Confirm Password Field
//           Text(
//             'Confirm Password',
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//               color: Colors.white.withOpacity(0.9),
//             ),
//           ),
//           const SizedBox(height: 8),
//           _buildModernTextField(
//             controller: _confirmPasswordController,
//             focusNode: _confirmPasswordFocusNode,
//             hintText: 'Re-enter password',
//             obscureText: !_isConfirmPasswordVisible,
//             prefixIcon: Icons.lock_outline,
//             isFocused: _isConfirmPasswordFocused,
//             suffixIcon: IconButton(
//               icon: AnimatedSwitcher(
//                 duration: const Duration(milliseconds: 300),
//                 child: Icon(
//                   _isConfirmPasswordVisible ? Icons.visibility_off : Icons.visibility,
//                   key: ValueKey(_isConfirmPasswordVisible),
//                   color: _isConfirmPasswordFocused
//                       ? const Color(0xFF6366F1)
//                       : Colors.white.withOpacity(0.6),
//                 ),
//               ),
//               onPressed: () {
//                 HapticFeedback.selectionClick();
//                 setState(() {
//                   _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
//                 });
//               },
//             ),
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please confirm your password';
//               }
//               if (value != _passwordController.text) {
//                 return 'Passwords do not match';
//               }
//               return null;
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildModernTextField({
//     required TextEditingController controller,
//     required FocusNode focusNode,
//     required String hintText,
//     required bool isFocused,
//     TextInputType? keyboardType,
//     bool obscureText = false,
//     IconData? prefixIcon,
//     Widget? suffixIcon,
//     String? Function(String?)? validator,
//     List<TextInputFormatter>? inputFormatters,
//   }) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       curve: Curves.easeInOut,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(
//           color: isFocused
//               ? const Color(0xFF6366F1)
//               : Colors.white.withOpacity(0.1),
//           width: isFocused ? 2 : 1,
//         ),
//         color: isFocused
//             ? const Color(0xFF6366F1).withOpacity(0.1)
//             : Colors.white.withOpacity(0.05),
//         boxShadow: isFocused
//             ? [
//                 BoxShadow(
//                   color: const Color(0xFF6366F1).withOpacity(0.2),
//                   blurRadius: 10,
//                   offset: const Offset(0, 3),
//                 ),
//               ]
//             : null,
//       ),
//       child: TextFormField(
//         controller: controller,
//         focusNode: focusNode,
//         keyboardType: keyboardType,
//         obscureText: obscureText,
//         validator: validator,
//         inputFormatters: inputFormatters,
//         style: const TextStyle(
//           color: Colors.white,
//           fontSize: 15,
//           fontWeight: FontWeight.w500,
//         ),
//         onTap: () {
//           HapticFeedback.selectionClick();
//         },
//         decoration: InputDecoration(
//           hintText: hintText,
//           hintStyle: TextStyle(
//             color: Colors.white.withOpacity(0.5),
//             fontSize: 15,
//             fontWeight: FontWeight.w400,
//           ),
//           prefixIcon: prefixIcon != null
//               ? AnimatedContainer(
//                   duration: const Duration(milliseconds: 300),
//                   child: Icon(
//                     prefixIcon,
//                     color: isFocused
//                         ? const Color(0xFF6366F1)
//                         : Colors.white.withOpacity(0.6),
//                     size: 18,
//                   ),
//                 )
//               : null,
//           suffixIcon: suffixIcon,
//           border: InputBorder.none,
//           contentPadding: const EdgeInsets.symmetric(
//             horizontal: 18,
//             vertical: 16,
//           ),
//           errorStyle: const TextStyle(
//             color: Color(0xFFEF4444),
//             fontSize: 11,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildPrivacyCheckbox() {
//     return Row(
//       children: [
//         GestureDetector(
//           onTap: () {
//             HapticFeedback.selectionClick();
//             setState(() {
//               _agreeToTerms = !_agreeToTerms;
//             });
//           },
//           child: AnimatedContainer(
//             duration: const Duration(milliseconds: 300),
//             width: 18,
//             height: 18,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(4),
//               border: Border.all(
//                 color: _agreeToTerms
//                     ? const Color(0xFF6366F1)
//                     : Colors.white.withOpacity(0.3),
//                 width: 2,
//               ),
//               color: _agreeToTerms
//                   ? const Color(0xFF6366F1)
//                   : Colors.transparent,
//             ),
//             child: _agreeToTerms
//                 ? const Icon(
//                     Icons.check,
//                     size: 12,
//                     color: Colors.white,
//                   )
//                 : null,
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: RichText(
//             text: TextSpan(
//               children: [
//                 TextSpan(
//                   text: 'I agree with ',
//                   style: TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w500,
//                     color: Colors.white.withOpacity(0.7),
//                   ),
//                 ),
//                 const TextSpan(
//                   text: 'privacy policy',
//                   style: TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w600,
//                     color: Color(0xFF6366F1),
//                     decoration: TextDecoration.underline,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildSignUpButton() {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       width: double.infinity,
//       height: 50,
//       child: ElevatedButton(
//         onPressed: _isLoading ? null : () {
//           HapticFeedback.heavyImpact();
//           _handleSignUp();
//         },
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.transparent,
//           shadowColor: Colors.transparent,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(14),
//           ),
//         ).copyWith(
//           backgroundColor: MaterialStateProperty.all(Colors.transparent),
//           overlayColor: MaterialStateProperty.all(Colors.transparent),
//         ),
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 300),
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: _isLoading
//                   ? [Colors.grey.withOpacity(0.6), Colors.grey.withOpacity(0.6)]
//                   : [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
//             ),
//             borderRadius: BorderRadius.circular(14),
//             boxShadow: _isLoading
//                 ? null
//                 : [
//                     BoxShadow(
//                       color: const Color(0xFF6366F1).withOpacity(0.3),
//                       blurRadius: 10,
//                       offset: const Offset(0, 5),
//                     ),
//                   ],
//           ),
//           child: Center(
//             child: _isLoading
//                 ? const SizedBox(
//                     width: 22,
//                     height: 22,
//                     child: CircularProgressIndicator(
//                       strokeWidth: 2.5,
//                       valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//                     ),
//                   )
//                 : const Text(
//                     'Sign Up',
//                     style: TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.white,
//                     ),
//                   ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildDivider() {
//     return Row(
//       children: [
//         Expanded(
//           child: Container(
//             height: 1,
//             color: Colors.white.withOpacity(0.1),
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Text(
//             'or sign up with',
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w500,
//               color: Colors.white.withOpacity(0.7),
//             ),
//           ),
//         ),
//         Expanded(
//           child: Container(
//             height: 1,
//             color: Colors.white.withOpacity(0.1),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildSocialSignUp() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         _buildSocialButton(
//           onTap: () => _handleSocialSignUp('Google'),
//           child: ClipOval(
//             child: Container(
//               width: 22,
//               height: 22,
//               decoration: const BoxDecoration(
//                 shape: BoxShape.circle,
//               ),
//               child: Image.asset(
//                 'assets/images/icons/google.png',
//                 width: 22,
//                 height: 22,
//                 fit: BoxFit.contain,
//                 color: Colors.transparent,
//                 colorBlendMode: BlendMode.multiply,
//                 errorBuilder: (context, error, stackTrace) {
//                   return Container(
//                     width: 22,
//                     height: 22,
//                     decoration: const BoxDecoration(
//                       color: Colors.white,
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.g_mobiledata,
//                       color: Color(0xFF4285F4),
//                       size: 12,
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ),
//         const SizedBox(width: 12),
//         _buildSocialButton(
//           onTap: () => _handleSocialSignUp('Apple'),
//           child: const Icon(
//             Icons.apple,
//             color: Colors.white,
//             size: 26,
//           ),
//         ),
//         const SizedBox(width: 12),
//         _buildSocialButton(
//           onTap: () => _handleSocialSignUp('Facebook'),
//           child: const Icon(
//             Icons.facebook,
//             color: Color(0xFF1877F2),
//             size: 24,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildSocialButton({
//     required VoidCallback onTap,
//     required Widget child,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         width: 50,
//         height: 50,
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.05),
//           borderRadius: BorderRadius.circular(14),
//           border: Border.all(
//             color: Colors.white.withOpacity(0.1),
//           ),
//         ),
//         child: Center(child: child),
//       ),
//     );
//   }

//   Widget _buildLoginLink() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Text(
//           'Already have an account? ',
//           style: TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.w500,
//             color: Colors.white.withOpacity(0.7),
//           ),
//         ),
//         GestureDetector(
//           onTap: () {
//             HapticFeedback.selectionClick();
//             Navigator.pop(context);
//           },
//           child: const Text(
//             'Sign In',
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w600,
//               color: Color(0xFF6366F1),
//               decoration: TextDecoration.underline,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   // Add this method to handle successful signup
//   void _handleSuccessfulSignup(User user) {
//     // You can navigate to another screen, show a dialog, or perform other actions here.
//     // For now, just print the user info for debugging.
//     print('Signup successful for user: ${user.email}');
//     // Example: Navigate to home screen
//     // Navigator.pushReplacementNamed(context, '/home');
//   }
// }







import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ggez2/Screen/Profile_screen/galleria_app_fixed.dart';
import 'package:ggez2/services/tmdb_service.dart';
// Add this import for your GalleriaApp screen
// import 'package:your_app/screens/galleria_app.dart'; // Adjust path as needed

class SignUpScreenn extends StatefulWidget {
  const SignUpScreenn({super.key});

  @override
  State<SignUpScreenn> createState() => _SignUpScreennState();
}

class _SignUpScreennState extends State<SignUpScreenn> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameFocusNode = FocusNode();
  final _emailFocusNode = FocusNode();
  final _phoneFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();
  
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isLoading = false;
  bool _isNameFocused = false;
  bool _isEmailFocused = false;
  bool _isPhoneFocused = false;
  bool _isPasswordFocused = false;
  bool _isConfirmPasswordFocused = false;
  bool _agreeToTerms = false;
  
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
    
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fieldController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );
    
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _fieldFadeAnimation = CurvedAnimation(
      parent: _fieldController,
      curve: Curves.easeInOut,
    );

    _logoScaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    ));

    _logoRotationAnimation = Tween<double>(
      begin: 0.0,
      end: 0.1,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeInOut,
    ));

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
    
    // Focus listeners
    _nameFocusNode.addListener(() {
      setState(() {
        _isNameFocused = _nameFocusNode.hasFocus;
      });
    });

    _emailFocusNode.addListener(() {
      setState(() {
        _isEmailFocused = _emailFocusNode.hasFocus;
      });
    });

    _phoneFocusNode.addListener(() {
      setState(() {
        _isPhoneFocused = _phoneFocusNode.hasFocus;
      });
    });

    _passwordFocusNode.addListener(() {
      setState(() {
        _isPasswordFocused = _passwordFocusNode.hasFocus;
      });
    });

    _confirmPasswordFocusNode.addListener(() {
      setState(() {
        _isConfirmPasswordFocused = _confirmPasswordFocusNode.hasFocus;
      });
    });
    
    // Start animations
    _fadeController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      _logoController.forward();
    });
    Future.delayed(const Duration(milliseconds: 300), () {
      _slideController.forward();
    });
    Future.delayed(const Duration(milliseconds: 600), () {
      _fieldController.forward();
    });
    Future.delayed(const Duration(milliseconds: 1000), () {
      _pulseController.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _fieldController.dispose();
    _logoController.dispose();
    _pulseController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _nameFocusNode.dispose();
    _emailFocusNode.dispose();
    _phoneFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  void _handleSignUp() async {
    if (_formKey.currentState!.validate()) {
      if (!_agreeToTerms) {
        _showSnackBar(
          'Please agree to the privacy policy',
          const Color(0xFFEF4444),
          Icons.warning,
        );
        return;
      }

      setState(() => _isLoading = true);
      
      // Add haptic feedback
      HapticFeedback.lightImpact();
      
      try {
        // Create user with Firebase Auth
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );

        // Update user profile with display name
        await credential.user?.updateDisplayName(_nameController.text.trim());
        
        // You can also save additional user data to Firestore here if needed
        // await _saveUserData(credential.user);
        
        setState(() => _isLoading = false);
        
        // Show success message
        if (mounted) {
          _showSnackBar(
            'Account created successfully!',
            const Color(0xFF4CAF50),
            Icons.check_circle,
          );
          
          // Handle successful signup and navigate to GalleriaApp
          _handleSuccessfulSignup(credential.user!);
        }
        // TODO: Navigate to your home screen
        // Navigator.of(context).pushAndRemoveUntil(
        //   MaterialPageRoute(builder: (_) => const GalleriaApp()),
        //   (route) => false,
        // );
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => GalleriaApp(tmdbService: TmdbService(apiKey: '30c5774aca8c2552da7fb92503b85324'))),
          (route) => false,
        );
        
      } on FirebaseAuthException catch (e) {
        setState(() => _isLoading = false);
        
        String errorMessage;
        IconData errorIcon = Icons.error;
        
        switch (e.code) {
          case 'weak-password':
            errorMessage = 'The password provided is too weak.';
            errorIcon = Icons.security;
            break;
          case 'email-already-in-use':
            errorMessage = 'An account already exists for that email.';
            errorIcon = Icons.email;
            break;
          case 'invalid-email':
            errorMessage = 'The email address is not valid.';
            errorIcon = Icons.email;
            break;
          case 'operation-not-allowed':
            errorMessage = 'Email/password accounts are not enabled.';
            errorIcon = Icons.block;
            break;
          case 'network-request-failed':
            errorMessage = 'Network error. Please check your connection.';
            errorIcon = Icons.wifi_off;
            break;
          default:
            errorMessage = 'An error occurred: ${e.message}';
            break;
        }
        
        if (mounted) {
          _showSnackBar(errorMessage, const Color(0xFFEF4444), errorIcon);
        }
        
      } catch (e) {
        setState(() => _isLoading = false);
        
        if (mounted) {
          _showSnackBar(
            'An unexpected error occurred. Please try again.',
            const Color(0xFFEF4444),
            Icons.error,
          );
        }
        
        // Log the error for debugging
        print('Sign up error: $e');
      }
    }
  }

  void _showSnackBar(String message, Color backgroundColor, IconData icon) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  // Optional: Save additional user data to Firestore
  /*
  Future<void> _saveUserData(User? user) async {
    if (user != null) {
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'name': _nameController.text.trim(),
        'email': _emailController.text.trim(),
        'phone': _phoneController.text.trim(),
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }
  */

  void _handleSocialSignUp(String provider) {
    HapticFeedback.selectionClick();
    
    // Implement social authentication based on provider
    switch (provider.toLowerCase()) {
      case 'google':
        _signUpWithGoogle();
        break;
      case 'apple':
        _signUpWithApple();
        break;
      case 'facebook':
        _signUpWithFacebook();
        break;
      default:
        _showSnackBar(
          'Sign up with $provider',
          const Color(0xFF6366F1),
          Icons.launch,
        );
    }
  }

  // Google Sign Up (requires google_sign_in package)
  Future<void> _signUpWithGoogle() async {
    try {
      // Implement Google Sign In
      _showSnackBar(
        'Google Sign Up - Coming Soon',
        const Color(0xFF6366F1),
        Icons.launch,
      );
    } catch (e) {
      _showSnackBar(
        'Google sign up failed',
        const Color(0xFFEF4444),
        Icons.error,
      );
    }
  }

  // Apple Sign Up (requires sign_in_with_apple package)
  Future<void> _signUpWithApple() async {
    try {
      // Implement Apple Sign In
      _showSnackBar(
        'Apple Sign Up - Coming Soon',
        const Color(0xFF6366F1),
        Icons.launch,
      );
    } catch (e) {
      _showSnackBar(
        'Apple sign up failed',
        const Color(0xFFEF4444),
        Icons.error,
      );
    }
  }

  // Facebook Sign Up (requires flutter_facebook_auth package)
  Future<void> _signUpWithFacebook() async {
    try {
      // Implement Facebook Sign In
      _showSnackBar(
        'Facebook Sign Up - Coming Soon',
        const Color(0xFF6366F1),
        Icons.launch,
      );
    } catch (e) {
      _showSnackBar(
        'Facebook sign up failed',
        const Color(0xFFEF4444),
        Icons.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0A0A23),
              Color(0xFF1A0B42),
              Color(0xFF2D1B54),
              Color(0xFF0F172A),
            ],
            stops: [0.0, 0.3, 0.7, 1.0],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: SizedBox.expand(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: constraints.maxHeight),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SizedBox(height: screenHeight * 0.02),
                              _buildLogo(),
                              SizedBox(height: screenHeight * 0.02),
                              _buildWelcomeText(),
                              SizedBox(height: screenHeight * 0.02),
                              FadeTransition(
                                opacity: _fieldFadeAnimation,
                                child: _buildSignUpForm(),
                              ),
                              SizedBox(height: screenHeight * 0.015),
                              _buildPrivacyCheckbox(),
                              SizedBox(height: screenHeight * 0.02),
                              _buildSignUpButton(),
                              SizedBox(height: screenHeight * 0.015),
                              _buildDivider(),
                              SizedBox(height: screenHeight * 0.01),
                              _buildSocialSignUp(),
                              SizedBox(height: screenHeight * 0.015),
                              _buildLoginLink(),
                              SizedBox(height: screenHeight * 0.015),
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
      ),
    );
  }

  Widget _buildLogo() {
    final screenHeight = MediaQuery.of(context).size.height;
    final logoSize = screenHeight < 700 ? 80.0 : 100.0;
    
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
                        color: const Color(0xFFEF4444).withOpacity(0.4),
                        blurRadius: 20,
                        spreadRadius: 3,
                      ),
                      BoxShadow(
                        color: const Color(0xFF6366F1).withOpacity(0.3),
                        blurRadius: 30,
                        spreadRadius: 6,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(logoSize / 2),
                    child: Stack(
                      children: [
                        // Animated background gradient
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
                        // Image with shimmer effect
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(logoSize / 2),
                          ),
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
                                    colors: [
                                      Color(0xFFEF4444),
                                      Color(0xFFF97316),
                                      Color(0xFFFBBF24),
                                    ],
                                  ),
                                ),
                                child: Icon(
                                  Icons.movie,
                                  size: logoSize * 0.4,
                                  color: Colors.white,
                                ),
                              );
                            },
                          ),
                        ),
                        // Overlay shimmer effect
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
                const SizedBox(height: 12),
                // Animated text with gradient
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [
                      Color(0xFFEF4444),
                      Color(0xFFF97316),
                      Color(0xFFFBBF24),
                      Color(0xFF6366F1),
                    ],
                  ).createShader(bounds),
                  child: const Text(
                    'Create Account',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildWelcomeText() {
    return Column(
      children: [
        Text(
          'Sign up to continue',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.white.withOpacity(0.7),
            height: 1.4,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildSignUpForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name Field
          Text(
            'Full Name',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 8),
          _buildModernTextField(
            controller: _nameController,
            focusNode: _nameFocusNode,
            hintText: 'Enter your full name',
            keyboardType: TextInputType.name,
            prefixIcon: Icons.person_outline,
            isFocused: _isNameFocused,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your full name';
              }
              if (value.length < 2) {
                return 'Name must be at least 2 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),

          // Email Field
          Text(
            'Email Address',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 8),
          _buildModernTextField(
            controller: _emailController,
            focusNode: _emailFocusNode,
            hintText: 'Enter email address',
            keyboardType: TextInputType.emailAddress,
            prefixIcon: Icons.email_outlined,
            isFocused: _isEmailFocused,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your email';
              }
              if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),

          // Phone Number Field
          Text(
            'Phone Number',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 8),
          _buildModernTextField(
            controller: _phoneController,
            focusNode: _phoneFocusNode,
            hintText: 'Enter phone number',
            keyboardType: TextInputType.phone,
            prefixIcon: Icons.phone_outlined,
            isFocused: _isPhoneFocused,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your phone number';
              }
              if (value.length < 10) {
                return 'Phone number must be at least 10 digits';
              }
              if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                return 'Please enter a valid phone number';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          
          // Password Field
          Text(
            'Password',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 8),
          _buildModernTextField(
            controller: _passwordController,
            focusNode: _passwordFocusNode,
            hintText: 'Create password',
            obscureText: !_isPasswordVisible,
            prefixIcon: Icons.lock_outline,
            isFocused: _isPasswordFocused,
            suffixIcon: IconButton(
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Icon(
                  _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
                  key: ValueKey(_isPasswordVisible),
                  color: _isPasswordFocused
                      ? const Color(0xFF6366F1)
                      : Colors.white.withOpacity(0.6),
                ),
              ),
              onPressed: () {
                HapticFeedback.selectionClick();
                setState(() {
                  _isPasswordVisible = !_isPasswordVisible;
                });
              },
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }
              if (value.length < 6) {
                return 'Password must be at least 6 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),

          // Confirm Password Field
          Text(
            'Confirm Password',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 8),
          _buildModernTextField(
            controller: _confirmPasswordController,
            focusNode: _confirmPasswordFocusNode,
            hintText: 'Re-enter password',
            obscureText: !_isConfirmPasswordVisible,
            prefixIcon: Icons.lock_outline,
            isFocused: _isConfirmPasswordFocused,
            suffixIcon: IconButton(
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Icon(
                  _isConfirmPasswordVisible ? Icons.visibility_off : Icons.visibility,
                  key: ValueKey(_isConfirmPasswordVisible),
                  color: _isConfirmPasswordFocused
                      ? const Color(0xFF6366F1)
                      : Colors.white.withOpacity(0.6),
                ),
              ),
              onPressed: () {
                HapticFeedback.selectionClick();
                setState(() {
                  _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                });
              },
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please confirm your password';
              }
              if (value != _passwordController.text) {
                return 'Passwords do not match';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildModernTextField({
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hintText,
    required bool isFocused,
    TextInputType? keyboardType,
    bool obscureText = false,
    IconData? prefixIcon,
    Widget? suffixIcon,
    String? Function(String?)? validator,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isFocused
              ? const Color(0xFF6366F1)
              : Colors.white.withOpacity(0.1),
          width: isFocused ? 2 : 1,
        ),
        color: isFocused
            ? const Color(0xFF6366F1).withOpacity(0.1)
            : Colors.white.withOpacity(0.05),
        boxShadow: isFocused
            ? [
                BoxShadow(
                  color: const Color(0xFF6366F1).withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ]
            : null,
      ),
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: keyboardType,
        obscureText: obscureText,
        validator: validator,
        inputFormatters: inputFormatters,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        onTap: () {
          HapticFeedback.selectionClick();
        },
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.white.withOpacity(0.5),
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: prefixIcon != null
              ? AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    prefixIcon,
                    color: isFocused
                        ? const Color(0xFF6366F1)
                        : Colors.white.withOpacity(0.6),
                    size: 18,
                  ),
                )
              : null,
          suffixIcon: suffixIcon,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 16,
          ),
          errorStyle: const TextStyle(
            color: Color(0xFFEF4444),
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildPrivacyCheckbox() {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() {
              _agreeToTerms = !_agreeToTerms;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: _agreeToTerms
                    ? const Color(0xFF6366F1)
                    : Colors.white.withOpacity(0.3),
                width: 2,
              ),
              color: _agreeToTerms
                  ? const Color(0xFF6366F1)
                  : Colors.transparent,
            ),
            child: _agreeToTerms
                ? const Icon(
                    Icons.check,
                    size: 12,
                    color: Colors.white,
                  )
                : null,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'I agree with ',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
                const TextSpan(
                  text: 'privacy policy',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF6366F1),
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSignUpButton() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _isLoading ? null : () {
          HapticFeedback.heavyImpact();
          _handleSignUp();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ).copyWith(
          backgroundColor: MaterialStateProperty.all(Colors.transparent),
          overlayColor: MaterialStateProperty.all(Colors.transparent),
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _isLoading
                  ? [Colors.grey.withOpacity(0.6), Colors.grey.withOpacity(0.6)]
                  : [const Color(0xFF6366F1), const Color(0xFF8B5CF6)],
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: _isLoading
                ? null
                : [
                    BoxShadow(
                      color: const Color(0xFF6366F1).withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
          ),
          child: Center(
            child: _isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            color: Colors.white.withOpacity(0.1),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'or sign up with',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            color: Colors.white.withOpacity(0.1),
          ),
        ),
      ],
    );
  }

  Widget _buildSocialSignUp() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialButton(
          onTap: () => _handleSocialSignUp('Google'),
          child: ClipOval(
            child: Container(
              width: 22,
              height: 22,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                'assets/images/icons/google.png',
                width: 22,
                height: 22,
                fit: BoxFit.contain,
                color: Colors.transparent,
                colorBlendMode: BlendMode.multiply,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.g_mobiledata,
                      color: Color(0xFF4285F4),
                      size: 12,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        _buildSocialButton(
          onTap: () => _handleSocialSignUp('Apple'),
          child: const Icon(
            Icons.apple,
            color: Colors.white,
            size: 26,
          ),
        ),
        const SizedBox(width: 12),
        _buildSocialButton(
          onTap: () => _handleSocialSignUp('Facebook'),
          child: const Icon(
            Icons.facebook,
            color: Color(0xFF1877F2),
            size: 24,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required VoidCallback onTap,
    required Widget child,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: Colors.white.withOpacity(0.1),
          ),
        ),
        child: Center(child: child),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Already have an account? ',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.white.withOpacity(0.7),
          ),
        ),
        GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            Navigator.pop(context);
          },
          child: const Text(
            'Sign In',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF6366F1),
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }

  // Updated method to handle successful signup and navigate to GalleriaApp
  void _handleSuccessfulSignup(User user) {
    print('Signup successful for user: ${user.email}');
    
    // Add a slight delay for better UX
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        // Navigate to GalleriaApp screen
        // Option 1: Replace current screen (user cannot go back to signup)
        Navigator.pushReplacementNamed(context, '/galleria');
        
        // Option 2: If you want to use a specific route
        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(builder: (context) => const GalleriaApp()),
        // );
        
        // Option 3: Clear entire stack and navigate to GalleriaApp
        // Navigator.pushNamedAndRemoveUntil(
        //   context, 
        //   '/galleria', 
        //   (route) => false,
        // );
      }
    });
  }
}