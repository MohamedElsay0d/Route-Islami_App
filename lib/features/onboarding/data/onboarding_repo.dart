import 'package:islami_app/core/constants/app_assets.dart';
import 'package:islami_app/features/onboarding/models/onboarding_page_model.dart';

abstract final class OnboardingRepo {
  static const List<OnboardingPageModel> pages = [
    OnboardingPageModel(
      image: AppAssets.onBoarding1,
      title: 'أهلًا بك في سكينة',
      subtitle: 'رفيقك اليومي للقرآن والحديث ومواقيت الصلاة.',
    ),
    OnboardingPageModel(
      image: AppAssets.onBoarding2,
      title: 'أهلًا بك بيننا',
      subtitle: 'سعداء جدًا بانضمامك إلينا.',
    ),
    OnboardingPageModel(
      image: AppAssets.onBoarding3,
      title: 'اقرأ القرآن',
      subtitle: 'اقرأ، وربك الأكرم.',
    ),
    OnboardingPageModel(
      image: AppAssets.onBoarding4,
      title: 'السبحة',
      subtitle: 'سبح اسم ربك الأعلى.',
    ),
    OnboardingPageModel(
      image: AppAssets.onBoarding5,
      title: 'إذاعة القرآن الكريم',
      subtitle: 'استمع لإذاعة القرآن الكريم مجانًا في أي وقت.',
    ),
  ];
}
