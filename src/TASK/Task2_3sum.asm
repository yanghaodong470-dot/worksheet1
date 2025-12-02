%include "asm_io.inc"

segment .data
    ; 提示信息
    start_prompt  db "Enter start of range: ", 0
    end_prompt    db "Enter end of range: ", 0
    valid_msg     db "Valid range! Calculating sum from ", 0
    to_msg        db " to ", 0
    sum_msg       db ": Sum = ", 0
    error_msg     db "Error: Start must be less than or equal to end!", 0

segment .bss
    start   resd 1  ; 存储范围起始值
    end     resd 1  ; 存储范围结束值
    total   resd 1  ; 存储求和结果

segment .text
    global  asm_main

asm_main:
    enter   0,0      ; 初始化栈帧
    pusha

; --------------------------
; 步骤1：获取用户输入的范围
; --------------------------
input_start:
    ; 输入起始值
    mov     eax, start_prompt
    call    print_string
    call    read_int       ; 从用户输入读取整数（存入eax）
    mov     [start], eax   ; 保存起始值

input_end:
    ; 输入结束值
    mov     eax, end_prompt
    call    print_string
    call    read_int       ; 从用户输入读取整数（存入eax）
    mov     [end], eax     ; 保存结束值

; --------------------------
; 步骤2：验证范围有效性（起始值 ≤ 结束值）
; --------------------------
    mov     eax, [start]
    cmp     eax, [end]
    jg      invalid_range  ; 如果起始值 > 结束值，跳转至错误处理

; --------------------------
; 步骤3：计算范围内的总和
; --------------------------
valid_range:
    ; 输出有效范围信息
    mov     eax, valid_msg
    call    print_string
    mov     eax, [start]
    call    print_int      ; 打印起始值
    mov     eax, to_msg
    call    print_string
    mov     eax, [end]
    call    print_int      ; 打印结束值
    call    print_nl

    ; 初始化累加器和计数器
    mov     eax, 0         ; eax = 总和（初始为0）
    mov     ecx, [start]   ; ecx = 当前值（从起始值开始）

sum_loop:
    add     eax, ecx       ; 累加当前值到总和
    inc     ecx            ; 当前值+1
    cmp     ecx, [end]     ; 比较当前值与结束值
    jle     sum_loop       ; 如果当前值 ≤ 结束值，继续循环

    ; 保存结果并输出
    mov     [total], eax
    mov     eax, sum_msg
    call    print_string
    mov     eax, [total]
    call    print_int
    call    print_nl
    jmp     exit_program   ; 跳转至程序结束

; --------------------------
; 错误处理：范围无效时提示
; --------------------------
invalid_range:
    mov     eax, error_msg
    call    print_string
    call    print_nl
    jmp     input_start    ; 重新输入范围

; --------------------------
; 程序结束
; --------------------------
exit_program:
    popa
    mov     eax, 0         ; 返回0表示成功
    leave
    ret