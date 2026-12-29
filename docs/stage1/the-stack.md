# Understanding the Stack in RISC-V

While learning about the kernel boot process, I learned about an important concept called the stack. A stack is a part of memory that a program uses to store temporary data while it is running. For example, when a function is called, it may need some space to store local variables and register values. The stack follows the LIFO (Last In, First Out) principle, which means the last item added will be the first one to be removed.

In RISC-V, the stack pointer (`sp` or `x2`) is a register that keeps track of the top of the stack. The stack grows towards lower memory addresses. So, whenever a function needs more space, the stack pointer moves to a lower address. Once the function finishes, that space can be used again.

Apart from the stack, there is also something called the heap. The heap is used when a program needs memory dynamically while it is running. The main difference is that the stack is generally managed during function calls, whereas heap memory is allocated and released dynamically by the program.

Setting up the stack is one of the important steps during kernel booting. Normal C functions may need the stack to store local variables, save registers and handle function calls. If the stack is not initialized properly, the program may access invalid memory locations, which can lead to unexpected behaviour or even crash the kernel.

This is why the boot code sets up the stack before calling the main C function. Without a proper stack, normal C code may not work correctly. After going through the practical, I understood why initializing the stack is necessary before the kernel starts executing its main C code.

## How the Stack Is Initialized During Boot

In my practice kernel, I used the linker script to reserve 128 KB of memory for the stack using `. += 128 * 1024`. It then defines `__stack_top`, which represents the end of the reserved stack area.

In the boot function, I used the instruction `mv sp, %[stack_top]` to load this address into the stack pointer register (`sp`). This prepares the stack before the kernel enters its main C function.

The next instruction, `j kernel_main`, transfers execution to the main C function. So, first the stack is initialized, and then the kernel starts executing its C code.

In our team implementation, the stack address is aligned to 16 bytes using `ALIGN(16)`. This is done because the RISC-V calling convention requires the stack pointer to be 16-byte aligned when a function is called.

## References

1. [Operating System in 1,000 Lines — RISC-V 101](https://operating-system-in-1000-lines.vercel.app/en/02-assembly)
2. [Operating System in 1,000 Lines — Booting the Kernel](https://operating-system-in-1000-lines.vercel.app/en/04-boot)
3. [Operating System in 1,000 Lines — Hello World](https://operating-system-in-1000-lines.vercel.app/en/05-hello-world)
4. [Operating Systems: Three Easy Pieces — Chapter 14](https://pages.cs.wisc.edu/~remzi/OSTEP/vm-intro.pdf) — Section 14.1: The Two Kinds of Memory (Stack and Heap).
5. [Operating Systems: Three Easy Pieces — Chapter 2](https://pages.cs.wisc.edu/~remzi/OSTEP/intro.pdf) — Introduction to Operating Systems.