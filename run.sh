#!/bin/bash

# Stop on errors, undefined variables and failed pipelines.
# Display every command as it executes.
set -euo pipefail
set -x

# Identify the repository's root directory.
# This allows the script to work even when launched from elsewhere.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Compiler and emulator.
CC=clang
QEMU=qemu-system-riscv32

# Full path to OpenSBI firmware.
FIRMWARE="$HOME/alpha-tools/opensbi-riscv32-generic-fw_dynamic.bin"

# Check whether OpenSBI firmware exists.
if [[ ! -f "$FIRMWARE" ]]; then
    echo "ERROR: OpenSBI firmware not found at $FIRMWARE" >&2
    echo "Download it using the following commands:" >&2
    echo "mkdir -p \"$HOME/alpha-tools\"" >&2
    echo "cd \"$HOME/alpha-tools\"" >&2
    echo "curl -LO https://github.com/qemu/qemu/raw/v8.0.4/pc-bios/opensbi-riscv32-generic-fw_dynamic.bin" >&2
    exit 1
fi

# Create the directory for generated files.
mkdir -p build

# Compiler flags.
CFLAGS=(
    # Use the C11 programming language standard.
    -std=c11

    # Enable compiler optimizations.
    -O2

    # Generate debugging information.
    -g3

    # Enable common compiler warnings.
    -Wall

    # Enable additional compiler warnings.
    -Wextra

    # Target 32-bit RISC-V bare-metal architecture.
    --target=riscv32-unknown-elf

    # Use the LLVM linker.
    -fuse-ld=lld

    # Disable compiler stack-protection instrumentation.
    -fno-stack-protector

    # Compile without assuming an ordinary operating system.
    -ffreestanding

    # Do not automatically link standard libraries or startup files.
    -nostdlib
)

# Linker flags.
LDFLAGS=(
    # Use Akash's linker script.
    -Wl,-T,kernel/kernel.ld

    # Generate the linker memory map.
    -Wl,-Map=build/kernel.map
)

# Compile and link the kernel.
"$CC" "${CFLAGS[@]}" "${LDFLAGS[@]}" \
    -o build/kernel.elf \
    kernel/kernel.c

# QEMU configuration.
QEMU_ARGS=(
    # Use the RISC-V virtual machine.
    -machine virt

    # Run without a graphical window.
    -nographic

    # Connect serial output and QEMU monitor to the terminal.
    -serial mon:stdio

    # Prevent automatic reboot after a virtual-machine crash.
    --no-reboot

    # Load OpenSBI firmware.
    -bios "$FIRMWARE"

    # Load the compiled kernel.
    -kernel build/kernel.elf
)

# Start the RISC-V virtual computer.
"$QEMU" "${QEMU_ARGS[@]}"
