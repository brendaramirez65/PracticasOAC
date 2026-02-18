%include "./pc_io.inc"

global _start

section .data
    msj db 'Ingrese un digito (0-9)', 0x0A
    len equ $-msj

section .bss
    num1 resb 1

section .text
_start:

    mov eax, 4
    mov ebx, 1
    mov ecx, msj
    mov edx, len
    int 80h

    mov eax, 3
    mov ebx, 0
    mov ecx, num1
    mov edx, 1
    int 80h

    mov eax, 4
    mov ebx, 1
    mov ecx, num1
    mov edx, 1
    int 80h

    mov eax, 1
    mov ebx, 0
    int 80h
