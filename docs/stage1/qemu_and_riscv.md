# QEMU & RISC-V

QEMU is an emulator, a program that acts as a whole computer. Our laptops have x86 CPUs, but kernel is written for RISC-V, so it can't run on our
laptops directly. QEMU imitates a RISC-V machine with a CPU, memory and a serial port, and runs the kernel on it. Without QEMU, we need a real RISC-V
board.

Cross-compiling means to build a program for another CPU other than the one you are on. We build on x86 but produce RISC-V machine code, using clang
with a RISC-V target. The result can't run on our laptops, which is why we run it inside QEMU.

A RISC-V CPU runs codes at different trust levels, which are known as "priviledge modes". Machine mode is the most powerful, and our firmware (OpenSBI)
runs there. Supervispr mode is where our kernel runs. User mode is for ordinary programs which come later. When the kernel needs something only the
firmware can do, such as printing a character, it user the 'ecall' instruction to ask the firmware for help.
