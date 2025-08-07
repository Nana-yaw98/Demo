section .data
    ; Menu messages
    menu_msg db 10, "=== ASSEMBLY CALCULATOR (64-bit) ===", 10
             db "1. Addition", 10
             db "2. Subtraction", 10
             db "3. Multiplication", 10
             db "4. Division", 10
             db "5. Factorial", 10
             db "6. Decimal to Binary", 10
             db "7. Binary to Decimal", 10
             db "8. Exit", 10
             db "Choose operation (1-8): ", 0
    menu_len equ $ - menu_msg

    ; Input prompts
    prompt1 db "Enter first number: ", 0
    prompt1_len equ $ - prompt1
    
    prompt2 db "Enter second number: ", 0
    prompt2_len equ $ - prompt2
    
    fact_prompt db "Enter number for factorial: ", 0
    fact_prompt_len equ $ - fact_prompt
    
    dec_prompt db "Enter decimal number: ", 0
    dec_prompt_len equ $ - dec_prompt
    
    bin_prompt db "Enter binary number: ", 0
    bin_prompt_len equ $ - bin_prompt

    ; Result messages
    result_msg db "Result: ", 0
    result_len equ $ - result_msg
    
    binary_msg db "Binary: ", 0
    binary_len equ $ - binary_msg
    
    decimal_msg db "Decimal: ", 0
    decimal_len equ $ - decimal_msg
    
    error_msg db "Error: Division by zero or invalid input!", 10, 0
    error_len equ $ - error_msg
    
    goodbye_msg db "Goodbye!", 10, 0
    goodbye_len equ $ - goodbye_msg
    
    newline db 10, 0

section .bss
    input_buffer resb 32
    num1 resq 1
    num2 resq 1
    result resq 1
    temp_str resb 64
    binary_str resb 65  ; 64 bits + null terminator

section .text
    global _start

_start:
main_loop:
    ; Display menu
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, menu_msg
    mov rdx, menu_len
    syscall
    
    ; Read choice
    call read_input
    call string_to_int
    mov rbx, rax        ; Store choice in rbx
    
    ; Process choice
    cmp rbx, 1
    je addition
    cmp rbx, 2
    je subtraction
    cmp rbx, 3
    je multiplication
    cmp rbx, 4
    je division
    cmp rbx, 5
    je factorial
    cmp rbx, 6
    je dec_to_bin
    cmp rbx, 7
    je bin_to_dec
    cmp rbx, 8
    je exit_program
    
    ; Invalid choice, loop back
    jmp main_loop

addition:
    call get_two_numbers
    mov rax, [num1]
    add rax, [num2]
    mov [result], rax
    call print_result
    jmp main_loop

subtraction:
    call get_two_numbers
    mov rax, [num1]
    sub rax, [num2]
    mov [result], rax
    call print_result
    jmp main_loop

multiplication:
    call get_two_numbers
    mov rax, [num1]
    imul rax, [num2]
    mov [result], rax
    call print_result
    jmp main_loop

division:
    call get_two_numbers
    mov rax, [num2]
    cmp rax, 0
    je division_error
    
    mov rax, [num1]
    cqo                 ; Sign extend rax to rdx:rax
    idiv qword [num2]
    mov [result], rax
    call print_result
    jmp main_loop

division_error:
    mov rax, 1
    mov rdi, 1
    mov rsi, error_msg
    mov rdx, error_len
    syscall
    jmp main_loop

factorial:
    ; Get number for factorial
    mov rax, 1
    mov rdi, 1
    mov rsi, fact_prompt
    mov rdx, fact_prompt_len
    syscall
    
    call read_input
    call string_to_int
    mov rbx, rax        ; Number for factorial
    
    ; Calculate factorial
    mov rax, 1          ; Result starts at 1
    mov rcx, rbx        ; Counter
    
factorial_loop:
    cmp rcx, 1
    jle factorial_done
    imul rax, rcx
    dec rcx
    jmp factorial_loop
    
factorial_done:
    mov [result], rax
    call print_result
    jmp main_loop

dec_to_bin:
    ; Get decimal number
    mov rax, 1
    mov rdi, 1
    mov rsi, dec_prompt
    mov rdx, dec_prompt_len
    syscall
    
    call read_input
    call string_to_int
    mov rbx, rax
    
    ; Convert to binary string
    call int_to_binary
    
    ; Print binary result
    mov rax, 1
    mov rdi, 1
    mov rsi, binary_msg
    mov rdx, binary_len
    syscall
    
    mov rax, 1
    mov rdi, 1
    mov rsi, binary_str
    mov rdx, 64
    syscall
    
    call print_newline
    jmp main_loop

bin_to_dec:
    ; Get binary number
    mov rax, 1
    mov rdi, 1
    mov rsi, bin_prompt
    mov rdx, bin_prompt_len
    syscall
    
    call read_input
    call binary_to_int
    mov [result], rax
    
    ; Print decimal result
    mov rax, 1
    mov rdi, 1
    mov rsi, decimal_msg
    mov rdx, decimal_len
    syscall
    
    call print_result
    jmp main_loop

exit_program:
    mov rax, 1
    mov rdi, 1
    mov rsi, goodbye_msg
    mov rdx, goodbye_len
    syscall
    
    mov rax, 60         ; sys_exit
    mov rdi, 0
    syscall

; Function to get two numbers from user
get_two_numbers:
    ; Get first number
    mov rax, 1
    mov rdi, 1
    mov rsi, prompt1
    mov rdx, prompt1_len
    syscall
    
    call read_input
    call string_to_int
    mov [num1], rax
    
    ; Get second number
    mov rax, 1
    mov rdi, 1
    mov rsi, prompt2
    mov rdx, prompt2_len
    syscall
    
    call read_input
    call string_to_int
    mov [num2], rax
    ret

; Function to read input from user
read_input:
    ; Clear the input buffer first
    mov rdi, input_buffer
    mov rcx, 32
    xor al, al
clear_buffer:
    mov [rdi], al
    inc rdi
    dec rcx
    jnz clear_buffer
    
    ; Read input
    mov rax, 0          ; sys_read
    mov rdi, 0          ; stdin
    mov rsi, input_buffer
    mov rdx, 32
    syscall
    
    ; Ensure null termination
    ; rax contains number of bytes read
    cmp rax, 0
    jle read_input_done
    mov rsi, input_buffer
    add rsi, rax        ; Point to after last read byte
    dec rsi             ; Point to last read byte
    cmp byte [rsi], 10  ; Check if last byte is newline
    jne read_input_done
    mov byte [rsi], 0   ; Replace newline with null terminator
    
read_input_done:
    ret

; Function to convert string to integer
string_to_int:
    mov rsi, input_buffer
    mov rax, 0          ; Result
    mov rbx, 10         ; Base
    mov rcx, 0          ; Sign flag (0 = positive)
    mov r8, 0           ; Character counter for safety
    
    ; Check for negative sign
    cmp byte [rsi], '-'
    jne convert_loop
    inc rsi
    mov rcx, 1          ; Set negative flag
    
convert_loop:
    ; Safety check - limit to 20 characters max
    cmp r8, 20
    jae convert_done
    
    movzx rdx, byte [rsi]
    cmp rdx, 10         ; Check for newline
    je convert_done
    cmp rdx, 0          ; Check for null terminator
    je convert_done
    cmp rdx, '0'
    jb convert_done
    cmp rdx, '9'
    ja convert_done
    
    sub rdx, '0'
    imul rax, rbx
    add rax, rdx
    inc rsi
    inc r8              ; Increment character counter
    jmp convert_loop
    
convert_done:
    cmp rcx, 1
    jne positive_result
    neg rax
positive_result:
    ret

; Function to convert integer to string and print
print_result:
    mov rax, 1
    mov rdi, 1
    mov rsi, result_msg
    mov rdx, result_len
    syscall
    
    mov rax, [result]
    call int_to_string
    call print_newline
    ret

; Function to convert integer to string
int_to_string:
    push rbp
    mov rbp, rsp
    sub rsp, 16         ; Allocate local space
    
    lea rsi, [temp_str + 63]  ; Point to end of buffer
    mov byte [rsi], 0   ; Null terminator
    dec rsi
    
    mov rbx, 10
    mov rcx, 0          ; Sign flag
    
    cmp rax, 0
    jge int_to_str_loop
    neg rax
    mov rcx, 1          ; Set negative flag
    
int_to_str_loop:
    xor rdx, rdx
    div rbx
    add rdx, '0'
    mov [rsi], dl
    dec rsi
    cmp rax, 0
    jne int_to_str_loop
    
    cmp rcx, 1
    jne print_positive
    mov byte [rsi], '-'
    dec rsi
    
print_positive:
    inc rsi
    
    ; Calculate string length
    lea rax, [temp_str + 64]
    sub rax, rsi
    mov rdx, rax        ; String length
    
    ; Print the string
    mov rax, 1
    mov rdi, 1
    ; rsi already points to start of string
    ; rdx already contains length
    syscall
    
    add rsp, 16
    pop rbp
    ret

; Function to convert integer to binary string
int_to_binary:
    mov rsi, binary_str
    mov rcx, 64         ; 64 bits for 64-bit system
    
binary_loop:
    shl rbx, 1          ; Shift left
    jc set_one
    mov byte [rsi], '0'
    jmp binary_next
    
set_one:
    mov byte [rsi], '1'
    
binary_next:
    inc rsi
    dec rcx
    jnz binary_loop
    
    mov byte [rsi], 0   ; Null terminator
    ret

; Function to convert binary string to integer
binary_to_int:
    mov rsi, input_buffer
    mov rax, 0          ; Result
    mov r8, 0           ; Character counter for safety
    
binary_convert_loop:
    ; Safety check - limit to 64 characters max for binary
    cmp r8, 64
    jae binary_convert_done
    
    movzx rdx, byte [rsi]
    cmp rdx, 10         ; Newline
    je binary_convert_done
    cmp rdx, 0          ; Null terminator
    je binary_convert_done
    cmp rdx, '0'
    je binary_zero
    cmp rdx, '1'
    je binary_one
    jmp binary_convert_done
    
binary_zero:
    shl rax, 1
    jmp binary_continue
    
binary_one:
    shl rax, 1
    or rax, 1
    
binary_continue:
    inc rsi
    inc r8              ; Increment character counter
    jmp binary_convert_loop
    
binary_convert_done:
    ret

; Function to print newline
print_newline:
    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall
    ret