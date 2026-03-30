import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tracker_app/features/presentation/controller/onboarding/onboarding_cubit.dart';
import 'package:tracker_app/features/presentation/screens/expenses_page.dart';
import 'package:tracker_app/features/presentation/widget/model/onboarding_model.dart';

class OnboardingSceen extends StatelessWidget {
  const OnboardingSceen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingCubit(),
      child: Builder(
        builder: (context) {
          {
            return Builder(
              builder: (context) {
                final state = context.read<OnboardingCubit>();
                return Scaffold(
                  backgroundColor: Color(0xFF0F172A),
                  body: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 30),
                    child: Column(
                      children: [
                        Expanded(
                          child: PageView.builder(
                            controller: state.pageController,
                            onPageChanged: state.onPageChanged,
                            itemCount: OnboardingModel.onboardingList.length,
                            itemBuilder: (BuildContext context, int index) {
                              final OnboardingModel model =
                                  OnboardingModel.onboardingList[index];
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 350,
                                    child: Image.asset(
                                      model.image,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  SizedBox(height: 24),
                                  Text(
                                    model.title,
                                      textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xffFFFFFF),
                                    ),
                                  ),
                                  SizedBox(height: 12),
                                  Text(
                                    model.description,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xff94A3B8),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        BlocBuilder<OnboardingCubit, OnboardingState>(
                          builder: (BuildContext context, state) {
                            return SmoothPageIndicator(
                              controller: context
                                  .read<OnboardingCubit>()
                                  .pageController,
                              count: OnboardingModel.onboardingList.length,
                              effect: SwapEffect(
                                dotColor: Color(0xFF1E293B),
                                activeDotColor: Color(0xFF2D6A4F),
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 100),
                        BlocBuilder<OnboardingCubit, OnboardingState>(
                          builder: (BuildContext context, state) {
                            return SizedBox(
                              width: 300,
                              height: 50,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF2D6A4F),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () {
                                  if (!state.isLastPage) {
                                    context.read<OnboardingCubit>().nextPage();
                                    Duration(milliseconds: 300);
                                    Curves.easeInOut;
                                  } else {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ExpensesPage(),
                                      ),
                                    );
                                  }
                                },
                                child: Text(
                                  state.isLastPage ? 'Get Started' : 'Next',
                                  style: TextStyle(
                                    color: Color(0xFFE6FFEE),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
