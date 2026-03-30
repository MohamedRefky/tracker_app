class OnboardingModel {
  final String image;
  final String title;
  final String description;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
  });
  static List<OnboardingModel> onboardingList = [
    OnboardingModel(
      image: 'assets/images/onboarding1.png',
      title: 'Set Your Goals',
      description:
          'Define your monthly savings goal and track your progress with smart alerts and badgets limits .',
    ),

    OnboardingModel(
      image: 'assets/images/oboarding2.png',
      title: 'Smart & Detailed Reports',
      description:
          'Get clear insights on where your money goes through interactive charts.',
    ),
    OnboardingModel(
      image: 'assets/images/onboarding3.png',
      title: 'Start Your Financial Journey Now',
      description: 'Join thousands of users who manage their money wisely.',
    ),
  ];
}
