import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

void registerAppFontLicenses() {
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/fonts/Inter-OFL.txt');
    yield LicenseEntryWithLineBreaks(const <String>['Inter'], license);
  });
}
