import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../../../../core/theme/app_colors.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = true; // Your placeholder logic

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AuthState>(authProvider, (previous, next) {
      if (next.status == AuthStatus.error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.errorMessage ?? 'Login failed')),
        );
      }
    });

    final authState = ref.watch(authProvider);
    final isLoading = authState.status == AuthStatus.loading;

    return Scaffold(
      backgroundColor: AppColors.primaryGreen,
      resizeToAvoidBottomInset: true, // Pushes layout up safely when keyboard opens
      body: SafeArea(
        child: Column(
          children: [
            // -------------------- FIXED GREEN HEADER --------------------
            Container(
              height: MediaQuery.of(context).size.height * 0.38,
              color: AppColors.primaryGreen,
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 10),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1B4A3E),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFF2E5B4D), width: 1.5),
                        ),
                        child: const Icon(Icons.shopping_bag_outlined, size: 28, color: AppColors.accentGold),
                      ),
                      const SizedBox(height: 16),
                      const Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Welcome ',
                              style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                            ),
                            TextSpan(
                              text: 'back',
                              style: TextStyle(color: Color(0xFF7DE08C), fontSize: 28, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Sign in to continue shopping',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                  
                  // -------------------- BAG IMAGE PLACEHOLDER --------------------
                  Align(
                    alignment: Alignment.topRight,
                    child: SizedBox(
                      width: 140,
                      height: 180,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(color: Colors.white24, width: 2, strokeAlign: BorderSide.strokeAlignOutside),
                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(20)),
                        ),
                        alignment: Alignment.center,
                        child: const Text('3D Bag Image', style: TextStyle(color: Colors.white24, fontSize: 10)),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // -------------------- WHITE CARD (NOW SCROLLS INSTEAD OF CRASHING) --------------------
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // INPUT FIELDS
                      const Text('Username', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _usernameController,
                        decoration: _buildInputDecoration(
                          icon: Icons.person_outline,
                          iconColor: AppColors.primaryGreen,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text('Password', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: _buildInputDecoration(
                          icon: Icons.lock_outline,
                          iconColor: AppColors.primaryGreen,
                          isPassword: true,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // REMEMBER ME CHECKBOX
                      Transform.scale(
                        scale: 0.85,
                        child: Row(
                          children: [
                            Theme(
                              data: ThemeData(unselectedWidgetColor: Colors.grey.shade400),
                              child: Checkbox(
                                value: _rememberMe,
                                activeColor: AppColors.primaryGreen,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                onChanged: (bool? value) {
                                  setState(() => _rememberMe = value ?? false);
                                },
                              ),
                            ),
                            const Text('Remember me', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // LOGIN BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryGreen,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 0,
                          ),
                          onPressed: isLoading
                              ? null
                              : () => ref.read(authProvider.notifier).login(
                                    _usernameController.text.trim(),
                                    _passwordController.text,
                                  ),
                          child: isLoading
                              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                              : Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  child: Row(
                                    children: [
                                      const Spacer(),
                                      const Text('Log in', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                                      const Spacer(),
                                      Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: const BoxDecoration(
                                          color: Color(0xFF2E5B4D),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // DIVIDER "OR"
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey.shade200)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text('or', style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
                          ),
                          Expanded(child: Divider(color: Colors.grey.shade200)),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // SOCIAL BUTTONS
                      Row(
                        children: [
                          _buildSocialButton(
                            label: 'Google',
                            icon: Icons.g_mobiledata,
                            imageUrl: 'https://img.icons8.com/color/48/000000/google-logo.png',
                            color: Colors.blue,
                          ),
                          const SizedBox(width: 12),
                          _buildSocialButton(
                            label: 'Apple',
                            icon: Icons.apple,
                            imageUrl: null,
                            color: Colors.black,
                          ),
                          const SizedBox(width: 12),
                          _buildSocialButton(
                            label: 'Facebook',
                            icon: Icons.facebook,
                            imageUrl: null,
                            color: Colors.blue,
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // FORGOT PASSWORD
                      Center(
                        child: GestureDetector(
                          onTap: () {},
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'Forgot password?',
                                style: TextStyle(color: AppColors.primaryGreen, fontSize: 14, fontWeight: FontWeight.w500),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.chevron_right, color: AppColors.primaryGreen, size: 16),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // SIGN UP PILL FOOTER
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F7F1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              "Don't have an account? ",
                              style: TextStyle(color: Colors.black87, fontSize: 14, fontWeight: FontWeight.w500),
                            ),
                            GestureDetector(
                              onTap: () {}, // Placeholder
                              child: const Text(
                                'Sign up',
                                style: TextStyle(color: AppColors.primaryGreen, fontSize: 14, fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Extra bottom padding for safe area
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // HELPER: Input Decoration
  InputDecoration _buildInputDecoration({required IconData icon, required Color iconColor, bool isPassword = false}) {
    return InputDecoration(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.primaryGreen, width: 1.5),
      ),
      prefixIcon: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Container(
          width: 30,
          decoration: BoxDecoration(
            color: const Color(0xFFF0F7F1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
      ),
      suffixIcon: isPassword
          ? IconButton(
              icon: Icon(_obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: Colors.grey),
              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
            )
          : null,
      contentPadding: const EdgeInsets.symmetric(vertical: 18),
    );
  }

  // HELPER: Social Buttons
  Widget _buildSocialButton({required String label, required IconData icon, String? imageUrl, required Color color}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (imageUrl != null)
              Image.network(
                imageUrl,
                height: 20,
                width: 20,
                errorBuilder: (context, error, stackTrace) => Icon(icon, color: color, size: 20),
              )
            else
              Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(color: Colors.black87, fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}