SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c
.ONESHELL:

MAKEFILE_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
REPO_ROOT := $(abspath $(MAKEFILE_DIR)/../..)
include $(MAKEFILE_DIR)/lib.mk

.PHONY: all yaml schema sops policy help

all: yaml schema sops policy

yaml:
	@cd "$(REPO_ROOT)"
	echo "==> yamllint (k8s)"
	yamllint --strict -c config/yamllint-k8s.yaml k8s/

schema:
	@cd "$(REPO_ROOT)"
	$(K8S_MANIFEST_HELPERS)
	TMP_DIR="$$(mktemp -d)"
	trap 'rm -rf "$$TMP_DIR"' EXIT
	RENDER_DIR="$$TMP_DIR/rendered"
	k8s_kubeconform_args "$$TMP_DIR/kubeconform-cache"
	k8s_render "$$RENDER_DIR"
	k8s_classify_raw
	if [ "$${#RAW_PLAIN[@]}" -eq 0 ]; then
		echo "ERROR: no plain manifests found" >&2
		exit 1
	fi
	kubeconform -strict -summary "$${KUBECONFORM_ARGS[@]}" "$$RENDER_DIR" "$${RAW_PLAIN[@]}"

sops:
	@cd "$(REPO_ROOT)"
	$(K8S_MANIFEST_HELPERS)
	TMP_DIR="$$(mktemp -d)"
	trap 'rm -rf "$$TMP_DIR"' EXIT
	SOPS_DIR="$$TMP_DIR/sops"
	k8s_kubeconform_args "$$TMP_DIR/kubeconform-cache"
	k8s_classify_raw
	if [ "$${#RAW_SOPS[@]}" -eq 0 ]; then
		echo "ERROR: no sops manifests found" >&2
		exit 1
	fi
	# kubeconform only auto-discovers *.yaml/*.yml/*.json, so stage each sops file under a .yaml name.
	# Validate the object shape and the sops metadata block without the age key.
	for file in "$${RAW_SOPS[@]}"; do
		name="$${file%.sops.yaml}"
		name="$${name%.sops}"
		mkdir -p "$$SOPS_DIR/$$(dirname "$$file")"
		cp "$$file" "$$SOPS_DIR/$${name}.yaml"
	done
	# Non-strict because the `sops` metadata block is an extra top-level key.
	kubeconform -summary "$${KUBECONFORM_ARGS[@]}" "$$SOPS_DIR"

policy:
	@cd "$(REPO_ROOT)"
	$(K8S_MANIFEST_HELPERS)
	TMP_DIR="$$(mktemp -d)"
	trap 'rm -rf "$$TMP_DIR"' EXIT
	RENDER_DIR="$$TMP_DIR/rendered"
	k8s_render "$$RENDER_DIR"
	k8s_classify_raw
	kube-linter lint --config config/kube-linter-k8s.yaml "$$RENDER_DIR" "$${RAW_LINT[@]}"

help:
	@echo "Targets: all yaml schema sops policy"
