.DEFAULT_GOAL := help

# Flutter builds share generated configuration and output directories.
.NOTPARALLEL:

FLUTTER ?= flutter
DEV_ENV ?= config/dev.env
PROD_ENV ?= config/prod.env
BUILD_NAME ?=
BUILD_NUMBER ?=
EXTRA_ARGS ?=

BUILD_ARGS = $(if $(strip $(BUILD_NAME)),--build-name="$(BUILD_NAME)") \
	$(if $(strip $(BUILD_NUMBER)),--build-number="$(BUILD_NUMBER)") \
	$(EXTRA_ARGS)

BUILD_TARGETS := android_dev apk_dev apk_prod aab_prod \
	ios_dev ios_prod ipa_dev ipa_prod

.PHONY: help android_prod check_android_signing $(BUILD_TARGETS)

help:
	@printf '%s\n' \
		'apk_dev / apk_prod  Android APK (dev / prod flavor)' \
		'android_dev         Dev release APK with release signing' \
		'aab_prod            Android App Bundle for Google Play' \
		'android_prod        Release AAB + universal APK' \
		'ios_dev / ios_prod  iOS release .app (dev / prod flavor)' \
		'ipa_dev / ipa_prod  iOS release IPA (dev / prod flavor)'

apk_dev: MODE = debug
android_dev apk_dev ios_dev ipa_dev: ENV_FILE = $(DEV_ENV)
android_dev apk_prod aab_prod ios_dev ios_prod ipa_dev ipa_prod: MODE = release
apk_prod aab_prod ios_prod ipa_prod: ENV_FILE = $(PROD_ENV)

android_dev apk_dev apk_prod: PLATFORM = apk
aab_prod: PLATFORM = appbundle
ios_dev ios_prod: PLATFORM = ios
ipa_dev ipa_prod: PLATFORM = ipa
android_dev apk_dev ios_dev ipa_dev: FLAVOR_ARGS = --flavor=dev
apk_prod aab_prod ios_prod ipa_prod: FLAVOR_ARGS = --flavor=prod
ipa_dev: EXPORT_ARGS = --export-method=development

android_prod: aab_prod apk_prod

android_dev apk_prod aab_prod: check_android_signing

check_android_signing:
	@test -f android/key.properties || { \
		printf '%s\n' 'Missing release signing config: android/key.properties' >&2; \
		exit 1; \
	}

$(BUILD_TARGETS):
	@test -f "$(ENV_FILE)" || { \
		printf '%s\n' 'Missing env file: $(ENV_FILE)' >&2; \
		exit 1; \
	}
	$(FLUTTER) build $(PLATFORM) --$(MODE) \
		--dart-define-from-file="$(ENV_FILE)" $(FLAVOR_ARGS) \
		$(EXPORT_ARGS) $(BUILD_ARGS)
