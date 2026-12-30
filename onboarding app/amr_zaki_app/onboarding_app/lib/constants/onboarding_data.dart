import '../models/onboarding_model.dart';
import '../resources/app_images.dart';

class OnboardingData 
{
  OnboardingData._();

  static const List<OnboardingModel> pages = [
    OnboardingModel(
      pageNumber: '01',
      title: 'CURATED PIECES',
      description: 'Limited-run architectural garments sourced directly from independent studios.',
      imagePath: AppImages.onboarding1,
    ),
    OnboardingModel(
      pageNumber: '02',
      title: 'PURE SILHOUETTE',
      description: 'Heavyweight wool, crisp poplin, and sharp tailoring built for daily rotation.',
      imagePath: AppImages.onboarding2,
    ),
    OnboardingModel(
      pageNumber: '03',
      title: 'DROP READY',
      description: 'Direct access to weekly boutique releases with zero clutter and fast dispatch.',
      imagePath: AppImages.onboarding3,
    ),
  ];
}
