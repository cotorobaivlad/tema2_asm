%include "../include/io.mac"

; declare your structs here

section .text
    global sort_events
    extern printf

sort_events:
    ;; DO NOT MODIFY
    enter 0, 0
    pusha

    mov ebx, [ebp + 8]      ; events
    mov ecx, [ebp + 12]     ; length
    ;; DO NOT MODIFY

    ;; Your code starts here
    xor eax, eax
    push ecx
loop1: 
    cmp eax, [esp] ; i
    jge exit ; i == length
    xor ecx, ecx ; setam 0 de fiecare data cand mergem al doilea for
loop2:
    cmp ecx, [esp] ; j
    jge salt
    push eax ; salvam i pe stiva
    push ecx ; salvam j pe stiva

    mov eax, 36
    mov edx, [esp + 4] ; scot i din stiva
    mul edx ; ajung la adresa evenimentului i
    add eax, ebx
    push eax

    mov eax, 36
    mov edx, [esp + 4] ; scot j din stiva
    mul edx
    add eax, ebx
    push eax
    ; verific validitatea
    mov eax, [esp + 4]
    mov ecx, [esp] ; evenimentul j
    
    movzx edx, byte[eax + 31]
    cmp dl, [ecx + 31]
    ja swap
    jb noswap
    ; verific anul
    movzx edx, word [eax + 34]
    cmp dx, [ecx + 34]
    jb swap
    ja noswap
    ; verific lunile
    movzx edx, byte [eax + 33]
    cmp dl, [ecx + 33]
    jb swap
    ja noswap
    ; verific zilele
    movzx edx, byte [eax + 32]
    cmp dl, [ecx + 32]
    jb swap
    ja noswap
    ; compararea stringurilor
comparare:
    mov al, [eax] ; scot cate un caracter din nume
    cmp al, [ecx] ; daca caracterul din i este inaintea celui din j
    jb swap
    ja noswap
    inc eax ; daca caracterele au fost egale trecem la urmatoarele
    inc ecx
    je comparare
noswap:
    add esp, 8
    pop ecx
    pop eax
    inc ecx
    jmp loop2 ; j++
swap:
    mov eax, [esp + 4] ; evenimentul i
    mov ecx, [esp] ; evenimentul j
    xor edx, edx ; contor pentru a parcurge structura
loopswap:
    push dword[eax + edx] ; struct multiplu de 4, deci putem sa facem swap cu ajutorul stivei
    push dword[ecx + edx] ; interschimbam evenimetul cu ajutorul stivei
    pop dword[eax + edx]
    pop dword[ecx + edx]
    add edx, 4
    cmp edx, 36
    jl loopswap
    
    add esp, 8 ; scoatem evenimetele de pe stiva
    pop ecx ; scoatem j din stiva
    pop eax ; scoatem i
    inc ecx
    jmp loop2 ; j++

salt:
    inc eax
    jmp loop1 ; i++
exit:
    pop ecx


    ;; Your code ends here

;; DO NOT MODIFY
popa
leave
ret
;; DO NOT MODIFY