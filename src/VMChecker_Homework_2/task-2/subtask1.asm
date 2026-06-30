%include "../include/io.mac"

; declare your structs here


section .text
    global check_events
    extern printf

check_events:
    ;; DO NOT MODIFY
    enter 0,0
    pusha

    mov ebx, [ebp + 8]      ; events
    mov ecx, [ebp + 12]     ; length
    ;; DO NOT MODIFY

    ;; Your code starts here
    xor eax, eax
    xor edx, edx
loop:
    cmp eax, ecx
    je exit
    push eax ; avem nevoie de registru, punem contorul temporar te stiva
    ; verificam anul a fie valid
    movzx edx, word[ebx + 34]
    cmp edx, 1990
    jb salt
    cmp edx, 2030
    ja salt
    ; verificam luna a fie valida
    movzx edx, byte[ebx + 33]
    cmp edx, 1
    jb salt
    cmp edx, 12
    ja salt
    ; verificam ziua sa fie valida, cazul general 1-31
    movzx edx, byte[ebx + 32]
    cmp edx, 1
    jb salt
    cmp edx, 31
    ja salt

    movzx edx, byte[ebx + 33] ; punem luna din noua in edx
    ; verificam cate zile are luna respectiva si facem salt corespunzator
    ; luna cu 31 de zile intra in cazul general
    cmp edx, 4
    je luna30
    cmp edx, 6
    je luna30
    cmp edx, 9
    je luna30
    cmp edx, 11
    je luna30
    cmp edx, 2
    je februarie
    jmp valid
luna30:
    movzx edx, byte[ebx + 32]
    cmp edx, 30
    ja salt
    jmp valid
februarie:
    push ebx ; avem nevoie de un registru pentru a face impartirea
    movzx eax, word[ebx + 34] ; punem anul in eax
    mov ebx, 4
    xor edx, edx ; golim edx
    div ebx
    pop ebx
    cmp edx, 0 ; daca e 0 anul e bisect si sarim la cazul februarie29, altfel februarie28
    je februarie29
    jmp februarie28
februarie28:
    movzx edx, byte[ebx + 32]
    cmp edx, 28
    ja salt
    jmp valid
februarie29:
    movzx edx, byte[ebx + 32]
    cmp edx, 29
    ja salt
    jmp valid
salt :
    mov byte [ebx + 31], 0 ; punem 0 in variabila valid
    add ebx, 36 ; sarim la urmatorul element din struct
    pop eax ; scoatem contorul inapoi din stiva si incrementam
    inc eax
    jmp loop
valid:
    mov byte [ebx + 31], 1
    add ebx, 36
    pop eax
    inc eax
    jmp loop
exit:
    ;; Your code ends here

    ;; DO NOT MODIFY
    popa
    leave
    ret
    ;; DO NOT MODIFY