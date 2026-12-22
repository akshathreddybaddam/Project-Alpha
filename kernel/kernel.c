

#include <stdint.h>


extern uint8_t __bss[];
extern uint8_t __bss_end[];
extern uint8_t __stack_top[];


static void putchar(char ch)
{
    register uintptr_t a0 __asm__("a0") = (uintptr_t)ch;
    register uintptr_t a7 __asm__("a7") = 1;

    __asm__ __volatile__(
        "ecall"
        : "+r"(a0)
        : "r"(a7)
        : "memory"
    );
}


static void puts(const char *str)
{
    while (*str) {
        putchar(*str++);
    }
}


void kernel_main(void)
{

    for (uint8_t *p = __bss; p < __bss_end; p++) {
        *p = 0;
    }


    puts("Project-Alpha booting...\n");


    while (1) {
        __asm__ __volatile__("wfi");
    }
}


__attribute__((section(".text.boot")))
__attribute__((naked))
void boot(void)
{
    __asm__ __volatile__(
        "la sp, __stack_top\n"
        "tail kernel_main\n"
    );
}
