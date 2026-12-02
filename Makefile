# Spicer82 development tasks. Spice targets take SPICE=<uuid>, e.g.
#   make install SPICE=spicer82-menu@oito2
# Without SPICE, install/uninstall/settings act on the Spicer82 Appearance app.

SPICE ?=
RUFF ?= $(shell command -v ruff 2>/dev/null || echo pipx run ruff)
PYTHONPATH := app

.PHONY: help install uninstall reload reload-theme settings run logs pot \
	lint lint-js lint-py lint-sh format test test-js test-py validate clean

help: ## List the targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  %-14s %s\n", $$1, $$2}'

install: ## Install the app in ~/.local, or SPICE=<uuid> in ~/.local/share/cinnamon
	tools/install.sh "$(SPICE)"

uninstall: ## Remove what install put in place
	tools/uninstall.sh "$(SPICE)"

reload: ## Reload SPICE=<uuid> in the running Cinnamon
	tools/reload.sh "$(SPICE)"

reload-theme: ## Reload the Cinnamon theme
	tools/reload.sh theme

settings: ## Open the settings of SPICE=<uuid>, or the app
ifeq ($(SPICE),)
	spicer82-appearance
else
	cinnamon-settings $(if $(wildcard spices/extensions/$(SPICE)),extensions,applets) $(SPICE)
endif

run: ## Run the app from the source tree
	cd app && python3 -m spicer82

logs: ## Follow Cinnamon's log
	tools/logs.sh

pot: ## Update the translation template (app, or SPICE=<uuid>)
	tools/makepot.sh "$(SPICE)"

lint: lint-js lint-py lint-sh ## Run every linter

lint-js:
	npx --no-install eslint .

lint-py:
	$(RUFF) check .
	$(RUFF) format --check .

lint-sh:
	shellcheck -x tools/*.sh
	shfmt -d tools

format: ## Format Python and shell code
	$(RUFF) check --fix .
	$(RUFF) format .
	shfmt -w tools

test: test-js test-py ## Run every test

test-js:
	gjs tests/run.js

test-py:
	PYTHONPATH=$(PYTHONPATH) python3 -m unittest discover -s tests/python -t . -v

validate: ## Check JSON, translations, desktop and AppStream files
	tools/validate.sh

clean: ## Remove build and test outputs
	rm -rf tmp builddir .ruff_cache
	find . -name __pycache__ -prune -exec rm -rf {} +
