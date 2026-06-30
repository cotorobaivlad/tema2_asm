%include "../include/io.mac"

extern printf
global base64

section .data
	alphabet db 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z', 'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z', '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '+', '/'
	fmt db "%d", 10, 0

section .text

base64:
	;; DO NOT MODIFY

    push ebp
    mov ebp, esp
	pusha

	mov esi, [ebp + 8] ; source array
	mov ebx, [ebp + 12] ; n
	mov edi, [ebp + 16] ; dest array
	mov edx, [ebp + 20] ; pointer to dest length

	;; DO NOT MODIFY
	; -- Your code starts here --
	; aflu pentru inceput lungimea sirului de iesire
	mov eax, ebx
	mov ecx, 3
	xor edx, edx ; golim edx pentru a putea face impartirea
	div ecx ; impartim la 3,rezultatul va fi in eax
	mov ecx, 4
	mul ecx ; inmultim cu 4, rezultatul va fi in eax
	mov edx, [ebp + 20] ; adresa unde salvam lungimea
	mov [edx], eax ; salvam lungimea la adresa respectiva
	xor ecx, ecx ; initializam ecx pentru a parcurge sirul
loop:
	cmp ecx, ebx
	jge final
	push ebx ; am nevoie de registri liberi
	xor edx, edx
	; procesare primul byte
	movzx edx, byte [esi + ecx]
	inc ecx
	mov eax, edx
	shr eax, 2 ; iau doar primii 6 biti
	movzx eax, byte [alphabet + eax] ; caracterul corespunzator din alfabet
	mov [edi], al ; salvez caracterul in sirul destinatie
	inc edi
	; al doilea caracter, 2 biti + 4 biti
	mov eax, edx
	and eax, 3 ; ultimii doi biti din primul byte
	shl eax, 4 ; deplasez bitii la stanga cu 4 pozitii
	movzx edx, byte [esi + ecx] ; byte-ul 2
	inc ecx
	; urmatorii 4 biti din al doilea byte
	mov ebx, edx
	shr ebx, 4 ; aduc pe pozitia la care am nevoie
	or eax, ebx ; combin bitii
	movzx eax, byte [alphabet + eax] 
	mov [edi], al
	inc edi
	; al treilea caracter, 4 biti + 2 biti
	mov eax, edx
	and eax, 15 ; ultimii 4 biti din al doilea byte
	shl eax, 2 ; mut la stnga cu 2 pozitii
	movzx edx, byte [esi + ecx] ; byte-ul 3
	inc ecx
	mov ebx, edx
	shr ebx, 6 ; ultimii doi biti din al treilea byte
	or eax, ebx
	movzx eax, byte [alphabet + eax]
	mov [edi], al
	inc edi
	; al patrulea caracter, 6 biti ramasi
	mov eax, edx
	and eax, 63 ; ultimii 6 biti din al treilea byte
	movzx eax, byte [alphabet + eax]
	mov [edi], al
	inc edi
	pop ebx
	jmp loop
final:
	; -- Your code ends here --


	;; DO NOT MODIFY

	popa
	leave
	ret

	;; DO NOT MODIFY