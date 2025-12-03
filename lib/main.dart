import 'package:flutter/material.dart';

void main() {
  runApp(const FigmaToCodeApp());
}

class FigmaToCodeApp extends StatelessWidget {
  const FigmaToCodeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: SignIn(),
          ),
        ),
      ),
    );
  }
}

class SignIn extends StatefulWidget {
  @override
  _SignInState createState() => _SignInState();
}

class _SignInState extends State<SignIn>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<Offset> _positionAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    _controller.repeat(reverse: true);

    _opacityAnimation =
        Tween<double>(begin: 0.7, end: 1.0).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        );

    _positionAnimation =
        Tween<Offset>(begin: Offset(0, -0.05), end: Offset(0, 0.05))
            .animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _socialButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(100),
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black26,
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 375,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        image: DecorationImage(
          image: AssetImage('assets/images/Image10.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        children: [
          // ---- COSMIC ANIMATION ----
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Opacity(
                opacity: _opacityAnimation.value.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: _positionAnimation.value * 50,
                  child: Center(
                    child: Text(
                      'cosmic',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          SizedBox(height: 32),

          // ---- LOGIN FORM ----
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              color: Colors.black.withOpacity(0.5),
            ),
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                // ---------------------------
                //   SIGN IN — CENTERED NOW
                // ---------------------------
                Center(
                  child: Text(
                    'Sign in',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 16),

                // EMAIL FIELD
                TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'NeilArm30@gmail.com',
                    hintStyle: TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.black26,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(44),
                      borderSide: BorderSide(color: Colors.white70),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: 20, vertical: 14),
                  ),
                ),

                SizedBox(height: 16),

                // PASSWORD FIELD
                TextField(
                  obscureText: true,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Password',
                    hintStyle: TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Colors.black26,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(44),
                      borderSide: BorderSide(color: Colors.white70),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: 20, vertical: 14),
                  ),
                ),

                SizedBox(height: 8),

                // ---------------------------
                //     FORGOT PASSWORD
                // ---------------------------
                GestureDetector(
                  onTap: () => print("Forgot password tapped"),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Forgot Password?',
                      style: TextStyle(color: Colors.cyanAccent),
                    ),
                  ),
                ),

                SizedBox(height: 16),

                // SIGN IN BUTTON
                InkWell(
                  borderRadius: BorderRadius.circular(44),
                  onTap: () => print("Sign in pressed"),
                  child: Container(
                    width: double.infinity,
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(44),
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF00E5E5),
                          Color(0xFF72A4F1),
                          Color(0xFFE860FF),
                        ],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Sign in',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 24),

                Text(
                  'or sign in using',
                  style: TextStyle(color: Colors.white70),
                ),

                SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _socialButton(Icons.alternate_email,
                            () => print("Google clicked")),
                    SizedBox(width: 16),
                    _socialButton(Icons.facebook,
                            () => print("Facebook clicked")),
                    SizedBox(width: 16),
                    _socialButton(Icons.g_mobiledata,
                            () => print("G Mobile clicked")),
                  ],
                ),

                SizedBox(height: 16),

                // ---------------------------
                //          SIGN UP
                // ---------------------------
                GestureDetector(
                  onTap: () => print("Sign Up tapped"),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "Don't have an account? ",
                          style: TextStyle(color: Colors.white70),
                        ),
                        TextSpan(
                          text: 'Sign Up',
                          style: TextStyle(color: Colors.cyanAccent),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
