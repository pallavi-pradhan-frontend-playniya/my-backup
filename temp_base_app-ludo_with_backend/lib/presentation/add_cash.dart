
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:playniya_app/presentation/payment_page.dart';
import 'package:playniya_app/shared/widgets/common_button.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/theme/app_colors.dart';
import '../core/features/auth/presentation/cubit/add_cash_cubit.dart';
import '../routes/route_names.dart';

class AddCashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddCashCubit()..load(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.buttonColor,
          leading: BackButton(color: AppColors.whiteColor),
          title: BlocBuilder<AddCashCubit, AddCashState>(
            builder: (context, state) {
              return state.isLoading
                  ? shimmerText(width: 120, height: 22)
                  : Text(
                'add_cash'.tr(),
                style: TextStyle(
                  color: AppColors.whiteColor,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              );
            },
          ),
        ),
        body: SafeArea(
          child: BlocBuilder<AddCashCubit, AddCashState>(
            builder: (context, state) {
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.buttonColor, AppColors.background],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),
                    Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 40),
                          child: state.isLoading
                              ? shimmerBox(height: 54)
                              : Center(child: textField()),
                        ),
                        state.isLoading
                            ? shimmerButton('add_cash'.tr())
                            : CommonButtons(
                          text: 'add_cash'.tr(),
                          onPressed: () {},
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    sectionTitle('offers_and_more', state.isLoading),
                    const SizedBox(height: 10),
                    state.isLoading ? shimmerBox() : offerCard(state.isLoading),
                    const SizedBox(height: 20),
                    sectionTitle('payment_offers', state.isLoading),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.topRight,
                      child: state.isLoading
                          ? shimmerText(width: 60, height: 16)
                          : Text(
                        'see_all'.tr(),
                        style: TextStyle(color: Colors.white38),
                      ),
                    ),
                    const SizedBox(height: 5),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(
                          5,
                              (i) => Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Container(
                              width: 222,
                              height: 54,
                              decoration: BoxDecoration(
                                color: Color(0xFF54A0A6),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.white30),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    state.isLoading
                        ? shimmerButton('add_5000'.tr())
                        : Center(
                      child: CommonButtons(
                        text: 'add_5000'.tr(),
                        onPressed: () {
                          Navigator.pushNamed(
                              context, RouteNames.PaymentOptionsScreen);
                        },
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

Widget shimmerText({double width = 100, double height = 16}) => Shimmer.fromColors(
  baseColor: Colors.grey.shade700,
  highlightColor: Colors.grey.shade500,
  child: Container(
    width: width,
    height: height,
    color: Colors.grey,
  ),
);

Widget shimmerBox({double height = 100}) => Shimmer.fromColors(
  baseColor: Colors.grey.shade700,
  highlightColor: Colors.grey.shade500,
  child: Container(
    height: height,
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.grey,
      borderRadius: BorderRadius.circular(10),
    ),
  ),
);

Widget shimmerButton(String text) => Shimmer.fromColors(
  baseColor: Colors.grey.shade700,
  highlightColor: Colors.grey.shade500,
  child: CommonButtons(
    text: text,
    onPressed: () {},
    borderRadius: BorderRadius.circular(10),
  ),
);

Widget textField() => Container(
  //width: MediaQuery.of(context).size.width / 1.8,
  padding: const EdgeInsets.symmetric(horizontal: 12),
  decoration: BoxDecoration(
    color: AppColors.background,
    borderRadius: BorderRadius.circular(10),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 20),
      TextField(
        style: TextStyle(color: AppColors.whiteColor),
        decoration: InputDecoration(
          hintText: 'enter_amount'.tr(),
          hintStyle: TextStyle(color: Colors.white38),
          border: InputBorder.none,
          isDense: true,
          contentPadding: EdgeInsets.zero,
        ),
      ),
      const SizedBox(
        width: 150,
        child: Divider(color: Colors.white38, height: 1),
      ),
      const SizedBox(height: 10),
    ],
  ),
);

Widget offerCard(bool isLoading) => Stack(
  children: [
    Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFF1C1B2F),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                transform: GradientRotation(53 * 3.1416 / 180),
                colors: [
                  Color.fromRGBO(39, 25, 38, 0.83),
                  Color.fromRGBO(150, 65, 65, 0.78),
                ],
                stops: [0.1384, 1.2484],
              ),
            ),
            child: Center(
              child: isLoading
                  ? shimmerText(width: 40, height: 30)
                  : Text(
                '15%\n OFF',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.whiteColor),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    isLoading
                        ? shimmerText(width: 100)
                        : Text(
                      'offer_ends'.tr(),
                      style: TextStyle(color: AppColors.whiteColor),
                    ),
                    if (!isLoading)
                      Icon(Icons.hourglass_empty, color: AppColors.whiteColor),
                  ],
                ),
                const SizedBox(height: 5),
                isLoading
                    ? shimmerText(width: 140, height: 12)
                    : Text(
                  'grab_offer'.tr(),
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 10),
                isLoading
                    ? shimmerText(width: 80, height: 10)
                    : Text(
                  'read_tnc'.tr(),
                  style: TextStyle(color: Colors.white54, fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    Positioned(
      bottom: -10,
      right: 18,
      child: isLoading
          ? shimmerText(width: 30, height: 40)
          : Text(
        '%',
        style: TextStyle(color: Color(0xFF343131), fontSize: 90),
      ),
    ),
  ],
);

Widget sectionTitle(String text, bool isLoading) => Row(
  children: [
    CircleAvatar(
      radius: 20,
      backgroundColor: AppColors.updatecontainer,
      child: isLoading
          ? shimmerText(width: 20, height: 20)
          : Text(
        '%',
        style: TextStyle(
          color: AppColors.whiteColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    const SizedBox(width: 10),
    isLoading
        ? shimmerText(width: 150, height: 25)
        : Text(
      text.tr(),
      style: TextStyle(
        color: AppColors.whiteColor,
        fontSize: 22,
        fontWeight: FontWeight.w700,
      ),
    ),
  ],
);
