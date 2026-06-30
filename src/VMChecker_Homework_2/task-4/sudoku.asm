%include "../include/io.mac"

extern printf
global check_row
global check_column
global check_box
; you can declare any helper variables in .data or .bss
section .bss
    vizitat resd 10
section .text


; int check_row(char* sudoku, int row);
check_row:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int row 
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here
    xor ecx, ecx
set_vizitat_row: ; setam la inceput toate frecventele 0
    cmp ecx, 9
    jg start_loop_row
    mov byte [vizitat + ecx], 0
    inc ecx
    jmp set_vizitat_row ; repetam bucla pana cand am vizitat toate elementele
start_loop_row: ; 
    mov eax, 9
    mul edx ; eax = 9 * row => pozitia de inceput
    xor ebx, ebx
check_row_loop:
    ; calculam pozitia in vectorul sudoku
    mov ecx, eax ; eliberam in alt registru pentru a salva rezultatul in eax
    add ecx, ebx ; 
    movzx edi, byte [esi + ecx] ; elementul curent
   ; verific ca elementele sa fie in intervalul [1, 9]
    cmp edi, 1
    jl not_ok_row
    cmp edi, 9
    jg not_ok_row
    ; verificare numar de aparitii a elementului
    cmp byte [vizitat + edi], 1 ; daca deja este vizitat
    je not_ok_row
    mov byte [vizitat + edi], 1 ; setez frecventa 1 
    inc ebx ; incrementez contorul, pana cand ajungem la numarul de randuri
    cmp ebx, 9
    jl check_row_loop
    mov eax, 1 ; setez 1 daca randul meu este valid
    jmp end_check_row
not_ok_row:
    mov eax, 2 ; setez 2 daca randul meu nu este valid
    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this row is okay, by this point eax should contain the value 1

    ;; Freestyle ends here
end_check_row:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY

; int check_column(char* sudoku, int column);
check_column:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int column
    ;; DO NOT MODIFY
   
    ;; Freestyle starts here
xor ecx, ecx
vizitat_column: ; setam la inceput frecventele 0
    cmp ecx, 9
    jg start_loop_column
    mov byte [vizitat + ecx], 0
    inc ecx
    jmp vizitat_column
start_loop_column:
    mov ebx, edx
    xor ecx, ecx ; contor pentru linie
check_column_loop:
    ; calculam pozitia, row * 9 + column
    mov eax, 9
    mul ecx ; inmultesc linia cu 9
    add eax, ebx ; adun coloana, in eax am pozitia in vectorului
    movzx edi, byte [esi + eax] ; elementul curent
    ; veriific ca elementele sa fie in intervalul [1, 9]
    cmp edi, 1
    jl not_ok_column
    cmp edi, 9
    jg not_ok_column
    ; verific frecventa pentru elemente
    cmp byte [vizitat + edi], 1 ; daca deja este vizitat
    je not_ok_column
    mov byte [vizitat + edi], 1 ; cresc frecventa pentru elementul curent
    inc ecx
    cmp ecx, 9
    jl check_column_loop
    mov eax, 1
    jmp end_check_column
not_ok_column:
    mov eax, 2

    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this column is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_column:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY


; int check_box(char* sudoku, int box);
check_box:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    push ebx
    push ecx
    push edx
    push esi
    push edi

    mov     esi, [ebp + 8]  ; char* sudoku, pointer to 81-long char array
    mov     edx, [ebp + 12]  ; int box 
    ;; DO NOT MODIFY

    ;; Freestyle starts here
    xor ecx, ecx
set_vizitat_box: ; setam la inceput toate frecventele 0
    cmp ecx, 9
    jg start_loop_box
    mov byte [vizitat + ecx], 0
    inc ecx
    jmp set_vizitat_box
start_loop_box:
    ; calculam linia si coloana de inceput
    ; linia = (box/3) * 3
    ; coloana = (box%3) * 3
    mov eax, edx
    mov ebx, 3
    xor edx, edx ; gatim edx pentru a face impartirea
    div ebx ; impartim box la 3
    ; edx = box % 3
    ; eax = box / 3
    push edx ; edx se va modifica la calculul liniei, asa ca salvam edx
    ; calculam linia de inceput
    mov edi, eax ; edi = (box/3) * 3
    mov ecx, 3
    mul ecx
    mov edi, eax
    ; calculam coloana de inceput
    pop eax ; eax = box % 3
    mov ebx, 3
    mul ebx
    mov ebx, eax ; ebx = (box%3) * 3
    xor ecx, ecx ; contorul pentru linie
box_row:
    xor edx, edx ; contor pentru coloana
box_column:
    ; calculam pozitia in vectorul
    ; pozitia = (linia_inceput + linia_curenta) * 9 + coloana_inceput + coloana_curenta
    mov eax, edi ; linia de inceput
    add eax, ecx ; linia de inceput + linia curenta
    push edx ; salvam coloana curenta
    mov edx, 9
    mul edx ; (linia_inceput + linia_curenta) * 9
    add eax, ebx ; adugam coloana de inceput
    pop edx
    add eax, edx ; adugam coloana curenta
    push ecx ; salvam linia curenta
    mov ecx, eax ; adaugam pozitia
    movzx eax , byte [esi + ecx] ; elementul curent
    pop ecx ; recuperam linia curenta
    ; verific ca elementele sa fie in intervalul [1, 9]
    cmp eax, 1
    jl not_ok_box
    cmp eax, 9
    jg not_ok_box
    ; verific frecventa pentru elemente
    cmp byte [vizitat + eax], 1 ; daca deja este vizitat
    je not_ok_box
    mov byte [vizitat + eax], 1 ; cresc frecventa pentru elementul curent
    inc edx ; trecem la urmatoarea coloana
    cmp edx, 3
    jl box_column ; bucla coloana
    inc ecx ; urmatoarea linie
    cmp ecx, 3
    jl box_row
    mov eax, 1 ;
    jmp end_check_box
not_ok_box:
    mov eax, 2 ;
    ;; MAKE SURE TO LEAVE YOUR RESULT IN EAX BY THE END OF THE FUNCTION
    ;; Remember: OK = 1, NOT_OKAY = 2
    ;; ex. if this box is okay, by this point eax should contain the value 1 

    ;; Freestyle ends here
end_check_box:
    ;; DO NOT MODIFY

    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    leave
    ret
    
    ;; DO NOT MODIFY
