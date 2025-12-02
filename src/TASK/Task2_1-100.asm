%include "asm_io.inc"

segment .data
    sum_msg  db "Sum of 1 to 100: ", 0

segment .bss
    total    resd 1

segment .text
    global  asm_main

asm_main:
    enter   0,0
    pusha

    ; 初始化
    mov     eax, 0       ; 累加和
    mov     ecx, 1       ; 计数器从1开始

sum_loop:
    add     eax, ecx     ; 累加
    inc     ecx          ; 计数器+1
    cmp     ecx, 101     ; 判断是否到101（结束）
    jne     sum_loop

    ; 存储并输出结果
    mov     [total], eax
    mov     eax, sum_msg
    call    print_string
    mov     eax, [total]
    call    print_int
    call    print_nl

    popa
    mov     eax, 0
    leave
    ret