/// Public document URLs; empty overrides use the published Senfy documents.
class LegalConfiguration {
  const LegalConfiguration({
    this._privacyPolicyUrl = defaultPrivacyPolicyUrl,
    this._termsOfUseUrl = defaultTermsOfUseUrl,
  });

  static const defaultPrivacyPolicyUrl =
      'https://sites.google.com/view/senfy/privacy-policy';
  static const defaultTermsOfUseUrl =
      'https://sites.google.com/view/senfy/terms-conditions';

  final String _privacyPolicyUrl;
  final String _termsOfUseUrl;

  String get privacyPolicyUrl => _privacyPolicyUrl.trim().isEmpty
      ? defaultPrivacyPolicyUrl
      : _privacyPolicyUrl.trim();

  String get termsOfUseUrl => _termsOfUseUrl.trim().isEmpty
      ? defaultTermsOfUseUrl
      : _termsOfUseUrl.trim();
}
