import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:playniya_app/core/features/auth/presentation/pages/true_caller_login.dart';
import 'package:playniya_app/core/features/auth/presentation/pages/widgets/email_input_field.dart';
import '../../../../../routes/route_names.dart';
import '../../../../services/auth_service.dart';
import '../../../../theme/app_background_colors.dart';
import '../../../../theme/backgroundEffectImage.dart';
import '../../../../utils/screen_util.dart';
import '../cubit/login_cubit.dart';
import 'invite_code_page.dart';
import 'google_auth.dart';
import 'help_page.dart';
import 'widgets/login_button.dart';


class ContinueWithEmailPage extends StatefulWidget {
  const ContinueWithEmailPage({super.key});

  @override
  State<ContinueWithEmailPage> createState() => _ContinueWithEmailPageState();
}

class _ContinueWithEmailPageState extends State<ContinueWithEmailPage>
    with SingleTickerProviderStateMixin {
  bool _isChecked = false;
  bool _showError = false;
  late AnimationController _controller;
  late Animation<Offset> _shakeAnimation;

  String _email = '';
  String? _emailError;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _shakeAnimation = TweenSequence<Offset>([
      TweenSequenceItem(
          tween: Tween(begin: Offset.zero, end: const Offset(-0.04, 0)),
          weight: 1),
      TweenSequenceItem(
          tween: Tween(begin: const Offset(-0.04, 0), end: const Offset(0.04, 0)),
          weight: 1),
      TweenSequenceItem(
          tween: Tween(begin: const Offset(0.04, 0), end: const Offset(-0.02, 0)),
          weight: 1),
      TweenSequenceItem(
          tween: Tween(begin: const Offset(-0.02, 0), end: Offset.zero),
          weight: 1),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _triggerCheckboxError() async {
    setState(() {
      _showError = true;
    });
    _controller.forward(from: 0);

    await HapticFeedback.heavyImpact();
    await HapticFeedback.vibrate();
  }

  void _navigateToPage(Widget page) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => page),
    );
  }

  Widget


  _socialButton(String text, String imageAsset, VoidCallback onPressed) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        side: const BorderSide(color: Colors.white),
        padding: const EdgeInsets.symmetric(vertical: 12),
        backgroundColor: Colors.transparent,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imageAsset, width: 24, height: 24),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screen = ScreenSize(context);

    return BlocProvider(
      create: (_) => LoginCubit(LoginRepository()),
      child: Scaffold(
        body: Stack(
          children: [
            const Positioned.fill(child: BackgroundEffect()),
            const Positioned(left: 90, top: 42, child: BackgroundEffectImages()),
            PageView(
              physics: const NeverScrollableScrollPhysics(),
              children: [
                SingleChildScrollView(
                  child: Center(
                    child: Padding(
                      padding:
                      EdgeInsets.symmetric(horizontal: screen.width * 0.07),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: screen.height * 0.2),
                          Text(
                            'get_started'.tr(),
                            style: TextStyle(
                              fontSize: screen.width * 0.09,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.4,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: screen.height * 0.02),
                          Padding(
                            padding: const EdgeInsets.only(right: 78.0),
                            child: Text(
                              'enter_phone'.tr(),
                              style: TextStyle(
                                fontSize: screen.width * 0.030,
                                color: Colors.white70,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          SizedBox(height: screen.height * 0.01),
                          EmailInputField(
                            onChanged: (value) {
                              setState(() {
                                _email = value;
                                if (value.isEmpty) {
                                  _emailError = null;
                                } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                    .hasMatch(value)) {
                                  _emailError = 'invalid_email_format'.tr();
                                } else {
                                  _emailError = null;
                                }
                              });
                            },
                            errorText: _emailError,
                          ),
                          SizedBox(height: screen.height * 0.01),
                          Row(
                            children: [
                              Checkbox(
                                value: _isChecked,
                                onChanged: (val) {
                                  setState(() {
                                    _isChecked = val ?? false;
                                    _showError = false;
                                  });
                                },
                                activeColor: Colors.cyan,
                                checkColor: Colors.white,
                                side:
                                const BorderSide(color: Colors.white54),
                              ),
                              Expanded(
                                child: SlideTransition(
                                  position: _showError
                                      ? _shakeAnimation
                                      : AlwaysStoppedAnimation(Offset.zero),
                                  child: Text(
                                    'age_certify'.tr(),
                                    style: TextStyle(
                                      color: _showError
                                          ? Colors.red
                                          : Colors.white60,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: screen.height * 0.01),
                          LoginButton(
                            isCheckboxChecked: _isChecked,
                            onCheckboxError: _triggerCheckboxError,
                          ),
                          SizedBox(height: screen.height * 0.02),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  _navigateToPage(const InviteCodePage());
                                },
                                child: Text(
                                  'invite_code'.tr(),
                                  style: TextStyle(
                                    fontSize: screen.width * 0.03,
                                    color: Colors.white70,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(
                                      context, RouteNames.login);
                                },
                                child: Text(
                                  'phone_button'.tr(),
                                  style: TextStyle(
                                    fontSize: screen.width * 0.03,
                                    color: Colors.white70,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: screen.height * 0.03),
                          Row(
                            children: const [
                              Expanded(
                                  child: Divider(color: Colors.white24)),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                child: Text('or',
                                    style: TextStyle(color: Colors.white54)),
                              ),
                              Expanded(
                                  child: Divider(color: Colors.white24)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: _socialButton(
                                  'truecaller'.tr(),
                                  'assets/images/image (1).png',
                                      () {
                                    _navigateToPage(
                                        const TrueCallerLoginPage());
                                  },
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _socialButton(
                                  'google'.tr(),
                                  'assets/images/image.png',
                                      () {
                                    _navigateToPage(const GoogleLoginPage());
                                  },
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: screen.height * 0.29),
                          Text(
                            'continuing_text'.tr(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: 'Poppins',
                              fontSize: 10,
                              fontStyle: FontStyle.normal,
                              fontWeight: FontWeight.w300,
                              letterSpacing: 0.44,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              top: 40,
              right: 20,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const HelpPage()),
                  );
                },
                child: const Icon(
                  Icons.help_outline,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

