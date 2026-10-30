/// Public document URLs; empty values keep the explicit preparation screens.
class LegalConfiguration {
  const LegalConfiguration({
    this.privacyPolicyUrl = '',
    this.termsOfUseUrl = '',
  });

  final String privacyPolicyUrl;
  final String termsOfUseUrl;
}
