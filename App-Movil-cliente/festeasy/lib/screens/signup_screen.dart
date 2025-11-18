import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'login_screen.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFE53734);
    const Color backgroundLightColor = Color(0xFFF8F6F6);
    const Color textColor = Color(0xFF1B0E0E);
    const Color hintColor = Color(0xFF96504F);
    const Color fieldBorderColor = Color(0xFFE6D1D0);
    const Color lightGreyTextColor = Color(0xFF6B7280); // Adjusted for neutral-600/400

    return Scaffold(
      backgroundColor: backgroundLightColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 60),
                Text(
                  'Crear Cuenta',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: textColor,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Organiza tus eventos de forma fácil y rápida.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: lightGreyTextColor,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 32),
                const _SignupForm(),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '¿Ya tienes una cuenta? ',
                      style: GoogleFonts.inter(color: lightGreyTextColor, fontSize: 14),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                        );
                      },
                      child: Text(
                        'Inicia sesión',
                        style: GoogleFonts.inter(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SignupForm extends StatefulWidget {
  const _SignupForm();

  @override
  State<_SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<_SignupForm> {
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFFE53734);
    const Color hintColor = Color(0xFF96504F);
    const Color fieldBorderColor = Color(0xFFE6D1D0);
    const Color textColor = Color(0xFF1B0E0E);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          // Name field
          TextFormField(
            decoration: InputDecoration(
              hintText: 'Introduce tu nombre completo',
              labelText: 'Nombre completo',
              prefixIcon: const Icon(Icons.person_outline, color: hintColor),
              labelStyle: const TextStyle(color: textColor),
              hintStyle: const TextStyle(color: hintColor),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: const BorderSide(color: fieldBorderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: const BorderSide(color: primaryColor),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            ),
          ),
          const SizedBox(height: 16),
          // Email field
          TextFormField(
            decoration: InputDecoration(
              hintText: 'ejemplo@email.com',
              labelText: 'Correo electrónico',
              prefixIcon: const Icon(Icons.mail_outline, color: hintColor),
              labelStyle: const TextStyle(color: textColor),
              hintStyle: const TextStyle(color: hintColor),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: const BorderSide(color: fieldBorderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: const BorderSide(color: primaryColor),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          // Phone field
          TextFormField(
            decoration: InputDecoration(
              hintText: 'Introduce tu número de teléfono',
              labelText: 'Teléfono',
              prefixIcon: const Icon(Icons.phone_outlined, color: hintColor),
              labelStyle: const TextStyle(color: textColor),
              hintStyle: const TextStyle(color: hintColor),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: const BorderSide(color: fieldBorderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: const BorderSide(color: primaryColor),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            ),
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
          // Password field
          TextFormField(
            obscureText: !_isPasswordVisible,
            decoration: InputDecoration(
              hintText: 'Crea una contraseña segura',
              labelText: 'Contraseña',
              prefixIcon: const Icon(Icons.lock_outline, color: hintColor),
              labelStyle: const TextStyle(color: textColor),
              hintStyle: const TextStyle(color: hintColor),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: const BorderSide(color: fieldBorderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: const BorderSide(color: primaryColor),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
              suffixIcon: IconButton(
                icon: Icon(
                  _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  color: hintColor,
                ),
                onPressed: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
              ),
            ),
          ),
          const SizedBox(height: 32),
          // Signup button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              child: Text(
                'Registrar',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
