.PHONY: setup analyze format test coverage journey runner-build runner-watch l10n-gen run clean

FLUTTER := fvm flutter
DART := fvm dart
TRANSLATIONS_DIR := ./assets/translations
TRANSLATIONS_OUT := ./lib/gen/translations

setup:
	test -f .env || cp .env.example .env
	$(FLUTTER) pub get

analyze:
	$(FLUTTER) analyze

format:
	$(DART) format lib test

test:
	$(FLUTTER) test

coverage:
	$(FLUTTER) test --coverage

# UI journey on a simulator/device; screenshots land in docs/screenshots.
# Usage: make journey DEVICE=<device id from `flutter devices`>
journey:
	$(FLUTTER) drive --driver=test_driver/integration_test.dart --target=integration_test/app_journey_test.dart -d $(DEVICE)

runner-build:
	$(DART) run build_runner build --delete-conflicting-outputs

runner-watch:
	$(DART) run build_runner watch --delete-conflicting-outputs

l10n-gen:
	$(DART) run easy_localization:generate -S "$(TRANSLATIONS_DIR)" -O "$(TRANSLATIONS_OUT)"
	$(DART) run easy_localization:generate -S "$(TRANSLATIONS_DIR)" -O "$(TRANSLATIONS_OUT)" -o "locale_keys.g.dart" -f keys

# Runs against the in-app mock backend (default).
run:
	$(FLUTTER) run

clean:
	$(FLUTTER) clean
