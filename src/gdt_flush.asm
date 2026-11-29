format ELF
use32

public gdt_flush
public tss_flush

section '.text' executable

gdt_flush:
    mov eax, [esp + 4]
    lgdt [eax]

    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax

    push 0x08
    push flush
    retf

flush:
    ret

tss_flush:
    mov ax, 0x28
    ltr ax
    ret