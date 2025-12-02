%include "asm_io.inc"

segment .data
    name_prompt  db "Enter your name: ", 0
    count_prompt db "Enter number of times to print (50-100): ", 0
    error_msg    db "Error: Number must be between 50 and 100!", 0
    welcome_msg  db "Welcome, ", 0
    exclam       db "!", 0

segment .bss
    username    resb 51    ; 最多 50 字符 + 1 个 0 结尾
    print_count resd 1     ; 打印次数

segment .text
    global  asm_main

asm_main:
    enter 0,0
    pusha

    ; ==========================
    ; 1. 输入姓名（手动读字符串）
    ; ==========================
    mov     eax, name_prompt
    call    print_string

    mov     esi, username     ; ESI -> 缓冲区
    xor     eax, eax          ; eax = 已读长度 = 0
    mov     ecx, 50           ; 最多 50 个字符

read_name_loop:
    cmp     eax, ecx          ; 已经 50 个就停
    jge     end_name_input

    call    read_char         ; 从键盘读一个字符 -> AL/EAX

    ; 回车/换行就结束输入
    cmp     al, 10            ; '\n'
    je      end_name_input
    cmp     al, 13            ; '\r'
    je      end_name_input

    mov     [esi + eax], al   ; 保存到 username[eax]
    inc     eax               ; 长度 +1
    jmp     read_name_loop

end_name_input:
    mov     byte [esi + eax], 0  ; 字符串结尾 '\0'
    call    print_nl             ; 换行，方便看

    ; ==========================
    ; 2. 输入打印次数 50~100
    ; ==========================
input_loop:
    mov     eax, count_prompt
    call    print_string

    call    read_int             ; 从键盘读一个 int 到 EAX
    mov     [print_count], eax

    ; 50 ≤ count ≤ 100 ?
    cmp     eax, 50
    jl      error
    cmp     eax, 100
    jg      error
    jmp     print_loop

error:
    mov     eax, error_msg
    call    print_string
    call    print_nl
    jmp     input_loop           ; 重新问一次

    ; ==========================
    ; 3. 循环打印欢迎信息
    ; ==========================
print_loop:
    mov     ecx, [print_count]   ; ECX 做循环计数器

print:
    mov     eax, welcome_msg
    call    print_string

    mov     eax, username
    call    print_string

    mov     eax, exclam
    call    print_string

    call    print_nl

    loop    print                ; ECX--，直到 0

    ; ==========================
    ; 4. 正常返回
    ; ==========================
    popa
    mov     eax, 0
    leave
    ret

