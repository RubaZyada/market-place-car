import '../../../../core/utils/app_assets.dart';

class OnBordingModel {
  final String imagePath;
  final String title;
  final String subTitle;

  const OnBordingModel({
    required this.imagePath,
    required this.title,
    required this.subTitle,
  });
}

const List<OnBordingModel> onBordingData = [
  OnBordingModel(
    imagePath: Assets.assetsImagesOnbording1,
    title: 'Welcome to CarAds App',
    subTitle:
        "CarAds is your ultimate destination for car showrooms and rental offices advertising. Whether you're a car showroom owner or looking to rent a vehicle, our platform has got you covered!",
  ),
  OnBordingModel(
    imagePath: Assets.assetsImagesOnbording2,
    title: 'Effortless Ads Management',
    subTitle:
        'Are you a car showroom or rental office owner? Create your special account now! Easily manage and promote your ads within a few taps. Reach a broader audience, receive inquiries with CarAds',
  ),
  OnBordingModel(
    imagePath: Assets.assetsImagesOnbording3,
    title: 'Explore Your Options',
    subTitle:
        'Discover a wide range of car advertisements tailored to your preferences. Browse through various car models, rental offers, and exclusive deals from local showrooms. With CarAds',
  ),
];