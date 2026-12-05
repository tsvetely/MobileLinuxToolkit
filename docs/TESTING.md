# Software Verification and Testing

## 1. Testing Objectives

Verify computational correctness, input validation,
boundary conditions, interactive execution and
cross-platform compatibility.

## 2. Execution Environments

### macOS

- Architecture: ARM64
- Compiler: Apple Clang 21.0.0
- COBOL compiler: GnuCOBOL 3.2.0
- Bash: 3.2.57

### Mobile Linux

- Device: iPhone
- Environment: iSH
- Distribution: Alpine Linux 3.14.3
- Architecture: emulated i686
- Python: 3.9.16

## 3. Kernel Tests

The computational kernel was verified using:

N = 1, 2, 5, 10, 100, 1000,
10000, 100000, 1000000.

Expected results were calculated independently
using the arithmetic series formula:

S = N * (N - 1) / 2

| Environment | Language | Passed | Failed |
|---|---|---:|---:|
| macOS | Bash | 9 | 0 |
| macOS | C | 9 | 0 |
| macOS | COBOL | 9 | 0 |
| iSH | Bash | 9 | 0 |
| iSH | C | 9 | 0 |

Total successful kernel tests: 45.

## 4. Interactive Integration Tests

The automated integration suite verifies:

- Invalid input rejection.
- Out-of-range input rejection.
- Minimum input acceptance.
- Minimum result correctness.
- Maximum input acceptance.
- Maximum result correctness.
- Invalid repeat choice rejection.
- Normal program termination.
- Computational validation.
- Application exit code.

macOS results:

- Bash: 10 successful checks.
- C: 10 successful checks.
- COBOL: 10 successful checks.

Total: 30 successful checks.
Failed: 0.

## 5. Build Automation

The Makefile provides unified targets for
compilation, syntax validation, kernel testing,
interactive integration testing and cleanup.

## 6. Mobile Environment Limitations

GnuCOBOL is unavailable in the configured
Alpine Linux repositories used by iSH.

Consequently, COBOL execution and performance
measurements are excluded from the mobile
experiment.

The COBOL implementation remains fully
available and tested on macOS.

## 7. Verification Summary

All 75 completed automated verification checks
across both environments were successful.

Mobile interactive integration testing has
not yet been performed.

Performance measurements are documented
separately from functional verification.
