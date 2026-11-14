// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get developmentAccessIsActive => 'El acceso de desarrollo está activo';

  @override
  String get moreInsightIntoYourEveryday => 'Más control · Sin anuncios';

  @override
  String get preferences => 'Preferencias';

  @override
  String get language => 'Idioma';

  @override
  String get appearance => 'Apariencia de';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Oscuro';

  @override
  String get system => 'Sistema';

  @override
  String get currency => 'Moneda';

  @override
  String get categories => 'Categorías';

  @override
  String get personalizeYourTracker => 'Personaliza tu rastreador';

  @override
  String get yourData => 'Tus datos';

  @override
  String get backupCopyLabel => 'Copia de seguridad';

  @override
  String get backupRestoreLabel => 'Restauración';

  @override
  String get backupStorageWarning =>
      'Antes de eliminar la aplicación, mueve la copia a otra ubicación';

  @override
  String get backupStorageHelpTitle => '¿Dónde se guarda la copia?';

  @override
  String get backupStorageIosTitle => 'En iOS';

  @override
  String get backupStorageIphoneLocation => 'Archivos → En mi iPhone → Senfy';

  @override
  String get backupStorageAndroidTitle => 'En Android';

  @override
  String get backupStorageAndroidLocation =>
      'Elige una carpeta al guardar la copia';

  @override
  String get backupStorageRemovalTitle => 'Protege tu copia de seguridad';

  @override
  String get backupStorageRemovalHint =>
      'En iPhone, al eliminar Senfy también se eliminan las copias de la carpeta de la aplicación\n\nAntes de eliminarla, abre Archivos y mueve tu copia a iCloud Drive o a otra carpeta fuera de Senfy';

  @override
  String settingsAppVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get saveBackup => 'Guardar copia';

  @override
  String get keepACopyOutsideTheDatabase =>
      'Mantener una copia fuera de la base de datos';

  @override
  String get restoreBackup => 'Restaurar datos';

  @override
  String get replaceDataFromASenfyFile =>
      'Reemplazar datos de un archivo Senfy';

  @override
  String get onIphoneSavedBackupsAreInFiles =>
      'En iPhone, las copias de seguridad guardadas se encuentran en Archivos → En mi iPhone → Senfy. Cópielos en otro lugar antes de eliminar la aplicación. En Android, elige un destino al guardar';

  @override
  String get subscription => 'Suscripción';

  @override
  String get demoModeNoCharges => 'Modo demostración · Sin cargos';

  @override
  String get restorePurchases => 'Restaurar compras';

  @override
  String get availableAfterStoreSetup =>
      'Disponible después de la configuración de la tienda';

  @override
  String get demoModeRealPurchasesAreNotConnected =>
      'Modo demo: las compras reales no están conectadas';

  @override
  String get manageSubscription => 'Administrar suscripción';

  @override
  String get noActiveStoreSubscription =>
      'No hay ninguna suscripción activa en la tienda';

  @override
  String get thereIsNoStoreSubscriptionToManage =>
      'En el modo de demostración no hay ninguna suscripción de la tienda que gestionar';

  @override
  String get developmentTools => 'Herramientas de desarrollo';

  @override
  String get testPremiumAccess => 'Acceso Premium de prueba';

  @override
  String get developmentAccessNotice =>
      'Solo visible en el entorno DEV. No simula una compra real y no está incluido en las copias de seguridad';

  @override
  String get free => 'Gratis';

  @override
  String get premiumActive => 'Premium activo';

  @override
  String get premiumExpired => 'Premium caducado';

  @override
  String get madeForAMoreMindfulEverydayV1 =>
      'Hecho para un día a día más consciente';

  @override
  String get backupSaved => 'Copia de seguridad guardada';

  @override
  String get savingCancelled => 'Guardado cancelado';

  @override
  String get replaceYourData => '¿Reemplazar tus datos?';

  @override
  String get theBackupWillReplaceAllTransactionsCategories =>
      'Se reemplazarán todas las operaciones, categorías, presupuestos y ajustes';

  @override
  String get backupRestoreSaveHint =>
      'Guarda una copia de tus datos actuales para poder restaurarlos después';

  @override
  String get cancel => 'Cancelar';

  @override
  String get replaceWithoutSaving => 'Reemplazar sin guardar';

  @override
  String get saveAndRestore => 'Guardar y restaurar';

  @override
  String get backupRestored => 'Copia de seguridad restaurada';

  @override
  String get newCategory => 'Nueva categoría';

  @override
  String get expenses => 'Gastos';

  @override
  String get income => 'Ingresos';

  @override
  String get freeIncludes3ActiveCustomCategoriesArchived =>
      'Free incluye 3 categorías personalizadas activas. Las categorías archivadas permanecen en sus informes';

  @override
  String get archived => 'Archivado';

  @override
  String get builtIn => 'Integrado';

  @override
  String get custom => 'Personalizada';

  @override
  String get restoreCategory => 'Restaurar categoría';

  @override
  String get archiveCategory => 'Archivar categoría';

  @override
  String get editCategory => 'Editar categoría';

  @override
  String get name => 'Nombre';

  @override
  String get expense => 'Gasto';

  @override
  String get icon => 'ICONO';

  @override
  String get color => 'COLOR';

  @override
  String get color2 => 'Color';

  @override
  String get enterACategoryName => 'Introduzca un nombre de categoría';

  @override
  String get saveCategory => 'Guardar categoría';

  @override
  String get changeCurrency => 'Cambiar moneda';

  @override
  String get oneCurrencyAClearPicture => 'Una moneda. Una imagen clara';

  @override
  String get allTransactionsAndBudgetsWillBeConverted =>
      'Todas las transacciones y presupuestos se convertirán utilizando la tasa que usted proporcione. Esta no es una conversión de tasa histórica';

  @override
  String get chooseTheCurrencyForYourTransactionsAnd =>
      'Elige la moneda para tus transacciones e informes';

  @override
  String get newCurrency => 'Nueva moneda';

  @override
  String get exchangeRate => 'Tipo de cambio';

  @override
  String get previewConversion => 'Vista previa de conversión';

  @override
  String get saveCurrency => 'Guardar moneda';

  @override
  String get beforeAfter => 'Antes → Después';

  @override
  String transactionsBudgets(String value1, String value2) {
    return 'Transacciones: $value1 · Presupuestos: $value2';
  }

  @override
  String get budget => 'Presupuesto';

  @override
  String get eachAmountIsRoundedToTheNew =>
      'Cada monto se redondea a la unidad más pequeña de la nueva moneda. Se debe guardar una copia de seguridad antes de la conversión';

  @override
  String get saveBackupConvert => 'Guardar copia de seguridad y convertir';

  @override
  String get convertAllYourData => '¿Convertir todos tus datos?';

  @override
  String get transactionsAndBudgetsWillChangeToUndo =>
      'Las transacciones y los presupuestos cambiarán. Para deshacer esto más tarde, restaure la copia de seguridad. Es necesario guardar una copia de seguridad';

  @override
  String get currencyConvertedBackupSaved =>
      'Moneda convertida. Copia de seguridad guardada';

  @override
  String get backupCancelledNothingWasChanged =>
      'Copia de seguridad cancelada. No se cambió nada';

  @override
  String get premiumCategoriesShortTitle => 'Categorías ilimitadas';

  @override
  String get analyticsPremiumTitle => 'Más control';

  @override
  String get analyticsPremiumTitleAccent => 'sobre tus finanzas';

  @override
  String get analyticsPremiumDescription =>
      'Premium desbloquea informes detallados y planes de gastos mensuales. Esto es lo que obtendrás:';

  @override
  String get analyticsComparisonTitle => 'Comparar periodos';

  @override
  String get analyticsComparisonDescription =>
      'Vea cómo cambian los ingresos y gastos por mes, año y categoría';

  @override
  String get analyticsTrendsTitle => 'Tendencias anuales';

  @override
  String get analyticsTrendsDescription =>
      'Detecte sus meses de mayor gasto en un solo gráfico';

  @override
  String get savedBudgets => 'Presupuestos guardados';

  @override
  String get savedBudgetsReadOnly =>
      'Tus presupuestos siguen aquí. Para crear y editar presupuestos se requiere Premium';

  @override
  String get thisPeriodIsStillInProgress => 'Este periodo aún está en curso';

  @override
  String get aBiggerPicture => 'Una imagen más amplia';

  @override
  String get compareMonthsAndYearsSpotChangesBy =>
      'Compare meses y años, detecte cambios por categoría y explore sus tendencias anuales';

  @override
  String get yearAtAGlance => 'El año de un vistazo';

  @override
  String get categoryBudgets => 'Categoría presupuestos';

  @override
  String get addBudgetShort => 'Añadir';

  @override
  String get addBudget => 'Agregar presupuesto';

  @override
  String get previousMonth => 'Mes anterior';

  @override
  String get nextMonth => 'El próximo mes';

  @override
  String get spendWithAPlan => 'Gastar con un plan';

  @override
  String get setMonthlyCategoryLimitsSeeWhatS =>
      'Establecer límites de categoría mensuales. Mira lo que queda antes de tu próxima compra';

  @override
  String get aPlanStartsHere => 'Un plan comienza aquí';

  @override
  String get chooseACategoryAndAMonthlySpending =>
      'Elige una categoría y un límite de gasto mensual';

  @override
  String get createBudget => 'Crear presupuesto';

  @override
  String get previousMonthCopiedExistingLimitsWereKept =>
      'Copiado del mes anterior. Se mantuvieron los límites existentes';

  @override
  String get copyPreviousMonth => 'Copiar mes anterior';

  @override
  String get illustrationYourReportsUnlockWithPremium =>
      'Ilustración · Tus informes se desbloquean con Premium';

  @override
  String get explorePremium => 'Ver Premium';

  @override
  String get comparedWithThePreviousPeriod => 'Comparación de períodos';

  @override
  String get byCategory => 'Por categoría';

  @override
  String get analyticsNoPreviousExpenses =>
      'No hubo gastos en el período anterior';

  @override
  String get analyticsNoPreviousIncome =>
      'No hubo ingresos en el período anterior';

  @override
  String analyticsAmountIncreased(String amount) {
    return '$amount más';
  }

  @override
  String analyticsAmountDecreased(String amount) {
    return '$amount menos';
  }

  @override
  String get analyticsAmountUnchanged => 'Sin cambios';

  @override
  String get noPreviousAmount => 'Sin importe previo';

  @override
  String overBudgetBy(String value1) {
    return 'Presupuesto superado en $value1';
  }

  @override
  String left(String value1) {
    return 'Quedan $value1';
  }

  @override
  String get monthlyBudget => 'Presupuesto mensual';

  @override
  String get category => 'Categoría';

  @override
  String get spendingLimit => 'Límite de gasto';

  @override
  String get saveBudget => 'Ahorrar presupuesto';

  @override
  String get budgetActions => 'Acciones del presupuesto';

  @override
  String get deleteBudget => 'Eliminar presupuesto';

  @override
  String get overview => 'Resumen';

  @override
  String get transactions => 'Transacciones';

  @override
  String get insights => 'Análisis';

  @override
  String get settings => 'Configuración';

  @override
  String get storedOnYourDevice => 'Almacenado en su dispositivo';

  @override
  String get makeRoomForWhatMatters => 'Haz espacio para lo que importa';

  @override
  String get everyLittleDetailInOnePlace =>
      'Cada pequeño detalle, en un solo lugar';

  @override
  String get understandYourMoneyALittleBetter =>
      'Entienda su dinero un poco mejor';

  @override
  String get yourMoneyYourPreferences => 'Tu dinero. Tus preferencias';

  @override
  String get recentTransactions => 'Transacciones recientes';

  @override
  String get seeAll => 'Ver todos';

  @override
  String get aFreshStart => 'Un nuevo comienzo';

  @override
  String get addYourFirstExpenseOrIncomeTo =>
      'Añade tu primer gasto o ingreso para ver tu dinero de un vistazo';

  @override
  String get addTransaction => 'Agregar transacción';

  @override
  String get addExpense => 'Agregar gasto';

  @override
  String get history => 'Historial';

  @override
  String get searchNotes => 'Notas de búsqueda';

  @override
  String get all => 'Todos';

  @override
  String get allCategories => 'Todas las categorías';

  @override
  String get applyFilters => 'Aplicar';

  @override
  String selectedCategoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categorías seleccionadas',
      one: '$count categoría seleccionada',
    );
    return '$_temp0';
  }

  @override
  String get clearCategory => 'Borrar categorías';

  @override
  String get nothingHereYet => 'Nada aquí todavía';

  @override
  String get tryAnotherPeriodOrFilterOrAdd =>
      'Pruebe con otro período o filtro, o agregue una transacción';

  @override
  String get month => 'Mes';

  @override
  String get year => 'Año';

  @override
  String get previousPeriod => 'Período anterior';

  @override
  String get chooseAYear => 'Elige un año';

  @override
  String get nextPeriod => 'Próximo período';

  @override
  String get currentPeriod => 'Período actual';

  @override
  String get remainingThisPeriod => 'Saldo del período';

  @override
  String get whereItAllGoes => 'En qué gastas';

  @override
  String get totalSpent => 'TOTAL GASTADO';

  @override
  String categories2(String value1) {
    return '$value1 categorías';
  }

  @override
  String get yourFirstExpenseWillBringThisChart =>
      'Su primer gasto le dará vida a este gráfico';

  @override
  String get newTransaction => 'Nueva transacción';

  @override
  String get editTransaction => 'Editar transacción';

  @override
  String get amount => 'Cantidad';

  @override
  String get category2 => 'CATEGORÍA';

  @override
  String get date => 'Fecha';

  @override
  String get noteOptional => 'Nota (opcional)';

  @override
  String get saveTransaction => 'Guardar transacción';

  @override
  String get deleteTransaction => 'Eliminar transacción';

  @override
  String get deleteAction => 'Eliminar';

  @override
  String get deleteTransactionConfirmation =>
      'La operación se eliminará del historial y se recalcularán los totales del período';

  @override
  String get chooseACategory => 'Elige una categoría';

  @override
  String get transactionDeleted => 'Transacción eliminada';

  @override
  String get undo => 'Deshacer';

  @override
  String get close => 'Cerrar';

  @override
  String get makeSpaceForEveryPartOfYour =>
      'Haz espacio para cada parte de tu vida';

  @override
  String get seeHowYourHabitsChangeOverTime =>
      'Vea cómo cambian sus hábitos con el tiempo';

  @override
  String get giveEveryCategoryALittleDirection =>
      'Dale un poco de dirección a cada categoría';

  @override
  String get moreClarityMorePossibilities => 'Más claridad. Más posibilidades';

  @override
  String get unlimitedCustomCategories =>
      'Categorías personalizadas ilimitadas';

  @override
  String get periodComparisonsYearlyTrends =>
      'Comparaciones de períodos y tendencias anuales';

  @override
  String get monthlyCategoryBudgets => 'Presupuestos mensuales de categorías';

  @override
  String get yearly => 'Anual';

  @override
  String get monthly => 'Mensual';

  @override
  String get demo => 'Demostración';

  @override
  String get demoModeNoChargesStorePurchasesAre =>
      'MODO DEMO · Sin cargos Las compras en la tienda\nno están conectadas. Los precios aparecerán después de la configuración de la tienda';

  @override
  String get demoOnlyNoPaymentWasMadeAnd =>
      'Solo demostración. No se realizó ningún pago ni se activó ninguna suscripción';

  @override
  String get previewSubscription => 'Vista previa de suscripción';

  @override
  String get demoModeStoreRestorationIsNotConnected =>
      'Modo de demostración: la restauración de la tienda no está conectada';

  @override
  String get noTrialPeriodRealSubscriptionManagementWill =>
      'Sin período de prueba. La gestión de suscripciones real estará disponible cuando los pagos de la tienda estén conectados';

  @override
  String get yourCurrency => 'Tu moneda';

  @override
  String get letSGetStarted => 'Empecemos';

  @override
  String get noRegistrationRequired => 'Sin registro';

  @override
  String get appName => 'Senfy';

  @override
  String get continueFree => 'Continuar gratis';

  @override
  String get categoryRequired => 'Elige una categoría';

  @override
  String get errorAmount => 'Introduce una cantidad';

  @override
  String get errorPrecision =>
      'Utilice el número de decimales admitidos por esta moneda';

  @override
  String get errorRate =>
      'Introduzca un tipo de cambio positivo (hasta 12 decimales)';

  @override
  String get errorBackup =>
      'Esta copia de seguridad está dañada o utiliza un formato no compatible';

  @override
  String get errorStaleConversion =>
      'Tus datos cambiaron. Obtenga una vista previa de la conversión nuevamente';

  @override
  String get errorConversion =>
      'Consulta tus datos. Los importes convertidos deben permanecer por encima de cero y dentro del rango';

  @override
  String get errorBudgetExists =>
      'Ya existe un presupuesto para esta categoría en el mes seleccionado';

  @override
  String get errorBudgetChanged =>
      'El presupuesto ha cambiado — vuelve a abrirlo';

  @override
  String get errorGeneric =>
      'No se pudo completar esta acción. Tus datos guardados están seguros. Por favor inténtalo de nuevo';

  @override
  String get errorUndo =>
      'No se puede deshacer después de cambiar la moneda. Restaurar una copia de seguridad si es necesario';

  @override
  String get uiKit => 'kit de interfaz de usuario';

  @override
  String get uiKitDescription => 'Componentes compartidos y tokens de diseño';

  @override
  String get primaryAction => 'Acción primaria';

  @override
  String get secondaryAction => 'Acción secundaria';

  @override
  String get inputExample => 'Ejemplo de entrada';

  @override
  String get loadingData => 'Abriendo su rastreador…';

  @override
  String get noActiveCategories =>
      'Restaurar una categoría en Configuración para agregar una transacción';

  @override
  String iconColor(int number) {
    return 'Color $number';
  }

  @override
  String get demoPurchaseResult =>
      'Solo demostración. No se realizó ningún pago ni se activó ninguna suscripción';

  @override
  String get demoRestoreResult =>
      'Modo de demostración: la restauración de la tienda no está conectada';

  @override
  String get backupSavedResult => 'Copia de seguridad guardada';

  @override
  String get backupCancelledResult => 'Guardado cancelado';

  @override
  String get backupRestoredResult => 'Copia de seguridad restaurada';

  @override
  String get conversionSavedResult =>
      'Moneda convertida. Copia de seguridad guardada';

  @override
  String get conversionCancelledResult =>
      'Copia de seguridad cancelada. No se cambió nada';

  @override
  String get copiedBudgetsTitle => 'Presupuestos copiados';

  @override
  String get copiedBudgetsDescription =>
      'Se han conservado los límites existentes';

  @override
  String get copiedBudgetsResult =>
      'Copiado del mes anterior. Se mantuvieron los límites existentes';

  @override
  String get categoryExpenseGroceries => 'Comestibles';

  @override
  String get categoryExpenseCafe => 'Cafeterías y restaurantes';

  @override
  String get categoryExpenseTransport => 'Transporte';

  @override
  String get categoryExpenseHome => 'Hogar y facturas';

  @override
  String get categoryExpenseShopping => 'Compras';

  @override
  String get categoryExpenseHealth => 'Salud';

  @override
  String get categoryExpenseFun => 'Entretenimiento';

  @override
  String get categoryExpenseEducation => 'Educación';

  @override
  String get categoryExpenseTravel => 'Viajes';

  @override
  String get categoryExpenseOther => 'Otro';

  @override
  String get categoryIncomeSalary => 'Salario';

  @override
  String get categoryIncomeFreelance => 'Trabajo autónomo';

  @override
  String get categoryIncomeGift => 'Regalos';

  @override
  String get categoryIncomeInvestments => 'Inversiones';

  @override
  String get categoryIncomeOther => 'Otros ingresos';

  @override
  String categoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categorías',
      one: '$count categoría',
      zero: 'Sin categorías',
    );
    return '$_temp0';
  }

  @override
  String get continueAction => 'Continuar';

  @override
  String get senfyPremium => 'Senfy Premium';

  @override
  String get couldNotOpenYourData => 'No se pudieron abrir sus datos';

  @override
  String get yourDatabaseHasNotBeenResetRetry =>
      'Su base de datos no se ha restablecido. Reintente abrirlo';

  @override
  String get retry => 'Reintentar';

  @override
  String exchangeRateEquation(String from, String to) {
    return '1 $from = X $to';
  }

  @override
  String budgetCategory(String category) {
    return 'Presupuesto · $category';
  }

  @override
  String get searchCategories => 'Buscar categorías';

  @override
  String get premiumBadgeLabel => 'Premium';

  @override
  String get proBadgeLabel => 'PRO';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get noMatchingCategories => 'No hay categorías coincidentes';

  @override
  String get tryAnotherCategoryQuery =>
      'Pruebe con otro nombre o borre la búsqueda';

  @override
  String get resetFilters => 'Restablecer';

  @override
  String transactionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transacciones',
      one: '$count transacción',
      zero: 'Sin transacciones',
    );
    return '$_temp0';
  }

  @override
  String get subscriptionTestMode => 'Modo de prueba · Sin cargos reales';

  @override
  String get subscriptionUnknown => 'Estado de suscripción no disponible';

  @override
  String get subscriptionNetwork =>
      'No se pudo conectar con el servicio de suscripciones — comprueba tu conexión e inténtalo de nuevo';

  @override
  String get subscriptionConfiguration =>
      'Las compras no están configuradas para esta versión de la aplicación';

  @override
  String get subscriptionUnavailable =>
      'Los planes de suscripción no están disponibles — inténtalo de nuevo más tarde';

  @override
  String get subscriptionNotAllowed =>
      'La tienda no pudo completar la compra — comprueba tu cuenta y los ajustes de pago';

  @override
  String get subscriptionUnsupported =>
      'Las suscripciones están disponibles en las aplicaciones de iOS y Android';

  @override
  String get subscriptionBusy => 'Ya hay una operación de suscripción en curso';

  @override
  String get subscriptionError =>
      'No se pudo completar la operación de suscripción — inténtalo de nuevo';

  @override
  String get subscriptionPurchased => 'Acceso Premium activado';

  @override
  String get subscriptionPurchaseThankYou =>
      '¡Gracias por suscribirte!\nSiempre puedes contactar con soporte para compartir comentarios sobre la aplicación o ideas para mejorarla';

  @override
  String get subscriptionRestored => 'Acceso Premium restaurado';

  @override
  String get subscriptionNothingToRestore =>
      'No se encontró ninguna compra activa de Premium';

  @override
  String get subscriptionPending =>
      'El pago está pendiente de aprobación: Premium se activará después de la confirmación';

  @override
  String get subscriptionEntitlementMissing =>
      'La compra se completó, pero el acceso a Premium no está disponible — intenta restaurar las compras';

  @override
  String get subscriptionRestoreDescription =>
      'Restaurar el acceso de compras anteriores';

  @override
  String subscriptionRenewsOn(String date) {
    return 'Se renueva el $date';
  }

  @override
  String subscriptionEndsOn(String date) {
    return 'Acceso hasta $date';
  }

  @override
  String get weekly => 'Semanal';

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
  String get historyFiltersTitle => 'Filtros';

  @override
  String get currentLanguage => 'Idioma actual';

  @override
  String get searchLanguages => 'Buscar idioma';

  @override
  String get noMatchingLanguages => 'No se encontraron idiomas';

  @override
  String get tryAnotherLanguageQuery =>
      'Prueba con otro nombre o código de idioma';

  @override
  String get chooseAMonth => 'Elige un mes';

  @override
  String get pickerDone => 'Listo';

  @override
  String undoSecondsRemaining(int seconds) {
    return 'Puedes deshacer durante $seconds s';
  }

  @override
  String get currentMonth => 'Mes actual';

  @override
  String get currentYear => 'Año actual';

  @override
  String get returnToCurrentMonth => 'Volver al mes actual';

  @override
  String get returnToCurrentYear => 'Volver al año actual';

  @override
  String get searchCurrencies => 'Código o símbolo de moneda';

  @override
  String get noMatchingCurrencies => 'No se encontraron monedas';

  @override
  String get tryAnotherCurrencyQuery =>
      'Prueba con otro código o símbolo de moneda';

  @override
  String get premiumAdFreeTitle => 'Sin anuncios';

  @override
  String get premiumAdFreeDescription =>
      'Premium elimina los anuncios de toda la aplicación';

  @override
  String get addTransactionDiscoveryMessage =>
      '¿Un gasto o un ingreso? Regístralo en unos toques';

  @override
  String get onboardingQuickStartTitle => 'Tu primera operación en 3 pasos';

  @override
  String onboardingStartStep(String buttonLabel) {
    return 'Pulsa «$buttonLabel» abajo';
  }

  @override
  String onboardingAddStep(String overviewLabel) {
    return 'En la pantalla «$overviewLabel», pulsa + en la parte inferior central';
  }

  @override
  String get onboardingSaveStep =>
      'Introduce un importe, elige una categoría y guarda la operación';

  @override
  String get discoveryOverviewMessage =>
      'Mira cuánto te queda y a dónde va tu dinero';

  @override
  String get discoveryHistoryMessage =>
      'Todas tus operaciones a mano, con búsqueda y filtros';

  @override
  String get discoveryAnalyticsMessage =>
      'Sigue tus gastos y planifica presupuestos con Premium';

  @override
  String get discoverySettingsMessage =>
      'Personaliza Senfy y guarda una copia de tus datos';

  @override
  String get discoveryNext => 'Siguiente';

  @override
  String get discoveryBack => 'Atrás';

  @override
  String get discoverySkip => 'Omitir';

  @override
  String get discoveryDone => 'Listo';

  @override
  String discoveryStepProgress(int current, int total) {
    return '$current de $total';
  }

  @override
  String categoryFilterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categorías',
      one: '$count categoría',
    );
    return '$_temp0';
  }

  @override
  String get categoryArchiveTitle => 'Archivo de categorías';

  @override
  String categoryArchiveCount(int count) {
    return 'Archivo ($count)';
  }

  @override
  String get categoryArchiveDescription =>
      'Estas categorías se ocultan al añadir operaciones, pero se mantienen en el historial y los informes';

  @override
  String get categoryArchiveEmpty => 'Aún no hay categorías archivadas';

  @override
  String get categoryArchiveEmptyDescription =>
      'Las categorías de este tipo aparecerán aquí cuando las archives';

  @override
  String get categoryListEmptyDescription =>
      'Añade una categoría con + o restaura una desde el archivo';

  @override
  String get categoryArchivedResult => 'Categoría movida al archivo';

  @override
  String get categoryRestoredResult => 'Categoría restaurada en la lista';

  @override
  String get premiumUnlimitedCategoriesTitle =>
      'Categorías propias sin límites';

  @override
  String get premiumUnlimitedCategoriesDescription =>
      'Crea tantas categorías de gastos e ingresos como necesites';

  @override
  String freeCustomCategoryLimitTitle(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: 'Hasta $limit categorías personalizadas',
      one: 'Hasta $limit categoría personalizada',
    );
    return '$_temp0';
  }

  @override
  String customCategoryUsage(int used, int limit) {
    return 'Usadas: $used de $limit';
  }

  @override
  String get customCategoryLimitDescription =>
      'Versión básica: límite compartido entre gastos e ingresos; las categorías archivadas no cuentan';

  @override
  String get expenseAdded => 'Gasto añadido';

  @override
  String get incomeAdded => 'Ingreso añadido';

  @override
  String get keepTransaction => 'Conservar';

  @override
  String get categoryAdded => 'Categoría añadida';

  @override
  String get transactionUpdated => 'Operación actualizada';

  @override
  String get transactionNoteLabel => 'Comentario';

  @override
  String get optionalFieldHint => 'Opcional';

  @override
  String get deleteAmountDigit => 'Borrar el último carácter';

  @override
  String get clearAmount => 'Mantén pulsado para borrar el importe';

  @override
  String transactionDateToday(String date) {
    return 'Hoy, $date';
  }

  @override
  String get noAvailableCategories => 'No hay categorías disponibles';

  @override
  String get manageCategoriesHint =>
      'Añade una categoría o restaura una del archivo en los ajustes';

  @override
  String get saveNote => 'Guardar comentario';

  @override
  String get welcomeHeadline => 'Descubre adónde\nva tu dinero';

  @override
  String get welcomeDescription => 'Ingresos, gastos y saldo en un solo lugar';

  @override
  String get welcomePrivacy => 'Tus registros se guardan en tu dispositivo';

  @override
  String get addTransactionNote => 'Añadir nota';

  @override
  String get transactionActions => 'Acciones de la operación';

  @override
  String get adsPrivacySubtitle => 'Privacidad';

  @override
  String get adsPrivacyTitle => 'Preferencias de anuncios';

  @override
  String get adsPrivacyUnavailable =>
      'No se pudieron abrir las preferencias de anuncios. Inténtalo de nuevo más tarde';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get termsOfUse => 'Condiciones de uso';

  @override
  String get legalSectionTitle => 'Información legal';

  @override
  String get legalDocumentPendingTitle => 'Documento en preparación';

  @override
  String get legalDocumentPendingBody =>
      'El documento público estará disponible aquí antes del lanzamiento. Esta es una pantalla provisional para probar la interfaz';

  @override
  String get subscriptionBillingDisclosure =>
      'La suscripción se renueva automáticamente hasta que la canceles en los ajustes de la tienda. Eliminar la aplicación no cancela la suscripción';

  @override
  String get adsSectionTitle => 'Publicidad';

  @override
  String get adsPrivacyNotRequired =>
      'Google no requiere actualmente un formulario de opciones de privacidad para este dispositivo';

  @override
  String get externalLinkUnavailable =>
      'No se pudo abrir el enlace. Inténtalo de nuevo más tarde';

  @override
  String get currentSubscriptionPlan => 'Plan actual';

  @override
  String get upgradeToPremium => 'Pasar a Premium';

  @override
  String get contactSupport => 'Contactar con soporte';

  @override
  String get cancelSubscription => 'Cancelar suscripción';

  @override
  String get aboutApp => 'Acerca de la aplicación';

  @override
  String get additionalSettings => 'Más opciones';

  @override
  String get supportMessageIntro =>
      'Cuéntanos qué ha pasado o qué podemos mejorar';

  @override
  String get supportMessageHint => 'Tu mensaje';

  @override
  String get supportReplyHint =>
      'Usaremos este correo para responder a tu mensaje';

  @override
  String get supportMessageSend => 'Enviar mensaje';

  @override
  String get supportMessageSending => 'Enviando…';

  @override
  String get supportMessageAccepted => 'Mensaje enviado';

  @override
  String get supportMessageInvalid =>
      'Escribe un mensaje de hasta 2000 caracteres';

  @override
  String get supportConnectionFailed => 'No se pudo conectar';

  @override
  String get supportConnectionHint => 'Comprueba tu conexión a internet';

  @override
  String get supportConnectionRetry => 'Volver a intentar';

  @override
  String get supportConnectionChecking => 'Conectando…';

  @override
  String get supportMessageNetwork =>
      'No se pudo confirmar el envío. El texto se ha conservado — inténtalo de nuevo';

  @override
  String get supportMessageRateLimited =>
      'Demasiadas solicitudes. Inténtalo de nuevo en un momento';

  @override
  String get supportMessageUnavailable =>
      'El soporte no está disponible. El texto se ha conservado — inténtalo más tarde';

  @override
  String get supportEmailLabel => 'Correo para la respuesta';

  @override
  String get supportEmailHint => 'you@example.com';

  @override
  String get supportEmailInvalid => 'Introduce un correo electrónico válido';

  @override
  String get supportCooldownHint => 'Puedes enviar un mensaje cada 10 minutos';

  @override
  String supportCooldownUntil(String time) {
    return 'Podrás enviar otro mensaje a las $time';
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
  String get reviewAccessCode => 'Código de acceso';

  @override
  String get reviewAccessActivate => 'Activar';

  @override
  String get reviewAccessCheck => 'Comprobar acceso';

  @override
  String get reviewAccessDisconnect => 'Desactivar acceso';

  @override
  String get reviewAccessMissing =>
      'Aún no se ha concedido el acceso a Premium — vuelve a comprobarlo más tarde';

  @override
  String get reviewAccessGranted => 'Acceso a Premium activado';

  @override
  String get reviewAccessDisconnected => 'Acceso desactivado';

  @override
  String get reviewAccessInvalidCode => 'Introduce un código de acceso válido';

  @override
  String get reviewAccessUnavailable =>
      'Los códigos de acceso no están disponibles en este momento';

  @override
  String get reviewAccessAlreadyPremium =>
      'Premium ya está activo — no necesitas un código de acceso';

  @override
  String get companionHome => 'Hogar';

  @override
  String get companionIntroTitle => 'Un pequeño amigo para tus finanzas';

  @override
  String get companionIntroDescription =>
      'Registra tu dinero, crea buenos hábitos y prepara un hogar acogedor para tu compañero';

  @override
  String get companionProfile => 'Conoce a tu compañero';

  @override
  String get companionNameHint => 'Elige un nombre de 1 a 24 caracteres';

  @override
  String get companionPet => 'Acariciar a tu compañero';

  @override
  String get companionRoom => 'Tu habitación';

  @override
  String get companionDecorate => 'Decorar';

  @override
  String get companionPlan => 'Plan de gastos mensual';

  @override
  String get companionPlanDescription =>
      'Establece un límite total de gastos para este mes';

  @override
  String get companionRemaining => 'Disponible en el plan';

  @override
  String get companionBudgetBasis =>
      'Gastos registrados hasta hoy · Una previsión superior al 110% del límite indica un ritmo mayor';

  @override
  String get companionTasks => 'Misiones';

  @override
  String get companionDaily => 'Revisar el día';

  @override
  String get companionDailyDescription =>
      'Revisa las operaciones de hoy y confirma que todo está registrado';

  @override
  String get companionNoActivity => 'Hoy no hubo operaciones';

  @override
  String get companionRecorded => 'Todo registrado';

  @override
  String get companionWeekly => 'Tu revisión semanal';

  @override
  String get companionWeeklyDescription =>
      'Revisa ingresos, gastos y la mayor categoría de gasto de la semana pasada';

  @override
  String get companionFirstPlan => 'Crear tu primer plan';

  @override
  String get companionFirstPlanDescription =>
      'Tu primer límite mensual te da un punto de cuidado';

  @override
  String get companionRewardDescription =>
      'Registra tus finanzas, cuida a tu mascota y completa misiones para ganar corazones y desbloquear objetos para casa';

  @override
  String get companionCompleted => 'Completado';

  @override
  String get companionEquip => 'Colocar en la habitación';

  @override
  String get companionPreview => 'Vista previa';

  @override
  String get companionRemove => 'Quitar de la habitación';

  @override
  String get companionBackup => 'Copia del compañero';

  @override
  String get companionBackupDescription =>
      'Compañero, habitación, premios y límite mensual · Los datos financieros se guardan aparte';

  @override
  String get companionBackupConfirm =>
      '¿Reemplazar el compañero, la habitación, los premios y el límite con esta copia? Los datos financieros se conservan';

  @override
  String get companionWeekCategory => 'Mayor categoría de gasto';

  @override
  String get companionProgressError =>
      'No se pudo cargar tu compañero · Reintenta o restaura su copia';

  @override
  String companionCareMarks(int count) {
    return 'Puntos de cuidado: $count';
  }

  @override
  String companionUnlockAt(int count) {
    return 'Puntos necesarios: $count';
  }

  @override
  String companionSpecies(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': 'Gato',
      'dog': 'Perro',
      'other': 'Gato',
    });
    return '$_temp0';
  }

  @override
  String companionMood(String mood) {
    String _temp0 = intl.Intl.selectLogic(mood, {
      'neutral': 'Hagamos un plan y encontremos juntos tu ritmo',
      'calm': 'Tus gastos registrados están dentro del plan',
      'concerned':
          'El gasto avanza más rápido de lo previsto · Revisémoslo juntos',
      'joyful': 'Un poco de cuidado, un poco de alegría — bien hecho',
      'other': 'Hagamos un plan y encontremos juntos tu ritmo',
    });
    return '$_temp0';
  }

  @override
  String companionItem(String item) {
    String _temp0 = intl.Intl.selectLogic(item, {
      'simpleBed': 'Cama sencilla',
      'simpleRug': 'Alfombra sencilla',
      'ball': 'Pelota',
      'stripedRug': 'Alfombra de rayas',
      'fern': 'Helecho',
      'wovenBed': 'Cama de mimbre',
      'garland': 'Guirnalda',
      'plush': 'Conejo de peluche',
      'starWallpaper': 'Papel de estrellas',
      'cloudBed': 'Cama nube',
      'moonLamp': 'Lámpara lunar',
      'constellation': 'Constelación',
      'bookStack': 'Pila de libros',
      'sunPillow': 'Cojín de sol',
      'flowerVase': 'Jarrón de margaritas',
      'dreamMobile': 'Móvil de ensueño',
      'leafRug': 'Alfombra de hoja',
      'patchworkBed': 'Cama de retales',
      'other': 'Cama sencilla',
    });
    return '$_temp0';
  }

  @override
  String companionLevel(int level) {
    return 'Nivel $level';
  }

  @override
  String get companionClaimReward => 'Recoger recompensa';

  @override
  String get companionNextRewards => 'Próximas recompensas';

  @override
  String companionPetReaction(String species) {
    String _temp0 = intl.Intl.selectLogic(species, {
      'cat': '¡Ronrón!',
      'dog': '¡Guau! Hola',
      'other': '¡Ronrón!',
    });
    return '$_temp0';
  }

  @override
  String get companionJourneyDescription =>
      'Registra tus finanzas, cuida a tu mascota y completa misiones para ganar corazones y desbloquear objetos para casa';

  @override
  String companionQuestProgress(int current, int target) {
    return '$current / $target';
  }

  @override
  String companionQuest(String track, int target) {
    String _temp0 = intl.Intl.selectLogic(track, {
      'expenses': 'Gastos registrados: $target',
      'income': 'Ingresos registrados: $target',
      'recordDays': 'Días con nuevos registros: $target',
      'dailyReviews': 'Revisiones diarias de finanzas: $target',
      'weeklyReviews': 'Resúmenes semanales: $target',
      'petDays': 'Días acariciando a tu mascota: $target',
      'decorationDays': 'Días decorando la casa: $target',
      'backupDays': 'Días guardando tu progreso: $target',
      'planMonths': 'Meses con un plan: $target',
      'other': 'Misiones: $target',
    });
    return '$_temp0';
  }

  @override
  String get companionSpinePrototype => 'Prototipo Spine';

  @override
  String get companionSpineHint =>
      'Búho de demostración de Spine: desliza por la escena para que gire o toca para ver su reacción';

  @override
  String get companionAnimationPause => 'Pausar animación';

  @override
  String get companionAnimationResume => 'Reanudar animación';
}
