// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get developmentAccessIsActive => 'เปิดสิทธิ์สำหรับการพัฒนาแล้ว';

  @override
  String get moreInsightIntoYourEveryday => 'ควบคุมได้มากขึ้น · ไม่มีโฆษณา';

  @override
  String get preferences => 'การตั้งค่าส่วนตัว';

  @override
  String get language => 'ภาษา';

  @override
  String get appearance => 'รูปแบบหน้าจอ';

  @override
  String get light => 'สว่าง';

  @override
  String get dark => 'มืด';

  @override
  String get system => 'ตามระบบ';

  @override
  String get currency => 'สกุลเงิน';

  @override
  String get categories => 'หมวดหมู่';

  @override
  String get personalizeYourTracker => 'ปรับสมุดรายรับรายจ่ายให้เป็นคุณ';

  @override
  String get yourData => 'ข้อมูลของคุณ';

  @override
  String get backupCopyLabel => 'สำรองข้อมูล';

  @override
  String get backupRestoreLabel => 'กู้คืน';

  @override
  String get backupStorageWarning => 'ย้ายไฟล์สำรองไปที่อื่นก่อนลบแอป';

  @override
  String get backupStorageHelpTitle => 'ไฟล์สำรองอยู่ที่ไหน?';

  @override
  String get backupStorageIosTitle => 'บน iOS';

  @override
  String get backupStorageIphoneLocation => 'ไฟล์ → ใน iPhone ของฉัน → Senfy';

  @override
  String get backupStorageAndroidTitle => 'บน Android';

  @override
  String get backupStorageAndroidLocation =>
      'เลือกโฟลเดอร์เมื่อบันทึกไฟล์สำรอง';

  @override
  String get backupStorageRemovalTitle => 'เก็บไฟล์สำรองให้ปลอดภัย';

  @override
  String get backupStorageRemovalHint =>
      'บน iPhone การลบ Senfy จะลบไฟล์สำรองในโฟลเดอร์แอปด้วย\n\nก่อนลบแอป ให้เปิดไฟล์แล้วย้ายไฟล์สำรองไปยัง iCloud Drive หรือโฟลเดอร์นอก Senfy';

  @override
  String settingsAppVersion(String version) {
    return 'เวอร์ชัน $version';
  }

  @override
  String get saveBackup => 'บันทึกสำเนา';

  @override
  String get keepACopyOutsideTheDatabase => 'เก็บสำเนาไว้นอกฐานข้อมูล';

  @override
  String get restoreBackup => 'กู้คืนข้อมูล';

  @override
  String get replaceDataFromASenfyFile => 'แทนที่ข้อมูลจากไฟล์ Senfy';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'บน iPhone ไฟล์สำรองอยู่ใน ไฟล์ → ใน iPhone ของฉัน → Senfy โปรดย้ายไปที่อื่นก่อนลบแอป ส่วน Android ให้เลือกที่จัดเก็บตอนบันทึก';

  @override
  String get subscription => 'การสมัครสมาชิก';

  @override
  String get demoModeNoCharges => 'โหมดสาธิต · ไม่มีการเรียกเก็บเงิน';

  @override
  String get restorePurchases => 'กู้คืนการซื้อ';

  @override
  String get availableAfterStoreSetup => 'ใช้งานได้หลังตั้งค่าร้านค้า';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'โหมดสาธิต: ยังไม่ได้เชื่อมต่อการซื้อจริง';

  @override
  String get manageSubscription => 'จัดการการสมัครสมาชิก';

  @override
  String get noActiveStoreSubscription =>
      'ไม่มีการสมัครสมาชิกที่ใช้งานอยู่ผ่านร้านค้า';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'ไม่มีการสมัครสมาชิกผ่านร้านค้าให้จัดการในโหมดสาธิต';

  @override
  String get developmentTools => 'เครื่องมือพัฒนา';

  @override
  String get testPremiumAccess => 'ทดสอบสิทธิ์ Premium';

  @override
  String get developmentAccessNotice =>
      'แสดงเฉพาะในสภาพแวดล้อม DEV ไม่จำลองการซื้อจริงและไม่รวมอยู่ในไฟล์สำรอง';

  @override
  String get free => 'ฟรี';

  @override
  String get premiumActive => 'Premium ใช้งานอยู่';

  @override
  String get premiumExpired => 'Premium หมดอายุ';

  @override
  String get madeForAMoreMindfulEverydayV1 => 'เพื่อใช้จ่ายอย่างใส่ใจในทุกวัน';

  @override
  String get backupSaved => 'บันทึกไฟล์สำรองแล้ว';

  @override
  String get savingCancelled => 'ยกเลิกการบันทึกแล้ว';

  @override
  String get replaceYourData => 'แทนที่ข้อมูลของคุณหรือไม่?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'รายการ หมวดหมู่ งบประมาณ และการตั้งค่าทั้งหมดจะถูกแทนที่';

  @override
  String get backupRestoreSaveHint =>
      'บันทึกสำเนาข้อมูลปัจจุบันเพื่อกู้คืนได้ในภายหลัง';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get replaceWithoutSaving => 'แทนที่โดยไม่บันทึก';

  @override
  String get saveAndRestore => 'บันทึกแล้วกู้คืน';

  @override
  String get backupRestored => 'กู้คืนไฟล์สำรองแล้ว';

  @override
  String get newCategory => 'หมวดหมู่ใหม่';

  @override
  String get expenses => 'รายจ่าย';

  @override
  String get income => 'รายรับ';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'รุ่นฟรีมีหมวดหมู่ที่กำหนดเองซึ่งใช้งานอยู่ได้ 3 หมวด หมวดที่เก็บถาวรยังคงอยู่ในรายงาน';

  @override
  String get archived => 'เก็บถาวรแล้ว';

  @override
  String get builtIn => 'มีให้ในแอป';

  @override
  String get custom => 'กำหนดเอง';

  @override
  String get restoreCategory => 'กู้คืนหมวดหมู่';

  @override
  String get archiveCategory => 'เก็บหมวดหมู่ถาวร';

  @override
  String get editCategory => 'แก้ไขหมวดหมู่';

  @override
  String get name => 'ชื่อ';

  @override
  String get expense => 'รายจ่าย';

  @override
  String get icon => 'ไอคอน';

  @override
  String get color => 'สี';

  @override
  String get color2 => 'สี';

  @override
  String get enterACategoryName => 'ป้อนชื่อหมวดหมู่';

  @override
  String get saveCategory => 'บันทึกหมวดหมู่';

  @override
  String get changeCurrency => 'เปลี่ยนสกุลเงิน';

  @override
  String get oneCurrencyAClearPicture => 'สกุลเดียว เห็นภาพชัดเจน';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'รายการและงบประมาณทั้งหมดจะใช้อัตราเดียวที่คุณระบุ ไม่ใช่อัตราย้อนหลังตามวันที่';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'เลือกสกุลเงินสำหรับรายการและรายงาน';

  @override
  String get newCurrency => 'สกุลเงินใหม่';

  @override
  String get exchangeRate => 'อัตราแลกเปลี่ยน';

  @override
  String get previewConversion => 'ดูตัวอย่างการแปลง';

  @override
  String get saveCurrency => 'บันทึกสกุลเงิน';

  @override
  String get beforeAfter => 'ก่อน → หลัง';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'รายการ: $value1 · งบประมาณ: $value2';
  }

  @override
  String get budget => 'งบประมาณ';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'แต่ละจำนวนจะปัดเศษตามหน่วยย่อยของสกุลใหม่ ต้องสำรองข้อมูลก่อนแปลง';

  @override
  String get saveBackupConvert => 'สำรองข้อมูลแล้วแปลง';

  @override
  String get convertAllYourData => 'แปลงข้อมูลทั้งหมดหรือไม่?';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'รายการและงบประมาณจะเปลี่ยนไป หากต้องการย้อนกลับให้กู้คืนไฟล์สำรอง ต้องบันทึกไฟล์สำรองก่อน';

  @override
  String get currencyConvertedBackupSaved =>
      'แปลงสกุลเงินและบันทึกไฟล์สำรองแล้ว';

  @override
  String get backupCancelledNothingWasChanged =>
      'ยกเลิกการสำรองข้อมูล ไม่มีสิ่งใดเปลี่ยนแปลง';

  @override
  String get premiumCategoriesShortTitle => 'หมวดหมู่ไม่จำกัด';

  @override
  String get analyticsPremiumTitle => 'ควบคุม';

  @override
  String get analyticsPremiumTitleAccent => 'การเงินได้ดียิ่งขึ้น';

  @override
  String get analyticsPremiumDescription =>
      'Premium ปลดล็อกรายงานละเอียดและแผนรายจ่ายรายเดือน:';

  @override
  String get analyticsComparisonTitle => 'เปรียบเทียบช่วงเวลา';

  @override
  String get analyticsComparisonDescription =>
      'ดูการเปลี่ยนแปลงรายรับและรายจ่ายตามเดือน ปี และหมวดหมู่';

  @override
  String get analyticsTrendsTitle => 'แนวโน้มรายปี';

  @override
  String get analyticsTrendsDescription => 'ดูเดือนที่ใช้จ่ายสูงสุดในกราฟเดียว';

  @override
  String get savedBudgets => 'งบประมาณที่บันทึกไว้';

  @override
  String get savedBudgetsReadOnly =>
      'งบประมาณยังอยู่ การสร้างและแก้ไขต้องใช้ Premium';

  @override
  String get thisPeriodIsStillInProgress => 'ช่วงเวลานี้ยังไม่สิ้นสุด';

  @override
  String get aBiggerPicture => 'เห็นภาพกว้างขึ้น';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'เปรียบเทียบเดือนและปี ดูความเปลี่ยนแปลงตามหมวดหมู่และแนวโน้มรายปี';

  @override
  String get yearAtAGlance => 'ภาพรวมทั้งปี';

  @override
  String get categoryBudgets => 'งบประมาณตามหมวดหมู่';

  @override
  String get addBudgetShort => 'เพิ่ม';

  @override
  String get addBudget => 'เพิ่มงบประมาณ';

  @override
  String get previousMonth => 'เดือนก่อน';

  @override
  String get nextMonth => 'เดือนถัดไป';

  @override
  String get spendWithAPlan => 'ใช้จ่ายตามแผน';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'ตั้งวงเงินรายเดือนตามหมวดหมู่ และดูยอดคงเหลือก่อนซื้อครั้งถัดไป';

  @override
  String get aPlanStartsHere => 'เริ่มวางแผนที่นี่';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'เลือกหมวดหมู่และวงเงินรายจ่ายต่อเดือน';

  @override
  String get createBudget => 'สร้างงบประมาณ';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'คัดลอกเดือนก่อนแล้ว โดยคงวงเงินเดิมไว้';

  @override
  String get copyPreviousMonth => 'คัดลอกเดือนก่อน';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'ภาพตัวอย่าง · ปลดล็อกรายงานด้วย Premium';

  @override
  String get explorePremium => 'เปิด Premium';

  @override
  String get comparedWithThePreviousPeriod => 'เปรียบเทียบช่วงเวลา';

  @override
  String get byCategory => 'ตามหมวดหมู่';

  @override
  String get analyticsNoPreviousExpenses => 'ไม่มีรายจ่ายในช่วงเวลาก่อนหน้า';

  @override
  String get analyticsNoPreviousIncome => 'ไม่มีรายรับในช่วงเวลาก่อนหน้า';

  @override
  String analyticsAmountIncreased(String amount) {
    return 'เพิ่มขึ้น $amount';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return 'ลดลง $amount';
  }

  @override
  String get analyticsAmountUnchanged => 'ไม่เปลี่ยนแปลง';

  @override
  String get noPreviousAmount => 'ไม่มียอดก่อนหน้า';

  @override
  String overBudgetBy(String value1) {
    return 'เกินงบ $value1';
  }

  @override
  String left(String value1) {
    return 'เหลือ $value1';
  }

  @override
  String get monthlyBudget => 'งบประมาณรายเดือน';

  @override
  String get category => 'หมวดหมู่';

  @override
  String get spendingLimit => 'วงเงินรายจ่าย';

  @override
  String get saveBudget => 'บันทึกงบประมาณ';

  @override
  String get budgetActions => 'การจัดการงบประมาณ';

  @override
  String get deleteBudget => 'ลบงบประมาณ';

  @override
  String get overview => 'ภาพรวม';

  @override
  String get transactions => 'รายการ';

  @override
  String get insights => 'ข้อมูลเชิงลึก';

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get storedOnYourDevice => 'เก็บไว้บนอุปกรณ์ของคุณ';

  @override
  String get makeRoomForWhatMatters => 'เผื่อพื้นที่ให้สิ่งสำคัญ';

  @override
  String get everyLittleDetailInOnePlace => 'ทุกรายละเอียดในที่เดียว';

  @override
  String get understandYourMoneyALittleBetter => 'เข้าใจเงินของคุณมากขึ้น';

  @override
  String get yourMoneyYourPreferences => 'เงินของคุณ การตั้งค่าของคุณ';

  @override
  String get recentTransactions => 'รายการล่าสุด';

  @override
  String get seeAll => 'ดูทั้งหมด';

  @override
  String get aFreshStart => 'เริ่มต้นใหม่';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'เพิ่มรายจ่ายหรือรายรับแรกเพื่อดูภาพรวมการเงิน';

  @override
  String get addTransaction => 'เพิ่มรายการ';

  @override
  String get addExpense => 'เพิ่มรายจ่าย';

  @override
  String get history => 'ประวัติ';

  @override
  String get searchNotes => 'ค้นหาบันทึก';

  @override
  String get all => 'ทั้งหมด';

  @override
  String get allCategories => 'ทุกหมวดหมู่';

  @override
  String get applyFilters => 'ใช้';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เลือก $count หมวดหมู่',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'ล้างการเลือกหมวดหมู่';

  @override
  String get nothingHereYet => 'ยังไม่มีข้อมูล';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'ลองเปลี่ยนช่วงเวลาหรือตัวกรอง หรือเพิ่มรายการ';

  @override
  String get month => 'เดือน';

  @override
  String get year => 'ปี';

  @override
  String get previousPeriod => 'ช่วงเวลาก่อนหน้า';

  @override
  String get chooseAYear => 'เลือกปี';

  @override
  String get nextPeriod => 'ช่วงเวลาถัดไป';

  @override
  String get currentPeriod => 'ช่วงเวลาปัจจุบัน';

  @override
  String get remainingThisPeriod => 'คงเหลือในช่วงนี้';

  @override
  String get whereItAllGoes => 'เงินไปไหนบ้าง';

  @override
  String get totalSpent => 'รายจ่ายรวม';

  @override
  String categories2(String value1) {
    return '$value1 หมวดหมู่';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'รายจ่ายแรกจะทำให้กราฟนี้เริ่มแสดงข้อมูล';

  @override
  String get newTransaction => 'รายการใหม่';

  @override
  String get editTransaction => 'แก้ไขรายการ';

  @override
  String get amount => 'จำนวนเงิน';

  @override
  String get category2 => 'หมวดหมู่';

  @override
  String get date => 'วันที่';

  @override
  String get noteOptional => 'บันทึก (ไม่บังคับ)';

  @override
  String get saveTransaction => 'บันทึกรายการ';

  @override
  String get deleteTransaction => 'ลบรายการ';

  @override
  String get deleteAction => 'ลบ';

  @override
  String get deleteTransactionConfirmation =>
      'รายการจะถูกลบจากประวัติและคำนวณยอดรวมของช่วงเวลาใหม่';

  @override
  String get chooseACategory => 'เลือกหมวดหมู่';

  @override
  String get transactionDeleted => 'ลบรายการแล้ว';

  @override
  String get undo => 'เลิกทำ';

  @override
  String get close => 'ปิด';

  @override
  String get makeSpaceForEveryPartOfYour => 'เผื่อพื้นที่ให้ทุกส่วนของชีวิต';

  @override
  String get seeHowYourHabitsChangeOverTime => 'ดูนิสัยที่เปลี่ยนไปตามเวลา';

  @override
  String get giveEveryCategoryALittleDirection => 'กำหนดทิศทางให้แต่ละหมวดหมู่';

  @override
  String get moreClarityMorePossibilities => 'ชัดเจนขึ้น เป็นไปได้มากขึ้น';

  @override
  String get unlimitedCustomCategories => 'หมวดหมู่ที่กำหนดเองไม่จำกัด';

  @override
  String get periodComparisonsYearlyTrends =>
      'เปรียบเทียบช่วงเวลาและแนวโน้มรายปี';

  @override
  String get monthlyCategoryBudgets => 'งบรายเดือนตามหมวดหมู่';

  @override
  String get yearly => 'รายปี';

  @override
  String get monthly => 'รายเดือน';

  @override
  String get demo => 'สาธิต';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'โหมดสาธิต · ไม่มีการเรียกเก็บเงิน\nยังไม่เชื่อมต่อการซื้อผ่านร้านค้า ราคาจะแสดงหลังตั้งค่า';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'เป็นเพียงการสาธิต ไม่มีการชำระเงินหรือเปิดใช้งานสมาชิก';

  @override
  String get previewSubscription => 'ดูตัวอย่างการสมัครสมาชิก';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'โหมดสาธิต: ยังไม่ได้เชื่อมต่อการกู้คืนการซื้อผ่านร้านค้า';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'ไม่มีช่วงทดลองใช้ฟรี จะจัดการสมาชิกจริงได้เมื่อเชื่อมต่อการชำระเงินผ่านร้านค้า';

  @override
  String get yourCurrency => 'สกุลเงินของคุณ';

  @override
  String get letSGetStarted => 'เริ่มกันเลย';

  @override
  String get noRegistrationRequired => 'ไม่ต้องลงทะเบียน';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => 'ใช้งานฟรีต่อ';

  @override
  String get categoryRequired => 'เลือกหมวดหมู่';

  @override
  String get errorAmount => 'ป้อนจำนวนเงิน';

  @override
  String get errorPrecision => 'ใช้จำนวนตำแหน่งทศนิยมที่สกุลเงินนี้รองรับ';

  @override
  String get errorRate =>
      'ป้อนอัตราแลกเปลี่ยนที่มากกว่า 0 (ทศนิยมไม่เกิน 12 ตำแหน่ง)';

  @override
  String get errorBackup => 'ไฟล์สำรองเสียหายหรือเป็นรูปแบบที่ไม่รองรับ';

  @override
  String get errorStaleConversion =>
      'ข้อมูลเปลี่ยนแล้ว โปรดดูตัวอย่างการแปลงอีกครั้ง';

  @override
  String get errorConversion =>
      'ตรวจสอบข้อมูล จำนวนเงินหลังแปลงต้องมากกว่า 0 และอยู่ในช่วงที่รองรับ';

  @override
  String get errorBudgetExists => 'มีงบสำหรับหมวดหมู่นี้ในเดือนที่เลือกแล้ว';

  @override
  String get errorBudgetChanged =>
      'งบประมาณเปลี่ยนแล้ว โปรดเปิดใหม่และลองอีกครั้ง';

  @override
  String get errorGeneric =>
      'ทำรายการไม่สำเร็จ ข้อมูลที่บันทึกไว้ยังปลอดภัย โปรดลองอีกครั้ง';

  @override
  String get errorUndo =>
      'เลิกทำไม่ได้หลังเปลี่ยนสกุลเงิน หากจำเป็นให้กู้คืนไฟล์สำรอง';

  @override
  String get uiKit => 'ชุด UI';

  @override
  String get uiKitDescription => 'องค์ประกอบร่วมและค่าการออกแบบ';

  @override
  String get primaryAction => 'การทำงานหลัก';

  @override
  String get secondaryAction => 'การทำงานรอง';

  @override
  String get inputExample => 'ตัวอย่างการป้อน';

  @override
  String get loadingData => 'กำลังเปิดสมุดรายรับรายจ่าย…';

  @override
  String get noActiveCategories =>
      'กู้คืนหมวดหมู่ในส่วนการตั้งค่าเพื่อเพิ่มรายการ';

  @override
  String iconColor(int number) {
    return 'สี $number';
  }

  @override
  String get demoPurchaseResult =>
      'เป็นเพียงการสาธิต ไม่มีการชำระเงินหรือเปิดใช้งานสมาชิก';

  @override
  String get demoRestoreResult =>
      'โหมดสาธิต: ยังไม่ได้เชื่อมต่อการกู้คืนการซื้อผ่านร้านค้า';

  @override
  String get backupSavedResult => 'บันทึกไฟล์สำรองแล้ว';

  @override
  String get backupCancelledResult => 'ยกเลิกการบันทึกแล้ว';

  @override
  String get backupRestoredResult => 'กู้คืนไฟล์สำรองแล้ว';

  @override
  String get conversionSavedResult => 'แปลงสกุลเงินและบันทึกไฟล์สำรองแล้ว';

  @override
  String get conversionCancelledResult =>
      'ยกเลิกการสำรองข้อมูล ไม่มีสิ่งใดเปลี่ยนแปลง';

  @override
  String get copiedBudgetsTitle => 'คัดลอกงบประมาณแล้ว';

  @override
  String get copiedBudgetsDescription => 'คงวงเงินเดิมไว้แล้ว';

  @override
  String get copiedBudgetsResult => 'คัดลอกเดือนก่อนแล้ว โดยคงวงเงินเดิมไว้';

  @override
  String get categoryExpenseGroceries => 'อาหารสด';

  @override
  String get categoryExpenseCafe => 'คาเฟ่และร้านอาหาร';

  @override
  String get categoryExpenseTransport => 'การเดินทาง';

  @override
  String get categoryExpenseHome => 'บ้านและบิล';

  @override
  String get categoryExpenseShopping => 'ช้อปปิ้ง';

  @override
  String get categoryExpenseHealth => 'สุขภาพ';

  @override
  String get categoryExpenseFun => 'บันเทิง';

  @override
  String get categoryExpenseEducation => 'การศึกษา';

  @override
  String get categoryExpenseTravel => 'ท่องเที่ยว';

  @override
  String get categoryExpenseOther => 'อื่นๆ';

  @override
  String get categoryIncomeSalary => 'เงินเดือน';

  @override
  String get categoryIncomeFreelance => 'งานอิสระ';

  @override
  String get categoryIncomeGift => 'ของขวัญ';

  @override
  String get categoryIncomeInvestments => 'การลงทุน';

  @override
  String get categoryIncomeOther => 'รายรับอื่น';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count หมวดหมู่',
      zero: 'ไม่มีหมวดหมู่',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'ดำเนินการต่อ';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => 'เปิดข้อมูลไม่ได้';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'ฐานข้อมูลไม่ได้ถูกรีเซ็ต โปรดลองเปิดอีกครั้ง';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'งบประมาณ · $category';
  }

  @override
  String get searchCategories => 'ค้นหาหมวดหมู่';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'ล้างการค้นหา';

  @override
  String get noMatchingCategories => 'ไม่พบหมวดหมู่ที่ตรงกัน';

  @override
  String get tryAnotherCategoryQuery => 'ลองชื่ออื่นหรือล้างการค้นหา';

  @override
  String get resetFilters => 'รีเซ็ต';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการ',
      zero: 'ไม่มีรายการ',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'โหมดทดสอบ · ไม่เรียกเก็บเงินจริง';

  @override
  String get subscriptionUnknown => 'ไม่ทราบสถานะสมาชิก';

  @override
  String get subscriptionNetwork =>
      'เชื่อมต่อบริการสมาชิกไม่ได้ ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get subscriptionConfiguration =>
      'ยังไม่ได้ตั้งค่าการซื้อสำหรับแอปเวอร์ชันนี้';

  @override
  String get subscriptionUnavailable =>
      'ยังไม่สามารถแสดงแผนสมาชิก โปรดลองภายหลัง';

  @override
  String get subscriptionNotAllowed =>
      'ร้านค้าทำการซื้อไม่สำเร็จ ตรวจสอบบัญชีและการตั้งค่าชำระเงิน';

  @override
  String get subscriptionUnsupported =>
      'การสมัครสมาชิกใช้ได้ในแอป iOS และ Android';

  @override
  String get subscriptionBusy => 'กำลังดำเนินการเกี่ยวกับสมาชิกอยู่แล้ว';

  @override
  String get subscriptionError =>
      'ดำเนินการเกี่ยวกับสมาชิกไม่สำเร็จ โปรดลองอีกครั้ง';

  @override
  String get subscriptionPurchased => 'เปิดสิทธิ์ Premium แล้ว';

  @override
  String get subscriptionPurchaseThankYou =>
      'ขอบคุณที่สมัครสมาชิก!\nหากมีข้อคิดเห็นเกี่ยวกับแอปหรือแนวคิดเพื่อปรับปรุง สามารถติดต่อฝ่ายสนับสนุนได้เสมอ';

  @override
  String get subscriptionRestored => 'กู้คืนสิทธิ์ Premium แล้ว';

  @override
  String get subscriptionNothingToRestore => 'ไม่พบการซื้อ Premium ที่ยังมีผล';

  @override
  String get subscriptionPending =>
      'กำลังรออนุมัติการชำระเงิน Premium จะเปิดใช้หลังยืนยัน';

  @override
  String get subscriptionEntitlementMissing =>
      'ซื้อสำเร็จแต่ยังใช้ Premium ไม่ได้ โปรดลองกู้คืนการซื้อ';

  @override
  String get subscriptionRestoreDescription => 'กู้คืนสิทธิ์จากการซื้อก่อนหน้า';

  @override
  String subscriptionRenewsOn(String date) {
    return 'ต่ออายุวันที่ $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'ใช้งานได้ถึง $date';
  }

  @override
  String get weekly => 'รายสัปดาห์';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageCroatian => 'Hrvatski';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageGreek => 'Ελληνικά';

  @override
  String get languageItalian => 'Italiano';

  @override
  String get languageMalay => 'Bahasa Melayu';

  @override
  String get languageNorwegianBokmal => 'Norsk bokmål';

  @override
  String get languagePolish => 'Polski';

  @override
  String get languagePortuguese => 'Português';

  @override
  String get languageRussian => 'Русский';

  @override
  String get languageSimplifiedChinese => '简体中文';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageUkrainian => 'Українська';

  @override
  String get historyFiltersTitle => 'ตัวกรอง';

  @override
  String get currentLanguage => 'ภาษาปัจจุบัน';

  @override
  String get searchLanguages => 'ค้นหาภาษา';

  @override
  String get noMatchingLanguages => 'ไม่พบภาษา';

  @override
  String get tryAnotherLanguageQuery => 'ลองชื่อหรือรหัสภาษาอื่น';

  @override
  String get chooseAMonth => 'เลือกเดือน';

  @override
  String get pickerDone => 'เสร็จสิ้น';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'เลิกทำได้อีก $seconds วินาที';
  }

  @override
  String get currentMonth => 'เดือนนี้';

  @override
  String get currentYear => 'ปีนี้';

  @override
  String get returnToCurrentMonth => 'กลับไปเดือนนี้';

  @override
  String get returnToCurrentYear => 'กลับไปปีนี้';

  @override
  String get searchCurrencies => 'รหัสหรือสัญลักษณ์สกุลเงิน';

  @override
  String get noMatchingCurrencies => 'ไม่พบสกุลเงิน';

  @override
  String get tryAnotherCurrencyQuery => 'ลองรหัสหรือสัญลักษณ์สกุลเงินอื่น';

  @override
  String get premiumAdFreeTitle => 'ไม่มีโฆษณา';

  @override
  String get premiumAdFreeDescription => 'Premium นำโฆษณาออกจากทั้งแอป';

  @override
  String get addTransactionDiscoveryMessage =>
      'รายจ่ายหรือรายรับ? บันทึกได้ในไม่กี่ครั้งที่แตะ';

  @override
  String get onboardingQuickStartTitle => 'รายการแรกใน 3 ขั้นตอน';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'แตะ “$buttonLabel” ด้านล่าง';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'บนหน้าจอ “$overviewLabel” แตะ + ตรงกลางด้านล่าง';
  }

  @override
  String get onboardingSaveStep =>
      'ป้อนจำนวนเงิน เลือกหมวดหมู่ แล้วบันทึกรายการ';

  @override
  String get discoveryOverviewMessage => 'ดูยอดที่เหลือและเงินไปไหนบ้าง';

  @override
  String get discoveryHistoryMessage => 'ค้นหาและกรองทุกรายการได้ง่ายๆ';

  @override
  String get discoveryAnalyticsMessage =>
      'ติดตามรายจ่ายและวางงบประมาณด้วย Premium';

  @override
  String get discoverySettingsMessage => 'ปรับ Senfy ให้เป็นคุณและสำรองข้อมูล';

  @override
  String get discoveryNext => 'ถัดไป';

  @override
  String get discoveryBack => 'ย้อนกลับ';

  @override
  String get discoverySkip => 'ข้าม';

  @override
  String get discoveryDone => 'เสร็จสิ้น';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current จาก $total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count หมวดหมู่',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'คลังหมวดหมู่';

  @override
  String categoryArchiveCount(int count) {
    return 'เก็บถาวร ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'หมวดหมู่เหล่านี้จะซ่อนตอนเพิ่มรายการ แต่ยังอยู่ในประวัติและรายงาน';

  @override
  String get categoryArchiveEmpty => 'ยังไม่มีหมวดหมู่ที่เก็บถาวร';

  @override
  String get categoryArchiveEmptyDescription =>
      'หมวดหมู่ประเภทนี้จะปรากฏที่นี่หลังเก็บถาวร';

  @override
  String get categoryListEmptyDescription =>
      'ใช้ + เพื่อเพิ่มหมวดหมู่ หรือกู้คืนจากคลัง';

  @override
  String get categoryArchivedResult => 'เก็บหมวดหมู่ถาวรแล้ว';

  @override
  String get categoryRestoredResult => 'กู้คืนหมวดหมู่กลับเข้ารายการแล้ว';

  @override
  String get premiumUnlimitedCategoriesTitle => 'หมวดหมู่ที่กำหนดเองไม่จำกัด';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'สร้างหมวดหมู่รายจ่ายและรายรับได้ตามต้องการ';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'หมวดหมู่ที่กำหนดเองได้สูงสุด $limit หมวด',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'ใช้แล้ว: $used จาก $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'รุ่นพื้นฐาน: ใช้วงเงินหมวดหมู่ร่วมกันทั้งรายจ่ายและรายรับ ไม่นับหมวดหมู่ที่เก็บถาวร';

  @override
  String get expenseAdded => 'เพิ่มรายจ่ายแล้ว';

  @override
  String get incomeAdded => 'เพิ่มรายรับแล้ว';

  @override
  String get keepTransaction => 'เก็บไว้';

  @override
  String get categoryAdded => 'เพิ่มหมวดหมู่แล้ว';

  @override
  String get transactionUpdated => 'อัปเดตรายการแล้ว';

  @override
  String get transactionNoteLabel => 'บันทึก';

  @override
  String get optionalFieldHint => 'ไม่บังคับ';

  @override
  String get deleteAmountDigit => 'ลบอักขระสุดท้าย';

  @override
  String get clearAmount => 'กดค้างเพื่อล้างจำนวนเงิน';

  @override
  String transactionDateToday(String date) {
    return 'วันนี้ $date';
  }

  @override
  String get noAvailableCategories => 'ไม่มีหมวดหมู่ให้ใช้';

  @override
  String get manageCategoriesHint =>
      'เพิ่มหมวดหมู่หรือกู้คืนจากคลังในส่วนการตั้งค่า';

  @override
  String get saveNote => 'บันทึกข้อความ';

  @override
  String get welcomeHeadline => 'รู้ว่าเงินของคุณ\nไปไหนบ้าง';

  @override
  String get welcomeDescription => 'รายรับ รายจ่าย และยอดคงเหลือในที่เดียว';

  @override
  String get welcomePrivacy => 'บันทึกของคุณเก็บไว้บนอุปกรณ์';

  @override
  String get addTransactionNote => 'เพิ่มบันทึก';

  @override
  String get transactionActions => 'การจัดการรายการ';

  @override
  String get adsPrivacySubtitle => 'ความเป็นส่วนตัว';

  @override
  String get adsPrivacyTitle => 'การตั้งค่าโฆษณา';

  @override
  String get adsPrivacyUnavailable =>
      'เปิดการตั้งค่าโฆษณาไม่ได้ โปรดลองภายหลัง';

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get termsOfUse => 'ข้อกำหนดการใช้งาน';

  @override
  String get legalSectionTitle => 'ข้อมูลทางกฎหมาย';

  @override
  String get legalDocumentPendingTitle => 'กำลังจัดเตรียมเอกสาร';

  @override
  String get legalDocumentPendingBody =>
      'เอกสารสาธารณะจะอยู่ที่นี่ก่อนเปิดตัว ขณะนี้เป็นข้อความชั่วคราวสำหรับทดสอบหน้าจอ';

  @override
  String get subscriptionBillingDisclosure =>
      'สมาชิกจะต่ออายุอัตโนมัติจนกว่าจะยกเลิกในร้านค้า การลบแอปไม่ได้ยกเลิกสมาชิก';

  @override
  String get adsSectionTitle => 'โฆษณา';

  @override
  String get adsPrivacyNotRequired =>
      'ขณะนี้ Google ไม่กำหนดให้อุปกรณ์นี้แสดงแบบฟอร์มตัวเลือกความเป็นส่วนตัว';

  @override
  String get externalLinkUnavailable => 'เปิดลิงก์ไม่ได้ โปรดลองภายหลัง';

  @override
  String get currentSubscriptionPlan => 'แผนปัจจุบัน';

  @override
  String get upgradeToPremium => 'อัปเกรดเป็น Premium';

  @override
  String get contactSupport => 'ติดต่อฝ่ายสนับสนุน';

  @override
  String get cancelSubscription => 'ยกเลิกการสมัครสมาชิก';

  @override
  String get aboutApp => 'เกี่ยวกับแอป';

  @override
  String get additionalSettings => 'เพิ่มเติม';

  @override
  String get supportMessageIntro => 'บอกเราว่าเกิดอะไรขึ้นหรือควรปรับปรุงอะไร';

  @override
  String get supportMessageHint => 'ข้อความของคุณ';

  @override
  String get supportReplyHint => 'เราจะใช้อีเมลนี้ตอบกลับข้อความ';

  @override
  String get supportMessageSend => 'ส่งข้อความ';

  @override
  String get supportMessageSending => 'กำลังส่ง…';

  @override
  String get supportMessageAccepted => 'ส่งข้อความแล้ว';

  @override
  String get supportMessageInvalid => 'ป้อนข้อความไม่เกิน 2000 อักขระ';

  @override
  String get supportConnectionFailed => 'เชื่อมต่อไม่ได้';

  @override
  String get supportConnectionHint => 'ตรวจสอบการเชื่อมต่ออินเทอร์เน็ต';

  @override
  String get supportConnectionRetry => 'ลองอีกครั้ง';

  @override
  String get supportConnectionChecking => 'กำลังเชื่อมต่อ…';

  @override
  String get supportMessageNetwork =>
      'ยืนยันการส่งไม่ได้ ข้อความยังอยู่ โปรดลองอีกครั้ง';

  @override
  String get supportMessageRateLimited =>
      'คำขอมากเกินไป โปรดลองอีกครั้งในภายหลัง';

  @override
  String get supportMessageUnavailable =>
      'ฝ่ายสนับสนุนยังไม่พร้อมใช้งาน ข้อความยังอยู่ โปรดลองภายหลัง';

  @override
  String get supportEmailLabel => 'อีเมลสำหรับตอบกลับ';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'ป้อนอีเมลที่ถูกต้อง';

  @override
  String get supportCooldownHint => 'ส่งข้อความได้หนึ่งครั้งทุก 10 นาที';

  @override
  String supportCooldownUntil(String time) {
    return 'ส่งข้อความถัดไปได้เวลา $time';
  }

  @override
  String get languageJapanese => '日本語';

  @override
  String get languageKorean => '한국어';

  @override
  String get languageTraditionalChinese => '繁體中文';

  @override
  String get languageDutch => 'Nederlands';

  @override
  String get languageSwedish => 'Svenska';

  @override
  String get languageDanish => 'Dansk';

  @override
  String get languageCzech => 'Čeština';

  @override
  String get languageRomanian => 'Română';

  @override
  String get languageIndonesian => 'Bahasa Indonesia';

  @override
  String get languageVietnamese => 'Tiếng Việt';

  @override
  String get languageThai => 'ไทย';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageHebrew => 'עברית';

  @override
  String get languageHungarian => 'Magyar';

  @override
  String get languageFinnish => 'Suomi';

  @override
  String get languageSlovak => 'Slovenčina';

  @override
  String get languageSlovenian => 'Slovenščina';

  @override
  String get reviewAccessCode => 'รหัสเข้าใช้งาน';

  @override
  String get reviewAccessActivate => 'เปิดใช้งาน';

  @override
  String get reviewAccessCheck => 'ตรวจสอบสิทธิ์';

  @override
  String get reviewAccessDisconnect => 'ปิดสิทธิ์สาธิต';

  @override
  String get reviewAccessMissing =>
      'ยังไม่ได้รับสิทธิ์ Premium — โปรดตรวจสอบอีกครั้งภายหลัง';

  @override
  String get reviewAccessGranted => 'เปิดสิทธิ์ Premium แล้ว';

  @override
  String get reviewAccessDisconnected => 'ปิดสิทธิ์แล้ว';

  @override
  String get reviewAccessInvalidCode => 'กรุณากรอกรหัสเข้าใช้งานที่ถูกต้อง';

  @override
  String get reviewAccessUnavailable =>
      'รหัสเข้าใช้งานยังไม่พร้อมใช้งานในขณะนี้';

  @override
  String get reviewAccessAlreadyPremium =>
      'Premium เปิดใช้งานอยู่แล้ว — ไม่ต้องใช้รหัสเข้าใช้งาน';

  @override
  String get companionHome => 'บ้าน';

  @override
  String get companionIntroTitle => 'เพื่อนตัวน้อยช่วยดูแลการเงิน';

  @override
  String get companionIntroDescription =>
      'บันทึกเงิน สร้างนิสัยที่ดี และจัดบ้านแสนอบอุ่นให้เพื่อนของคุณ';

  @override
  String get companionProfile => 'ทำความรู้จักเพื่อน';

  @override
  String get companionNameHint => 'ตั้งชื่อยาว 1–24 ตัวอักษร';

  @override
  String get companionPet => 'ลูบหัวเพื่อน';

  @override
  String get companionRoom => 'ห้องของคุณ';

  @override
  String get companionDecorate => 'ตกแต่ง';

  @override
  String get companionPlan => 'แผนรายจ่ายประจำเดือน';

  @override
  String get companionPlanDescription => 'ตั้งวงเงินรายจ่ายรวมสำหรับเดือนนี้';

  @override
  String get companionRemaining => 'เหลือตามแผน';

  @override
  String get companionBudgetBasis =>
      'รายจ่ายที่บันทึกถึงวันนี้ · หากคาดการณ์เกิน 110% ของวงเงิน แสดงว่าใช้จ่ายเร็วขึ้น';

  @override
  String get companionTasks => 'ภารกิจ';

  @override
  String get companionDaily => 'ทบทวนวันนี้';

  @override
  String get companionDailyDescription =>
      'ตรวจรายการวันนี้และยืนยันว่าบันทึกครบแล้ว';

  @override
  String get companionNoActivity => 'วันนี้ไม่มีรายการ';

  @override
  String get companionRecorded => 'บันทึกครบแล้ว';

  @override
  String get companionWeekly => 'ทบทวนประจำสัปดาห์';

  @override
  String get companionWeeklyDescription =>
      'ดูรายรับ รายจ่าย และหมวดที่มากที่สุดของสัปดาห์ก่อน';

  @override
  String get companionFirstPlan => 'สร้างแผนแรก';

  @override
  String get companionFirstPlanDescription =>
      'วงเงินรายเดือนครั้งแรกให้หนึ่งคะแนนดูแล';

  @override
  String get companionRewardDescription =>
      'บันทึกการเงิน ดูแลสัตว์เลี้ยง และทำภารกิจเพื่อรับหัวใจและปลดล็อกของแต่งบ้าน';

  @override
  String get companionCompleted => 'เสร็จแล้ว';

  @override
  String get companionEquip => 'วางในห้อง';

  @override
  String get companionPreview => 'ดูตัวอย่าง';

  @override
  String get companionRemove => 'นำออกจากห้อง';

  @override
  String get companionBackup => 'สำรองข้อมูลเพื่อน';

  @override
  String get companionBackupDescription =>
      'เพื่อน ห้อง รางวัล และวงเงินรายเดือน · ข้อมูลการเงินสำรองแยกกัน';

  @override
  String get companionBackupConfirm =>
      'แทนที่เพื่อน ห้อง รางวัล และวงเงินด้วยสำเนานี้หรือไม่? ข้อมูลการเงินจะคงเดิม';

  @override
  String get companionWeekCategory => 'หมวดรายจ่ายที่มากที่สุด';

  @override
  String get companionProgressError =>
      'โหลดเพื่อนไม่สำเร็จ · ลองอีกครั้งหรือกู้คืนสำเนาของเพื่อน';

  @override
  String companionCareMarks(int count) {
    return 'คะแนนดูแล: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'คะแนนที่ต้องใช้: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'แมว',
      'dog': 'สุนัข',
      'other': 'แมว',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'มาวางแผนและหาจังหวะที่เหมาะด้วยกัน',
      'calm': 'รายจ่ายที่บันทึกยังอยู่ในแผน',
      'concerned': 'ใช้จ่ายเร็วกว่าแผน · มาดูด้วยกันนะ',
      'joyful': 'ดูแลนิดหน่อย มีความสุขอีกนิด — เก่งมาก',
      'other': 'มาวางแผนและหาจังหวะที่เหมาะด้วยกัน',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'ที่นอนเรียบง่าย',
      'simpleRug': 'พรมเรียบง่าย',
      'ball': 'ลูกบอล',
      'stripedRug': 'พรมลายทาง',
      'fern': 'เฟิร์น',
      'wovenBed': 'ที่นอนสาน',
      'garland': 'ธงประดับ',
      'plush': 'กระต่ายตุ๊กตา',
      'starWallpaper': 'วอลเปเปอร์ดาว',
      'cloudBed': 'ที่นอนเมฆ',
      'moonLamp': 'โคมไฟพระจันทร์',
      'constellation': 'กลุ่มดาว',
      'bookStack': 'กองหนังสือ',
      'sunPillow': 'หมอนดวงอาทิตย์',
      'flowerVase': 'แจกันเดซี่',
      'dreamMobile': 'โมบายแห่งฝัน',
      'leafRug': 'พรมใบไม้',
      'patchworkBed': 'ที่นอนผ้าปะ',
      'other': 'ที่นอนเรียบง่าย',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'ระดับ $level';
  }

  @override
  String get companionClaimReward => 'รับรางวัล';

  @override
  String get companionNextRewards => 'รางวัลถัดไป';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'ครืดคราด!',
      'dog': 'โฮ่ง! สวัสดี',
      'other': 'ครืดคราด!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'บันทึกการเงิน ดูแลสัตว์เลี้ยง และทำภารกิจเพื่อรับหัวใจและปลดล็อกของแต่งบ้าน';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'รายจ่ายที่บันทึก: $target',
      'income': 'รายรับที่บันทึก: $target',
      'recordDays': 'วันที่มีรายการใหม่: $target',
      'dailyReviews': 'การตรวจการเงินรายวัน: $target',
      'weeklyReviews': 'การทบทวนรายสัปดาห์: $target',
      'petDays': 'วันที่ลูบสัตว์เลี้ยง: $target',
      'decorationDays': 'วันที่ตกแต่งบ้าน: $target',
      'backupDays': 'วันที่บันทึกความคืบหน้า: $target',
      'planMonths': 'เดือนที่มีแผน: $target',
      'other': 'ภารกิจ: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'ต้นแบบ Spine';

  @override
  String get companionSpineHint =>
      'นกฮูกสาธิต Spine: ลากนิ้วบนฉากเพื่อให้หัน หรือแตะเพื่อดูปฏิกิริยา';

  @override
  String get companionAnimationPause => 'หยุดแอนิเมชันชั่วคราว';

  @override
  String get companionAnimationResume => 'เล่นแอนิเมชันต่อ';
}
