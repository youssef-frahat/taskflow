/// Abstract ad service prepared for Google AdMob integration (Phase 4).
abstract class AdService {
  Future<void> initialize();
  Future<void> loadBannerAd();
  Future<void> loadInterstitialAd();
  Future<void> showInterstitialAd();
  void dispose();
}

/// Stub implementation until AdMob SDK is integrated.
class AdServiceStub implements AdService {
  @override
  Future<void> initialize() async {}

  @override
  Future<void> loadBannerAd() async {}

  @override
  Future<void> loadInterstitialAd() async {}

  @override
  Future<void> showInterstitialAd() async {}

  @override
  void dispose() {}
}
