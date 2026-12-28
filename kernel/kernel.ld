
ENTRY(boot)

SECTIONS
{
    /* Kernel load address */
    . = 0x80200000;

    /* Executable code */
    .text : {
        KEEP(*(.text.boot))
        *(.text .text.*)
    }

    /* Read-only data: string literals, constants */
    .rodata : ALIGN(4) {
        *(.rodata .rodata.*)
    }

    /* Initialized global and static variables */
    .data : ALIGN(4) {
        *(.data .data.*)
    }

    /* Uninitialized or zero-initialized variables */
    .bss : ALIGN(4) {
        __bss = .;
        *(.bss .bss.*)
        *(.sbss .sbss.*)
        __bss_end = .;
    }

    /* Reserve 128 KB for the kernel stack */
    . = ALIGN(16);
    . += 128 * 1024;
    __stack_top = .;
}



