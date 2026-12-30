# From power-on to the kernel's first line

This note follows what happens when Project-Alpha starts, from the moment the (virtual) machine powers on to the first message our kernel prints.

## 1. Power on

When the machine starts, the CPU does not run our kernel straight away. It begins with a few instructions stored in a tiny read-only memory built into the machine, and those instructions jump to the **firmware**. We tell QEMU which firmware to use with the `-bios` option. QEMU loads it at the start of RAM, at address `0x80000000`.

## 2. The firmware (OpenSBI)

The firmware is a small program that runs before any operating system. Ours is **OpenSBI**. It runs in **machine mode**, the most privileged of the RISC-V modes, and it does the first round of hardware setup, such as getting the serial port ready for its own startup banner. It also prepares a way for later code to ask it for services. That interface is called the SBI (Supervisor Binary Interface).

When it has finished, it moves on to the next stage, which is our kernel. It starts the kernel in **supervisor mode**, a less privileged mode, at the address `0x80200000`.

## 3. Handing over control

"Handing over control" means the firmware makes the CPU jump to the address where the kernel was loaded. From that moment, the instructions at that address are the ones running, and the firmware is no longer in charge. It also passes along the CPU core number and a pointer to a description of the hardware, which we don't use yet.

Nothing else is prepared for us. There is no stack, the memory for variables has not been cleared, and nothing can print. The kernel has to set up everything it needs by itself.

## 4. Our kernel's first lines

1. **The boot function sits at the very start.** The linker script places the kernel at `0x80200000` and puts the boot function first, so the firmware's jump lands exactly on it.
2. **It sets up the stack.** The boot function points the stack pointer (`sp`) at the top of a block of memory reserved for the stack. C code needs a stack for function calls and local variables, and nothing has set one up.
3. **It jumps to `kernel_main`,** the first ordinary C function.
4. **`kernel_main` clears `.bss`.** The `.bss` area holds variables that should start at zero. Nothing zeroes it for us, so without this step those variables would contain random leftover values.
5. **It prints a message.** We have no drivers yet, so the kernel asks the firmware to print for it. It puts the character and the request number into CPU registers and runs the `ecall` instruction, which means "please do this for me". OpenSBI writes the character to the serial port and returns.
6. **It stops** in an endless loop, because there is nothing else to do yet.

## 5. Who does what

- **Firmware (OpenSBI):** starts first, runs in machine mode, sets up the basic hardware, and offers services such as printing a character.
- **Our kernel:** starts second, runs in supervisor mode, and sets up its own stack and memory. Later stages will add memory management, programs and files.