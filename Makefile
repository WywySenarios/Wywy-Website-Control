SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c
.ONESHELL:

MAKEFILE_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
REPO_ROOT := $(patsubst %/,%,$(MAKEFILE_DIR))

ANSIBLE_DIR := $(REPO_ROOT)/ansible
COLLECTIONS_DIR := $(ANSIBLE_DIR)/.collections

.PHONY: all ansible

all: ansible

# install Ansible pre-requisites.
ansible:
	@cd "$(REPO_ROOT)"
	uv sync --directory "$(ANSIBLE_DIR)" --locked
	export ANSIBLE_COLLECTIONS_PATH="$(COLLECTIONS_DIR)"
	uv run --project "$(ANSIBLE_DIR)" ansible-galaxy collection install -p "$(COLLECTIONS_DIR)" -r "$(ANSIBLE_DIR)/requirements.yaml"

