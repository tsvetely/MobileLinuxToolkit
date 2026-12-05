# MobileLinuxToolkit
# Build Automation
# Version: 0.1.0

CC = cc
COBC = cobc
BASH = bash

OPT ?= -O0

CFLAGS = -std=c11 -Wall -Wextra -Wpedantic $(OPT)
COBFLAGS = -free -Wall

BUILD_DIR = build
C_DIR = $(BUILD_DIR)/c
COBOL_DIR = $(BUILD_DIR)/cobol

C_APP = $(C_DIR)/mobile_linux_toolkit
C_TEST = $(C_DIR)/test_kernel

COBOL_APP = $(COBOL_DIR)/mobile_linux_toolkit
COBOL_TEST = $(COBOL_DIR)/test_kernel

.PHONY: all c cobol bash test test-c test-cobol test-bash
.PHONY: run-c run-cobol run-bash clean help

all: bash c cobol

c: $(C_APP)

cobol: $(COBOL_APP)

bash:
	$(BASH) -n src/bash/kernel.sh
	$(BASH) -n src/bash/main.sh

$(C_DIR):
	mkdir -p $(C_DIR)

$(COBOL_DIR):
	mkdir -p $(COBOL_DIR)

$(C_APP): src/c/main.c src/c/kernel.c src/c/kernel.h | $(C_DIR)
	$(CC) $(CFLAGS) src/c/main.c src/c/kernel.c -o $@

$(C_TEST): tests/c/test_kernel.c src/c/kernel.c src/c/kernel.h | $(C_DIR)
	$(CC) $(CFLAGS) -Isrc/c tests/c/test_kernel.c src/c/kernel.c -o $@

$(COBOL_APP): src/cobol/main.cob src/cobol/kernel.cob | $(COBOL_DIR)
	$(COBC) -x $(COBFLAGS) src/cobol/main.cob src/cobol/kernel.cob -o $@

$(COBOL_TEST): tests/cobol/test_kernel.cob src/cobol/kernel.cob | $(COBOL_DIR)
	$(COBC) -x $(COBFLAGS) tests/cobol/test_kernel.cob src/cobol/kernel.cob -o $@

test: test-bash test-c test-cobol

.PHONY: test-interactive

test-interactive: all
	BASH_BIN="$(BASH)" C_APP="./$(C_APP)" COBOL_APP="./$(COBOL_APP)" $(BASH) tests/integration/test_interactive.sh


test-c: $(C_TEST)
	./$(C_TEST)

test-cobol: $(COBOL_TEST)
	./$(COBOL_TEST)

test-bash: bash
	$(BASH) -c 'set -e; source src/bash/kernel.sh; for n in 1 2 5 10 100 1000 10000 100000 1000000; do compute_kernel "$$n"; expected=$$((n * (n - 1) / 2)); if [ "$$KERNEL_RESULT" = "$$expected" ]; then echo "PASS N=$$n Result=$$KERNEL_RESULT"; else echo "FAIL N=$$n Result=$$KERNEL_RESULT Expected=$$expected"; exit 1; fi; done; echo "All Bash kernel tests passed."'

run-c: c
	./$(C_APP)

run-cobol: cobol
	./$(COBOL_APP)

run-bash: bash
	$(BASH) src/bash/main.sh

clean:
	rm -rf build

help:
	@echo "MobileLinuxToolkit Build System"
	@echo ""
	@echo "make all        - Build all implementations"
	@echo "make c          - Build C application"
	@echo "make cobol      - Build COBOL application"
	@echo "make bash       - Validate Bash syntax"
	@echo "make test       - Run all kernel tests"
	@echo "make test-interactive - Run interactive integration tests"
	@echo "make test-c     - Run C kernel tests"
	@echo "make test-cobol - Run COBOL kernel tests"
	@echo "make test-bash  - Run Bash kernel tests"
	@echo "make run-c      - Run C application"
	@echo "make run-cobol  - Run COBOL application"
	@echo "make run-bash   - Run Bash application"
	@echo "make clean      - Remove build artifacts"
	@echo "make help       - Display available targets"
