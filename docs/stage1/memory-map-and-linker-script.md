# Memory Map and Linker Script

A memory map shows where parts of a program go in memory. An address is like a location. My practice kernel starts at `0x80200000`. OpenSBI starts the kernel at this address, so the boot code needs to be placed there.

The linker script tells the linker where to put each part of the kernel. `ENTRY(boot)` says to start with the `boot` function. The script puts the boot code first, followed by the other code and data sections. In my build, `.text` starts at `0x80200000`, `.rodata` starts at `0x80200094`, and `.bss` starts at `0x802000a8`. The script also reserves space for the stack.

I checked the section addresses with `llvm-readelf` and looked at the boot code with `llvm-objdump`. The boot code sets the stack pointer, then jumps to `kernel_main`.

If the kernel were placed at the wrong address, OpenSBI could try to start it where the boot code isn’t. The kernel might not start properly.

## Sources

- [Operating System in 1,000 Lines: Overview](https://operating-system-in-1000-lines.vercel.app/en/03-overview)
- [Operating System in 1,000 Lines: Booting the Kernel](https://operating-system-in-1000-lines.vercel.app/en/04-boot)
- [GNU linker documentation: Scripts](https://sourceware.org/binutils/docs/ld/Scripts.html)
- [Operating Systems: Three Easy Pieces](https://pages.cs.wisc.edu/~remzi/OSTEP/)
- [QEMU documentation: RISC-V `virt` machine](https://qemu.org/docs/master/system/riscv/virt.html)
