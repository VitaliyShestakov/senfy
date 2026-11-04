#!/bin/sh
set -eu

# Upload prod symbols according to APP_ENVIRONMENT in any Flutter build mode.
senfy_environment=$(
  PYTHONDONTWRITEBYTECODE=1 python3 "$PROJECT_DIR/scripts/app_environment.py"
)
case "$senfy_environment" in
  dev) exit 0 ;;
  prod) ;;
esac
case "${PLATFORM_NAME:-}" in
  *simulator) exit 0 ;;
esac

crashlytics_dsym_path="${DWARF_DSYM_FOLDER_PATH}/${DWARF_DSYM_FILE_NAME}"
if [ ! -d "$crashlytics_dsym_path" ]; then
  echo "warning: Crashlytics symbol upload skipped: no dSYM was produced"
  exit 0
fi

# Flutter uses build/ios/SourcePackages; direct Xcode builds use DerivedData.
for crashlytics_run_script in \
  "${PROJECT_DIR}/../build/ios/SourcePackages/checkouts/firebase-ios-sdk/Crashlytics/run" \
  "${BUILD_DIR%/Build/*}/SourcePackages/checkouts/firebase-ios-sdk/Crashlytics/run"
do
  if [ -f "$crashlytics_run_script" ]; then
    /bin/sh "$crashlytics_run_script"
    exit $?
  fi
done

echo "error: Firebase Crashlytics SPM upload tool was not found"
exit 1
