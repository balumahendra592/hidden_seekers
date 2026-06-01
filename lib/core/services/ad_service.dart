import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdService {
  // Test ad unit IDs — replace with real IDs before release
  static const String _bannerAdUnitId =
      'ca-app-pub-3940256099942544/6300978111';
  static const String _interstitialAdUnitId =
      'ca-app-pub-3940256099942544/1033173712';
  static const String _rewardedAdUnitId =
      'ca-app-pub-3940256099942544/5224354917';

  BannerAd? _bannerAd;
  InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;

  static Future<void> initialize() async {
    try {
      await MobileAds.instance.initialize();
    } catch (_) {
      // AdMob init failure must never crash the app
    }
  }

  BannerAd loadBanner() {
    _bannerAd = BannerAd(
      adUnitId: _bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdFailedToLoad: (ad, error) => ad.dispose(),
      ),
    )..load();
    return _bannerAd!;
  }

  void disposeBanner() {
    _bannerAd?.dispose();
    _bannerAd = null;
  }

  void loadInterstitial() {
    InterstitialAd.load(
      adUnitId: _interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (_) {},
      ),
    );
  }

  void showInterstitial() {
    _interstitialAd?.show();
    _interstitialAd = null;
    loadInterstitial();
  }

  void loadRewarded() {
    RewardedAd.load(
      adUnitId: _rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
        },
        onAdFailedToLoad: (_) {},
      ),
    );
  }

  void showRewarded({required Function(RewardItem) onRewarded}) {
    _rewardedAd?.show(
      onUserEarnedReward: (_, reward) => onRewarded(reward),
    );
    _rewardedAd = null;
    loadRewarded();
  }

  bool get isInterstitialReady => _interstitialAd != null;
  bool get isRewardedReady => _rewardedAd != null;
}
