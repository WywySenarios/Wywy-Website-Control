SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c
.ONESHELL:

MAKEFILE_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
REPO_ROOT := $(abspath $(MAKEFILE_DIR)/../..)

.PHONY: all bats help

all: bats

# Requires live dev infrastructure (cluster, DB VM) and pre-staged config/secrets.
# Each bats file skips when its prereqs are absent, so this suite never hard-fails
# on an unprepared machine.
bats:
	@cd "$(REPO_ROOT)"
	mapfile -t FILES < <(find tests/deployment -type f -name '*.bats' | sort)
	if [ "$${#FILES[@]}" -eq 0 ]; then
		echo "ERROR: no bats files found under tests/deployment/" >&2
		exit 1
	fi
	bats "$${FILES[@]}"

help:
	@echo "Targets: all bats"
