SHELL := /bin/bash

MAKEFILE_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
TEST_DIR := $(patsubst %/,%,$(MAKEFILE_DIR))

.PHONY: all ansible terraform k8s deployment

all: ansible terraform k8s

ansible terraform k8s deployment:
	$(MAKE) -C $(TEST_DIR)/$@
