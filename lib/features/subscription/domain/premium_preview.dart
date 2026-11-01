enum PremiumPreviewMode { actual, free, premium }

abstract interface class PremiumPreviewController {
  PremiumPreviewMode get mode;

  void setMode(PremiumPreviewMode mode);
}
