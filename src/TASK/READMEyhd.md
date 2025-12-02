# Task1
``` asm
segment .data 
    integer1    dd      15
    integer2    dd      6

segment .bss 
    result      resd    1

    mov eax, [integer1]    ; load the first integer into eax
    add eax, [integer2]    ; eax = integer1 + integer2
    mov [result], eax      ; store the result into memory
    call print_int         ; print the value in eax
```
This program defines two integers in the data segment, loads them into registers, adds them, stores the result in memory, and prints it using print_int. Through this task I practiced doing basic arithmetic in assembly with registers and learned the basic usage of the .data and .bss segments.


# Task2: Sum From 1 to 100
``` asm
segment .data
    sum_msg  db "Sum of 1 to 100: ", 0

segment .bss
    total    resd 1

; ...
    mov     eax, 0       ; eax is the accumulator, initialize to 0
    mov     ecx, 1       ; ecx is the loop counter, start from 1

sum_loop:
    add     eax, ecx     ; add current counter to the sum
    inc     ecx          ; counter +1
    cmp     ecx, 101     ; have we reached 101 (i.e. finished 1..100)?
    jne     sum_loop     ; if not, continue loop

``` 
This program uses ecx as a loop counter and eax as an accumulator to compute 1 + 2 + … + 100 in a loop and then prints the final sum. It helped me understand the classic counting-loop pattern using add / inc / cmp / jne and how to control loops with registers.


# Task2: Read Name and Print 50–100 Times
``` asm
segment .bss
    username    resb 50      ; buffer to store the input name
    print_count resd 1       ; store the print count

input_loop:
    mov     eax, count_prompt
    call    print_string
    call    read_int         ; read an integer into eax from keyboard
    mov     [print_count], eax

    cmp     eax, 50
    jl      error            ; if < 50 -> error
    cmp     eax, 100
    jg      error            ; if > 100 -> error
    jmp     print_loop

error:
    mov     eax, error_msg
    call    print_string
    call    print_nl
    jmp     input_loop       ; re-enter the count
print_loop:
    mov     ecx, [print_count]   ; load count into ecx

print:
    mov     eax, welcome_msg
    call    print_string
    mov     eax, username
    call    print_string
    mov     eax, exclam
    call    print_string
    call    print_nl

    loop    print                ; ecx--, loop until ecx == 0
``` 
This program first reads the user’s name, then reads an integer between 50 and 100 as the print count. If the input is out of range, it shows an error and asks again; once the input is valid, it repeatedly prints a welcome message with the name for the specified number of times. With this task I practiced string input, integer input, range validation, and using the loop instruction for counted loops.


# Task2: Read an Interval and Sum It
``` asm
segment .bss
    start   resd 1
    end     resd 1
    total   resd 1

; read start and end
    mov     eax, start_prompt
    call    print_string
    call    read_int
    mov     [start], eax

    mov     eax, end_prompt
    call    print_string
    call    read_int
    mov     [end], eax

; verify start <= end
    mov     eax, [start]
    cmp     eax, [end]
    jg      invalid_range   ; if start > end -> error branch


Summation loop:

valid_range:
    mov     eax, 0          ; eax holds the total sum
    mov     ecx, [start]    ; ecx holds the current value

sum_loop:
    add     eax, ecx        ; add current value
    inc     ecx             ; current value +1
    cmp     ecx, [end]
    jle     sum_loop        ; continue while ecx <= end

``` 
This program asks the user to input the start and end of an interval. If start > end, it reports an invalid range and prompts for new input; when the range is valid, it prints the interval being used and sums all integers from start to end in a loop, then outputs the result. This task strengthened my understanding of comparison instructions and conditional jumps and gave me experience with a simple interactive assembly program.
