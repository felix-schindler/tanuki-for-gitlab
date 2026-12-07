.DEFAULT_GOAL := help

CONFIG := {"lineLength":120,"tabWidth":4,"indentation":{"tabs":1}}
SIMULATOR   := iPhone 17e
DESTINATION := platform=iOS Simulator,name=$(SIMULATOR)
SOURCES := ./Tanuki ./Tanuki\ Watch\ App ./Shared

APOLLO_CONFIG := ./apollo-codegen-config.json
APOLLO_CLI := ./apollo-ios-cli
APOLLO_URL := https://github.com/apollographql/apollo-ios/releases/latest/download/apollo-ios-cli.tar.gz

.DEFAULT_GOAL := help
.PHONY: help fmt spec emoji build licenses

help:
	@echo 'make fmt                 format sources in place\n'
	@echo 'make build               Build for the $(SIMULATOR) simulator'
	@echo 'make licenses            Regenerate Settings.bundle licenses'
	@echo 'make install-apollo-cli  download latest apollo-ios-cli\n'
	@echo 'make fetch-schema        refetch gitlab@current.graphqls\n'
	@echo 'make spec                regenerate GitLabAPI\n'

fmt:
	swift format -p -r -i --configuration '$(CONFIG)' $(SOURCES)

build:
	xcodebuild -project Tanuki.xcodeproj -scheme Tanuki -destination '$(DESTINATION)' build

licenses:
	license-plist --config-path license_plist.yml

install-apollo-cli: $(APOLLO_CLI)
	@$(APOLLO_CLI) --version

fetch-schema: | $(APOLLO_CLI)
	$(APOLLO_CLI) fetch-schema --path $(APOLLO_CONFIG)

spec: | $(APOLLO_CLI)
	$(APOLLO_CLI) generate --path $(APOLLO_CONFIG)

$(APOLLO_CLI):
	@tmpdir=$$(mktemp -d); \
	curl -sSfL $(APOLLO_URL) -o $$tmpdir/apollo-ios-cli.tar.gz && \
	tar -xzf $$tmpdir/apollo-ios-cli.tar.gz -C $$tmpdir && \
	bin=$$(find $$tmpdir -type f -name apollo-ios-cli | head -1); \
	cp $$bin $(APOLLO_CLI) && chmod +x $(APOLLO_CLI) && rm -rf $$tmpdir
