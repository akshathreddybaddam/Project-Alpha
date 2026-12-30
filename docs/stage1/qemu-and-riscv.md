# QEMU and RISC-V


QEMU is an emulator: a program that pretends to be a whole computer. Our
laptops have x86 CPUs, but our kernel is written for RISC-V, so it can't
run on them directly. QEMU imitates a RISC-V machine (we use its `virt`
machine) with a CPU, memory and a serial port, and runs our kernel on it.
Without QEMU we would need a real RISC-V board.


RISC-V is an instruction set: the list of basic instructions a CPU
understands. x86 and RISC-V use different lists, so a program built for
one cannot run on the other. RISC-V is open, and its instruction set is
small and simple, which makes it good for learning. We use the 32-bit
version.


Cross-compiling means building a program for a different CPU than the one
you are on. We build on x86 but produce RISC-V machine code, using clang
with a RISC-V target. The result can't run on our laptops, which is why we
run it inside QEMU.


A RISC-V CPU runs code at different levels of trust, called privilege
modes. Machine mode is the most powerful, and our firmware (OpenSBI) runs
there. Supervisor mode is where our kernel runs. User mode is for ordinary
programs, which come later. When the kernel needs something only the
firmware can do, such as printing a character, it uses the `ecall`
instruction to ask the firmware for help.

## Sources
- Operating System in 1,000 Lines: "RISC-V 101" and "Overview"
- QEMU documentation: RISC-V system emulation
- Operating Systems: Three Easy Pieces, chapter 2
