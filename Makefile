# Shortcuts for running GlyphKit tests from the terminal. Run `make` to list them.

SCHEME := GlyphKit

# Simulator for iOS tests. By default, the first installed iPhone simulator is used.
# Choose another one by name: make test-ios DEVICE="iPhone Air"
DEVICE ?=

FIRST_IPHONE_ID = $(shell xcrun simctl list devices available | grep '^ *iPhone' | grep -oE '[0-9A-F-]{36}' | head -n 1)
IOS_DEVICE = $(if $(DEVICE),name=$(DEVICE),id=$(or $(FIRST_IPHONE_ID),$(error No iPhone simulator installed)))

.DEFAULT_GOAL := help
.PHONY: help test test-ios test-macos simulators

help: ## Show available commands
	@awk -F ':.*## ' '/^[a-z-]+:.*## / { printf "  make %-12s %s\n", $$1, $$2 }' $(firstword $(MAKEFILE_LIST))

test: test-ios test-macos ## Run all tests on iOS and macOS

test-ios: ## Run tests in the iOS simulator (first installed iPhone, or DEVICE="iPhone Air")
	xcodebuild test -scheme $(SCHEME) -destination 'platform=iOS Simulator,$(IOS_DEVICE)'

test-macos: ## Run tests on macOS
	xcodebuild test -scheme $(SCHEME) -destination 'platform=macOS'

simulators: ## List installed simulators
	xcrun simctl list devices available
