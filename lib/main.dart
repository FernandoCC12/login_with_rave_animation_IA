import 'package:flutter/material.dart';
import 'package:rive/rive.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bear Login',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // State Machine Controller
  StateMachineController? _controller;

  // Rive Inputs
  SMIInput<bool>? isChecking;
  SMIInput<bool>? isHandsUp;
  SMIInput<double>? numLook;
  SMITrigger? trigSuccess;
  SMITrigger? trigFail;

  // Controllers
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Focus Nodes
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  @override
  void initState() {
    super.initState();

    _emailFocus.addListener(() {
      if (_emailFocus.hasFocus) {
        isChecking?.value = true;
      } else {
        isChecking?.value = false;
      }
    });

    _passwordFocus.addListener(() {
      if (_passwordFocus.hasFocus) {
        isHandsUp?.value = true;
      } else {
        isHandsUp?.value = false;
      }
    });
  }

  void _onRiveInit(Artboard artboard) {
    _controller =
        StateMachineController.fromArtboard(artboard, 'Login Machine');
    if (_controller != null) {
      artboard.addController(_controller!);
      isChecking = _controller?.findInput<bool>('isChecking');
      isHandsUp = _controller?.findInput<bool>('isHandsUp');
      numLook = _controller?.findInput<double>('numLook');
      trigSuccess = _controller?.findSMI('trigSuccess');
      trigFail = _controller?.findSMI('trigFail');
    }
  }

  void _login() {
    _emailFocus.unfocus();
    _passwordFocus.unfocus();

    // Mock validation - credenciales en test/credenciales.txt
    if (_emailController.text == "fernando@admin.com" &&
        _passwordController.text == "admin123") {
      trigSuccess?.fire();
    } else {
      trigFail?.fire();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD6E2EA),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Responsive sizing
            final maxWidth = constraints.maxWidth > 420 ? 420.0 : constraints.maxWidth;
            final animHeight = constraints.maxHeight * 0.28;
            final topPadding = constraints.maxHeight * 0.02;

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Center(
                  child: SizedBox(
                    width: maxWidth,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(height: topPadding),
                        // Logo
                        Container(
                          width: 50,
                          height: 50,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              'ra',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[800],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Title
                        const Text(
                          'Rive + Flutter\nAnimated Guardian\nPolar Bear',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF5D707D),
                            height: 1.2,
                          ),
                        ),
                        // Bear + Card stacked
                        Stack(
                          alignment: Alignment.topCenter,
                          clipBehavior: Clip.none,
                          children: [
                            // White login card, pushed down to let the bear overlap
                            Padding(
                              padding: EdgeInsets.only(top: animHeight * 0.85),
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 20),
                                padding: const EdgeInsets.only(
                                  top: 20,
                                  left: 25,
                                  right: 25,
                                  bottom: 25,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.05),
                                      blurRadius: 20,
                                      offset: const Offset(0, 10),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    const SizedBox(height: 15),
                                    TextField(
                                      controller: _emailController,
                                      focusNode: _emailFocus,
                                      onChanged: (value) {
                                        numLook?.value =
                                            value.length.toDouble() * 2;
                                      },
                                      decoration: InputDecoration(
                                        hintText: 'Email',
                                        filled: true,
                                        fillColor: const Color(0xFFF0F0F0),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide.none,
                                        ),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 20, vertical: 15),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    TextField(
                                      controller: _passwordController,
                                      focusNode: _passwordFocus,
                                      obscureText: true,
                                      decoration: InputDecoration(
                                        hintText: 'Password',
                                        filled: true,
                                        fillColor: const Color(0xFFF0F0F0),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          borderSide: BorderSide.none,
                                        ),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 20, vertical: 15),
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    SizedBox(
                                      width: double.infinity,
                                      height: 50,
                                      child: ElevatedButton(
                                        onPressed: _login,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              const Color(0xFF2D9CDB),
                                          foregroundColor: Colors.white,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                          elevation: 0,
                                        ),
                                        child: const Text(
                                          'Login',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // Bear animation on top
                            SizedBox(
                              height: animHeight,
                              child: RiveAnimation.asset(
                                'assets/animated_login_character.riv',
                                fit: BoxFit.contain,
                                onInit: _onRiveInit,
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
          },
        ),
      ),
    );
  }
}
