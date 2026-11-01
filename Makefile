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

BUILD_TARGETS := apk_dev apk_prod ios_dev ios_prod ipa_dev ipa_prod

.PHONY: help $(BUILD_TARGETS)

help:
	@printf '%s\n' \
		'apk_dev / apk_prod  Android APK' \
		'ios_dev / ios_prod  iOS .app' \
		'ipa_dev / ipa_prod  iOS IPA | docs: config/README.md'

apk_dev ios_dev ipa_dev: MODE = debug
apk_dev ios_dev ipa_dev: ENV_FILE = $(DEV_ENV)
apk_prod ios_prod ipa_prod: MODE = release
apk_prod ios_prod ipa_prod: ENV_FILE = $(PROD_ENV)

apk_dev apk_prod: PLATFORM = apk
ios_dev ios_prod: PLATFORM = ios
ipa_dev ipa_prod: PLATFORM = ipa
ipa_dev: EXPORT_ARGS = --export-method=development

$(BUILD_TARGETS):
	@test -f "$(ENV_FILE)" || { \
		printf '%s\n' 'Missing env file: $(ENV_FILE)' >&2; \
		exit 1; \
	}
	$(FLUTTER) build $(PLATFORM) --$(MODE) \
		--dart-define-from-file="$(ENV_FILE)" $(EXPORT_ARGS) $(BUILD_ARGS)
