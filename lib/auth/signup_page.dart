import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'login.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  SignUpPageState createState() => SignUpPageState();
}

class SignUpPageState extends State<SignUpPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _companyController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  final _formKey = GlobalKey<FormState>();
  late AnimationController _animationController;
  bool _isHovered = false;
  Map<String, bool> _fieldFocusStates = {};
  bool _isButtonHovered = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    _fieldFocusStates = {
      'email': false,
      'phone': false,
      'password': false,
      'confirmPassword': false,
      'fullName': false,
      'company': false,
    };
  }

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _fullNameController.dispose();
    _companyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
            // Animated background
            _buildAnimatedBackground(),
            // Main content
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24.0,
                      vertical: 40.0,
                    ),
                    child: _buildSignUpCard(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return CustomPaint(
              painter: ParticlePainter(_animationController.value),
              size: Size(constraints.maxWidth, constraints.maxHeight),
            );
          },
        );
      },
    );
  }

  Widget _buildSignUpCard() {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = screenWidth > 600 ? 520.0 : (screenWidth - 48).clamp(320.0, 520.0);
    
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        width: cardWidth,
        constraints: BoxConstraints(
          maxWidth: cardWidth,
          minWidth: 320,
        ),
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
              const SizedBox(height: 32),
              _buildFullNameField(),
              const SizedBox(height: 20),
              _buildCompanyField(),
              const SizedBox(height: 20),
              _buildEmailField(),
              const SizedBox(height: 20),
              _buildPhoneField(),
              const SizedBox(height: 20),
              _buildPasswordField(),
              const SizedBox(height: 20),
              _buildConfirmPasswordField(),
              const SizedBox(height: 32),
              _buildSignUpButton(),
              const SizedBox(height: 24),
              _buildDivider(),
              const SizedBox(height: 24),
              _buildLoginLink(),
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(duration: 300.ms, curve: Curves.easeOut)
        .slideY(begin: 0.05, end: 0, duration: 400.ms, curve: Curves.easeOut);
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
            Icons.person_add_alt_1,
            size: 48,
            color: Color(0xFF00D4FF),
          ),
        )
            .animate()
            .scale(delay: 100.ms, duration: 400.ms, curve: Curves.easeOut)
            .fadeIn(delay: 100.ms, duration: 300.ms),
        const SizedBox(height: 24),
        const Text(
          'Join Traders Playground',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        )
            .animate()
            .fadeIn(delay: 150.ms, duration: 400.ms),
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
            .fadeIn(delay: 200.ms, duration: 400.ms),
        const SizedBox(height: 4),
        Text(
          'Create your professional trading account',
          style: TextStyle(
            fontSize: 12,
            color: Colors.white.withOpacity(0.5),
          ),
        )
            .animate()
            .fadeIn(delay: 250.ms, duration: 400.ms),
      ],
    );
  }

  Widget _buildFullNameField() {
    return _buildAnimatedTextField(
      controller: _fullNameController,
      label: 'Full Name',
      hint: 'John Doe',
      icon: Icons.person_outline,
      fieldKey: 'fullName',
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Enter your full name';
        }
        return null;
      },
      delay: 300.ms,
    );
  }

  Widget _buildCompanyField() {
    return _buildAnimatedTextField(
      controller: _companyController,
      label: 'Company Name',
      hint: 'Your Corporation',
      icon: Icons.business_outlined,
      fieldKey: 'company',
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Enter your company name';
        }
        return null;
      },
      delay: 350.ms,
    );
  }

  Widget _buildEmailField() {
    return _buildAnimatedTextField(
      controller: _emailController,
      label: 'Corporate Email',
      hint: 'name@company.com',
      icon: Icons.email_outlined,
      fieldKey: 'email',
      keyboardType: TextInputType.emailAddress,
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
      delay: 400.ms,
    );
  }

  Widget _buildPhoneField() {
    return _buildAnimatedTextField(
      controller: _phoneController,
      label: 'Phone Number',
      hint: '+1 (555) 123-4567',
      icon: Icons.phone_outlined,
      fieldKey: 'phone',
      keyboardType: TextInputType.phone,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Enter your phone number';
        }
        if (!RegExp(r'^\+?[\d\s\-\(\)]{10,}$').hasMatch(value)) {
          return 'Enter a valid phone number';
        }
        return null;
      },
      delay: 450.ms,
    );
  }

  Widget _buildPasswordField() {
    return MouseRegion(
      onEnter: (_) => setState(() => _fieldFocusStates['password'] = true),
      onExit: (_) => setState(() => _fieldFocusStates['password'] = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _fieldFocusStates['password'] == true
                ? const Color(0xFF00D4FF)
                : Colors.white.withOpacity(0.2),
            width: _fieldFocusStates['password'] == true ? 2 : 1,
          ),
          boxShadow: _fieldFocusStates['password'] == true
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
              color: _fieldFocusStates['password'] == true
                  ? const Color(0xFF00D4FF)
                  : Colors.white.withOpacity(0.6),
              fontSize: 14,
            ),
            hintText: 'Minimum 8 characters',
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
            prefixIcon: Icon(
              Icons.lock_outline,
              color: _fieldFocusStates['password'] == true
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
                  color: _fieldFocusStates['password'] == true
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
            if (!RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)').hasMatch(value)) {
              return 'Password must contain uppercase, lowercase, and number';
            }
            return null;
          },
        ),
      )
          .animate()
          .fadeIn(delay: 500.ms, duration: 300.ms),
    );
  }

  Widget _buildConfirmPasswordField() {
    return MouseRegion(
      onEnter: (_) => setState(() => _fieldFocusStates['confirmPassword'] = true),
      onExit: (_) => setState(() => _fieldFocusStates['confirmPassword'] = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _fieldFocusStates['confirmPassword'] == true
                ? const Color(0xFF00D4FF)
                : Colors.white.withOpacity(0.2),
            width: _fieldFocusStates['confirmPassword'] == true ? 2 : 1,
          ),
          boxShadow: _fieldFocusStates['confirmPassword'] == true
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
          controller: _confirmPasswordController,
          obscureText: !_isConfirmPasswordVisible,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          decoration: InputDecoration(
            labelText: 'Confirm Password',
            labelStyle: TextStyle(
              color: _fieldFocusStates['confirmPassword'] == true
                  ? const Color(0xFF00D4FF)
                  : Colors.white.withOpacity(0.6),
              fontSize: 14,
            ),
            hintText: 'Re-enter your password',
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
            prefixIcon: Icon(
              Icons.lock_outline,
              color: _fieldFocusStates['confirmPassword'] == true
                  ? const Color(0xFF00D4FF)
                  : Colors.white.withOpacity(0.6),
            ),
            suffixIcon: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                  });
                },
                child: Icon(
                  _isConfirmPasswordVisible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: _fieldFocusStates['confirmPassword'] == true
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
            if (value != _passwordController.text) {
              return 'Passwords do not match';
            }
            return null;
          },
        ),
      )
          .animate()
          .fadeIn(delay: 550.ms, duration: 300.ms),
    );
  }

  Widget _buildAnimatedTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required String fieldKey,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    required Duration delay,
  }) {
    return MouseRegion(
      onEnter: (_) => setState(() => _fieldFocusStates[fieldKey] = true),
      onExit: (_) => setState(() => _fieldFocusStates[fieldKey] = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _fieldFocusStates[fieldKey] == true
                ? const Color(0xFF00D4FF)
                : Colors.white.withOpacity(0.2),
            width: _fieldFocusStates[fieldKey] == true ? 2 : 1,
          ),
          boxShadow: _fieldFocusStates[fieldKey] == true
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
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(
              color: _fieldFocusStates[fieldKey] == true
                  ? const Color(0xFF00D4FF)
                  : Colors.white.withOpacity(0.6),
              fontSize: 14,
            ),
            hintText: hint,
            hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
            prefixIcon: Icon(
              icon,
              color: _fieldFocusStates[fieldKey] == true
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
          validator: validator,
        ),
      )
          .animate()
          .fadeIn(delay: delay, duration: 300.ms),
    );
  }

  Widget _buildSignUpButton() {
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
                // Perform sign-up logic
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Account created successfully!'),
                    backgroundColor: Color(0xFF00D4FF),
                  ),
                );
                Navigator.pushReplacementNamed(context, '/home');
              }
            },
            borderRadius: BorderRadius.circular(12),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Create Account',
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
          .fadeIn(delay: 600.ms, duration: 300.ms),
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
        .fadeIn(delay: 650.ms, duration: 300.ms);
  }

  Widget _buildLoginLink() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  const LoginPage(),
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
                const TextSpan(text: 'Already have an account? '),
                TextSpan(
                  text: 'Sign In',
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
        .fadeIn(delay: 700.ms, duration: 300.ms);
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
