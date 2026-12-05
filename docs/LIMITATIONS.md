# Experimental Limitations

## Mobile Execution

iSH provides an emulated x86 Linux environment
on an ARM-based mobile device.

Emulation introduces additional execution
overhead and affects performance measurements.

## Compiler Availability

GnuCOBOL 3.2.0 is available on macOS.

The gnucobol package is unavailable in the
configured Alpine Linux 3.14 repositories
on the mobile device.

## Performance Comparison

macOS and iSH measurements represent
different execution environments.

Differences cannot be attributed exclusively
to programming language performance.

Additional factors include:

- Processor architecture.
- Instruction emulation.
- Operating system.
- Compiler implementation.
- Compiler optimization.
- Process initialization.
- Background activity.
- Thermal conditions.

## Timing

The automated benchmark uses the Python
perf_counter_ns monotonic performance timer.

Measurements include complete application
execution, not exclusively kernel execution.

Timer units do not guarantee equivalent
measurement accuracy across platforms.

## Result Integrity

Only actual experimental measurements
are included in the results.

Unavailable configurations are excluded
rather than assigned artificial values.
