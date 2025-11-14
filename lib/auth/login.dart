import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  LoginPageState createState() => LoginPageState();
}

class LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  final _formKey = GlobalKey<FormState>();
  late AnimationController _animationController;
  bool _isHovered = false;
  bool _isEmailFocused = false;
  bool _isPasswordFocused = false;
  bool _isButtonHovered = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF0A0E27),
              const Color(0xFF1A1F3A),
              const Color(0xFF0F1419),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Animated background particles
            _buildAnimatedBackground(),
            // Main content
            Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: _buildLoginCard(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return CustomPaint(
          painter: ParticlePainter(_animationController.value),
          size: Size.infinite,
        );
      },
    );
  }

  Widget _buildLoginCard() {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        width: MediaQuery.of(context).size.width > 600 ? 480 : 380,
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withOpacity(0.1),
              Colors.white.withOpacity(0.05),
            ],
          ),
          border: Border.all(
            color: Colors.white.withOpacity(_isHovered ? 0.3 : 0.1),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 30,
              spreadRadius: 5,
            ),
            BoxShadow(
              color: const Color(0xFF00D4FF).withOpacity(_isHovered ? 0.2 : 0.0),
              blurRadius: 40,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              const SizedBox(height: 40),
              _buildEmailField(),
              const SizedBox(height: 24),
              _buildPasswordField(),
              const SizedBox(height: 12),
              _buildForgotPassword(),
              const SizedBox(height: 32),
              _buildLoginButton(),
              const SizedBox(height: 24),
              _buildDivider(),
              const SizedBox(height: 24),
              _buildSignUpLink(),
            ],
          ),
        ),
      )
          .animate()
          .fadeIn(duration: 600.ms, curve: Curves.easeOut)
          .slideY(begin: 0.1, end: 0, duration: 600.ms, curve: Curves.easeOut),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                const Color(0xFF00D4FF).withOpacity(0.3),
                const Color(0xFF0066FF).withOpacity(0.3),
              ],
            ),
            border: Border.all(
              color: const Color(0xFF00D4FF).withOpacity(0.5),
              width: 2,
            ),
          ),
          child: const Icon(
            Icons.account_balance,
            size: 48,
            color: Color(0xFF00D4FF),
          ),
        )
            .animate()
            .scale(delay: 200.ms, duration: 500.ms, curve: Curves.elasticOut)
            .shimmer(delay: 700.ms, duration: 1200.ms, color: Colors.white.withOpacity(0.3)),
        const SizedBox(height: 24),
        const Text(
          'Traders Playground',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        )
            .animate()
            .fadeIn(delay: 300.ms, duration: 500.ms)
            .slideX(begin: -0.2, end: 0, delay: 300.ms),
        const SizedBox(height: 8),
        Text(
          'Enterprise Trading Platform',
          style: TextStyle(
            fontSize: 14,
            color: Colors.white.withOpacity(0.7),
            letterSpacing: 0.5,
          ),
        )
            .animate()
            .fadeIn(delay: 400.ms, duration: 500.ms),
        const SizedBox(height: 4),
        Text(
          'Access your professional trading dashboard',
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withOpacity(0.5),
          ),
        )
            .animate()
            .fadeIn(delay: 500.ms, duration: 500.ms),
      ],
    );
  }

  Widget _buildEmailField() {
    return MouseRegion(
      onEnter: (_) => setState(() => _isEmailFocused = true),
      onExit: (_) => setState(() => _isEmailFocused = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _isEmailFocused
                ? const Color(0xFF00D4FF)
                : Colors.white.withOpacity(0.2),
            width: _isEmailFocused ? 2 : 1,
          ),
          boxShadow: _isEmailFocused
              ? [
                  BoxShadow(
                    color: const Color(0xFF00D4FF).withOpacity(0.3),
                    blurRadius: 12,
                    spreadRadius: 0,
                  ),
                ]
              : null,
        ),
        child: TextFormField(
          controller: _emailController,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: 'Corporate Email',
            labelStyle: TextStyle(
              color: _isEmailFocused
                  ? const Color(0xFF00D4FF)
                  : Colors.white.withOpacity(0.6),
              fontSize: 14,
            ),
            hintText: 'name@company.com',
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
            prefixIcon: Icon(
              Icons.email_outlined,
              color: _isEmailFocused
                  ? const Color(0xFF00D4FF)
                  : Colors.white.withOpacity(0.6),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.05),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 18,
            ),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Enter your corporate email';
            }
            if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$')
                .hasMatch(value)) {
              return 'Invalid email format';
            }
            return null;
          },
        ),
      )
          .animate()
          .fadeIn(delay: 600.ms, duration: 400.ms)
          .slideX(begin: -0.1, end: 0, delay: 600.ms),
    );
  }

  Widget _buildPasswordField() {
    return MouseRegion(
      onEnter: (_) => setState(() => _isPasswordFocused = true),
      onExit: (_) => setState(() => _isPasswordFocused = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _isPasswordFocused
                ? const Color(0xFF00D4FF)
                : Colors.white.withOpacity(0.2),
            width: _isPasswordFocused ? 2 : 1,
          ),
          boxShadow: _isPasswordFocused
              ? [
                  BoxShadow(
                    color: const Color(0xFF00D4FF).withOpacity(0.3),
                    blurRadius: 12,
                    spreadRadius: 0,
                  ),
                ]
              : null,
        ),
        child: TextFormField(
          controller: _passwordController,
          obscureText: !_isPasswordVisible,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          decoration: InputDecoration(
            labelText: 'Password',
            labelStyle: TextStyle(
              color: _isPasswordFocused
                  ? const Color(0xFF00D4FF)
                  : Colors.white.withOpacity(0.6),
              fontSize: 14,
            ),
            hintText: 'Enter your secure password',
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
            prefixIcon: Icon(
              Icons.lock_outline,
              color: _isPasswordFocused
                  ? const Color(0xFF00D4FF)
                  : Colors.white.withOpacity(0.6),
            ),
            suffixIcon: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
                child: Icon(
                  _isPasswordVisible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: _isPasswordFocused
                      ? const Color(0xFF00D4FF)
                      : Colors.white.withOpacity(0.6),
                ),
              ),
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.05),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 18,
            ),
          ),
          validator: (value) {
            if (value == null || value.length < 8) {
              return 'Password must be at least 8 characters';
            }
            return null;
          },
        ),
      )
          .animate()
          .fadeIn(delay: 700.ms, duration: 400.ms)
          .slideX(begin: -0.1, end: 0, delay: 700.ms),
    );
  }

  Widget _buildForgotPassword() {
    return Align(
      alignment: Alignment.centerRight,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () {
            // Handle forgot password
          },
          child: Text(
            'Forgot Password?',
            style: TextStyle(
              color: const Color(0xFF00D4FF),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          )
              .animate(onPlay: (controller) => controller.repeat())
              .shimmer(duration: 2000.ms, color: Colors.white.withOpacity(0.3)),
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 800.ms, duration: 400.ms);
  }

  Widget _buildLoginButton() {
    return MouseRegion(
      onEnter: (_) => setState(() => _isButtonHovered = true),
      onExit: (_) => setState(() => _isButtonHovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: _isButtonHovered
                ? [
                    const Color(0xFF00D4FF),
                    const Color(0xFF0066FF),
                  ]
                : [
                    const Color(0xFF0066FF),
                    const Color(0xFF00D4FF),
                  ],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00D4FF).withOpacity(_isButtonHovered ? 0.6 : 0.4),
              blurRadius: _isButtonHovered ? 20 : 12,
              spreadRadius: _isButtonHovered ? 2 : 0,
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              if (_formKey.currentState!.validate()) {
                if (kDebugMode) {
                  print("Login Successful! Redirecting...");
                }
                Navigator.pushReplacementNamed(context, '/home');
              }
            },
            borderRadius: BorderRadius.circular(12),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Sign In',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: _isButtonHovered ? 0.25 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      )
          .animate()
          .fadeIn(delay: 900.ms, duration: 400.ms)
          .scale(delay: 900.ms, begin: const Offset(0.95, 0.95), duration: 400.ms),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.white.withOpacity(0.2),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'OR',
            style: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 12,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withOpacity(0.2),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    )
        .animate()
        .fadeIn(delay: 1000.ms, duration: 400.ms);
  }

  Widget _buildSignUpLink() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  const SignUpPage(),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return FadeTransition(opacity: animation, child: child);
              },
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14,
              ),
              children: [
                const TextSpan(text: "Don't have an account? "),
                TextSpan(
                  text: 'Create Account',
                  style: TextStyle(
                    color: const Color(0xFF00D4FF),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 1100.ms, duration: 400.ms);
  }
}

// Custom painter for animated background particles
class ParticlePainter extends CustomPainter {
  final double animationValue;

  ParticlePainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2);

    // Draw animated particles
    for (int i = 0; i < 20; i++) {
      final x = (size.width * (i * 0.1)) % size.width;
      final y = (size.height * 0.5 +
          (size.height * 0.3 * (i % 3 - 1) * (animationValue + i * 0.1)) %
              size.height);
      final radius = 2.0 + (i % 3) * 1.0;
      final opacity = 0.1 + (i % 3) * 0.05;

      paint.color = const Color(0xFF00D4FF).withOpacity(opacity);
      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
