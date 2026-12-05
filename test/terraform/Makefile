SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c
.ONESHELL:

MAKEFILE_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
REPO_ROOT := $(abspath $(MAKEFILE_DIR)/../..)

.PHONY: all fmt validate test help

all: fmt validate test

fmt:
	@cd "$(REPO_ROOT)"
	echo "==> tofu fmt -check"
	tofu fmt -check -recursive -diff terraform/

validate:
	@cd "$(REPO_ROOT)/terraform"
	echo "==> tofu init + validate (terraform)"
	tofu init -backend=false -input=false -no-color
	tofu validate -no-color

test:
	@cd "$(REPO_ROOT)"
	mapfile -t ROOTS < <(find terraform -type d -name tests -printf '%h\n' | sort -u)
	if [ "$${#ROOTS[@]}" -eq 0 ]; then
		echo "ERROR: no OpenTofu test directories found under terraform/" >&2
		exit 1
	fi
	STATUS=0
	for root in "$${ROOTS[@]}"; do
		echo "==> tofu test ($$root)"
		if ! (
			cd "$$root"
			tofu init -backend=false -input=false -no-color
			tofu test -no-color
		); then
			STATUS=1
		fi
	done
	exit "$$STATUS"

help:
	@echo "Targets: all fmt validate test"
