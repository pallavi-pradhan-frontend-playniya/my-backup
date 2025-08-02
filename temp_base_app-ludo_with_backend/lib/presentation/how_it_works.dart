// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../../../../../core/theme/app_background_color.dart';
// import '../../../../../core/theme/app_colors.dart';
// import '../../../../../core/theme/background_effect.dart';
//

//
// class HowItWorkScreen extends StatefulWidget {
//   const HowItWorkScreen({Key? key}) : super(key: key);
//
//   @override
//   _HowItWorkScreenState createState() => _HowItWorkScreenState();
// }
//
// class _HowItWorkScreenState extends State<HowItWorkScreen> {
//   final List<bool> _expandedItems = [false, false, false, false];
//
//   void openSmsApp(String message) async {
//     final Uri smsUri = Uri(
//       scheme: 'sms',
//
//       queryParameters: <String, String>{'body': message},
//     );
//     if (await canLaunchUrl(smsUri)) {
//       await launchUrl(smsUri);
//     } else {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('Could not open SMS app')));
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.bgforrefferal,
//         leading: IconButton(
//           icon: const Icon(
//             Icons.arrow_back_ios_new,
//             color: AppColors.whiteColor,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text(
//           'back'.tr(),
//           style: const TextStyle(
//             color: AppColors.whiteColor,
//             fontSize: 26,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ),
//       body: Stack(
//         children: [
//           BackgroundColor(),
//           BackgroundEffect(),
//           Column(
//             children: [
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: const EdgeInsets.all(25),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'how_it_works'.tr(),
//                         style: const TextStyle(
//                           color: AppColors.whiteColor,
//                           fontSize: 29,
//                           fontWeight: FontWeight.w600,
//                           fontFamily: "Signika",
//                           letterSpacing: 1.52,
//                         ),
//                       ),
//                       const SizedBox(height: 24),
//                       _buildStepItem(
//                         index: 0,
//                         title: 'share_code'.tr(),
//                         subtitle: 'friend_uses_code'.tr(),
//                       ),
//                       _buildStepItem(
//                         index: 1,
//                         title: 'friend_gets_bonus'.tr(),
//                         subtitle: 'get_instant_cash'.tr(),
//                       ),
//                       _buildStepItem(
//                         index: 2,
//                         title: 'you_get_rewards'.tr(),
//                         subtitle: "you_get_cash".tr(),
//                         isLast: true,
//                       ),
//                       const SizedBox(height: 32),
//                       Text(
//                         'faqs'.tr(),
//                         style: const TextStyle(
//                           color: AppColors.whiteColor,
//                           fontSize: 29,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       const SizedBox(height: 16),
//                       for (int i = 0; i < _expandedItems.length; i++)
//                         _buildFaqItem(
//                           title:
//                           i == 0
//                               ? 'how_to_refer'.tr()
//                               : i == 1
//                               ? 'collect_rewards'.tr()
//                               : i == 2
//                               ? 'withdraw_rewards'.tr()
//                               : 'how_to_refer'.tr(),
//                           index: i,
//                         ),
//                       const SizedBox(height: 20),
//                     ],
//                   ),
//                 ),
//               ),
//
//               // Bottom Buttons
//               Container(
//                 color: AppColors.bgforrefferal,
//                 padding: const EdgeInsets.all(16),
//                 child: Row(
//                   children: [
//                     // Invite Now (SMS)
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: () {
//                           launchWhatsApp();
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.whiteColor,
//                           foregroundColor: AppColors.buttonColor,
//                           padding: const EdgeInsets.symmetric(vertical: 16),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: Center(
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               CircleAvatar(
//                                 backgroundColor: AppColors.tetrisgreen,
//                                 radius: 10,
//                                 child: Icon(Icons.call, size: 13,color: AppColors.whiteColor,),
//                               ),SizedBox(width: 10,),
//                               Text(
//                                 'invite_now'.tr(),
//                                 style: const TextStyle(
//                                   fontWeight: FontWeight.w700,
//                                   fontSize: 11,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 16),
//
//                     Expanded(
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Share.share(
//                             'Check out this amazing app: https://example.com',
//                           );
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF30294F),
//                           padding: const EdgeInsets.symmetric(vertical: 16),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               'share_code'.tr(),
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.w700,
//                                 fontSize: 11,
//                                 color: AppColors.whiteColor,
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             const Icon(
//                               Icons.share,
//                               size: 18,
//                               color: AppColors.whiteColor,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildStepItem({
//     required int index,
//     required String title,
//     required String subtitle,
//     bool isLast = false,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Column(
//           children: [
//             Container(
//               width: 20,
//               height: 20,
//               decoration: BoxDecoration(
//                 color: AppColors.buttonColor,
//                 shape: BoxShape.circle,
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppColors.buttonColor.withOpacity(0.5),
//                     spreadRadius: 4,
//                     blurRadius: 15,
//                   ),
//                 ],
//               ),
//             ),
//             if (!isLast)
//               Container(width: 2, height: 64, color: AppColors.buttonColor),
//           ],
//         ),
//         const SizedBox(width: 16),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: AppColors.whiteColor,
//                   fontSize: 22,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 subtitle,
//                 style: const TextStyle(
//                   color: Colors.grey,
//                   fontSize: 12,
//                   fontWeight: FontWeight.w200,
//                 ),
//               ),
//               SizedBox(height: isLast ? 0 : 32),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildFaqItem({required String title, required int index}) {
//     return Column(
//       children: [
//         Container(
//           margin: const EdgeInsets.only(bottom: 12),
//           decoration: BoxDecoration(
//             color: const Color(0xFF2C2C3A),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: ListTile(
//             title: Text(
//               title,
//               style: const TextStyle(
//                 color: AppColors.whiteColor,
//                 fontSize: 14,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             trailing: Icon(
//               _expandedItems[index]
//                   ? Icons.keyboard_arrow_up
//                   : Icons.keyboard_arrow_down,
//               color: AppColors.whiteColor,
//             ),
//             onTap:
//                 () => setState(
//                   () => _expandedItems[index] = !_expandedItems[index],
//             ),
//           ),
//         ),
//         if (_expandedItems[index])
//           Center(
//             child: Container(
//               padding: const EdgeInsets.all(12),
//               width: MediaQuery.of(context).size.width / 1.4,
//               margin: const EdgeInsets.only(bottom: 12),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF1E2736),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Column(
//                 children: [
//                   Text(
//                     'refer_share'.tr(),
//                     style: const TextStyle(
//                       color: AppColors.whiteColor,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     'refer_share'.tr(),
//                     style: const TextStyle(
//                       color: AppColors.whiteColor,
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//       ],
//     );
//   }
//
//   launchWhatsApp() async {
//     const url = 'whatsapp://send?phone=+91123456789';
//     if (await canLaunchUrl(Uri.parse(url))) {
//       await launchUrl(Uri.parse(url));
//     } else {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("WhatsApp not installed")));
//     }
//   }
// }
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_background_color.dart';
import '../../../../core/theme/background_effect.dart';
import '../core/features/auth/presentation/cubit/how_it_works_cubit.dart';
import '../core/features/auth/presentation/pages/widgets/faq_item.dart';
import '../core/features/auth/presentation/pages/widgets/step_item.dart';


class HowItWorksScreen extends StatelessWidget {
  const HowItWorksScreen({super.key});

  void launchWhatsApp(BuildContext context) async {
    const url = 'whatsapp://send?phone=+91123456789';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("WhatsApp not installed")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HowItWorksCubit(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.bgforrefferal,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: AppColors.whiteColor),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text('back'.tr(),
            style: const TextStyle(
              color: AppColors.whiteColor,
              fontSize: 26,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        body: Stack(
          children: [
            BackgroundColor(),
            BackgroundEffect(),
            Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('how_it_works'.tr(),
                          style: const TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 29,
                            fontWeight: FontWeight.w600,
                            fontFamily: "Signika",
                            letterSpacing: 1.52,
                          ),
                        ),
                        const SizedBox(height: 24),
                        StepItem(index: 0, title: 'share_code'.tr(), subtitle: 'friend_uses_code'.tr()),
                        StepItem(index: 1, title: 'friend_gets_bonus'.tr(), subtitle: 'get_instant_cash'.tr()),
                        StepItem(index: 2, title: 'you_get_rewards'.tr(), subtitle: 'you_get_cash'.tr(), isLast: true),
                        const SizedBox(height: 32),
                        Text('faqs'.tr(),
                          style: const TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 29,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ...List.generate(4, (i) => FaqItem(index: i)),
                      ],
                    ),
                  ),
                ),
                Container(
                  color: AppColors.bgforrefferal,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => launchWhatsApp(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.whiteColor,
                            foregroundColor: AppColors.buttonColor,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const CircleAvatar(
                                backgroundColor: AppColors.tetrisgreen,
                                radius: 10,
                                child: Icon(Icons.call, size: 13, color: AppColors.whiteColor),
                              ),
                              const SizedBox(width: 10),
                              Text('invite_now'.tr(),
                                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Share.share('Check out this amazing app: https://example.com');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF30294F),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('share_code'.tr(),
                                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 11, color: AppColors.whiteColor),
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.share, size: 18, color: AppColors.whiteColor),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


