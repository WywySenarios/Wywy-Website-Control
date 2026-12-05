SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c
.ONESHELL:

MAKEFILE_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
REPO_ROOT := $(abspath $(MAKEFILE_DIR)/../..)

PYTEST_ARGS ?=
MYPY_ARGS ?=

.PHONY: all lint ruff syntax pytest mypy help

all: lint ruff syntax pytest mypy

lint:
	@cd "$(REPO_ROOT)"
	export ANSIBLE_CONFIG=ansible/ansible.cfg
	export ANSIBLE_COLLECTIONS_PATH=ansible/.collections
	export SOPS_ANSIBLE_AWX_DISABLE_VARS_PLUGIN_TEMPORARILY=true
	uv run --project ansible ansible-lint -c ansible/.ansible-lint ansible/

ruff:
	@cd "$(REPO_ROOT)"
	uv run --project ansible ruff check ansible/

syntax:
	@cd "$(REPO_ROOT)"
	export ANSIBLE_CONFIG=ansible/ansible.cfg
	export ANSIBLE_COLLECTIONS_PATH=ansible/.collections
	export ANSIBLE_INVENTORY=/dev/null
	export SOPS_ANSIBLE_AWX_DISABLE_VARS_PLUGIN_TEMPORARILY=true
	shopt -s nullglob globstar
	playbooks=(ansible/playbooks/**/*.yaml)
	if [ "$${#playbooks[@]}" -eq 0 ]; then
		echo "no playbooks matched ansible/playbooks/**/*.yaml" >&2
		exit 1
	fi
	for playbook in "$${playbooks[@]}"; do
		uv run --project ansible ansible-playbook "$$playbook" --syntax-check
	done

pytest:
	@cd "$(REPO_ROOT)"
	uv run --project ansible pytest -c ansible/pyproject.toml ansible/tests $(PYTEST_ARGS)

mypy:
	@cd "$(REPO_ROOT)/ansible"
	uv run mypy src plugins tests $(MYPY_ARGS)

help:
	@echo "Targets: all lint ruff syntax pytest mypy"
	@echo "  PYTEST_ARGS=...  extra arguments passed to pytest"
	@echo "  MYPY_ARGS=...    extra arguments passed to mypy"
